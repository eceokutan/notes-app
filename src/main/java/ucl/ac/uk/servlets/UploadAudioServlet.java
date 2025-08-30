package ucl.ac.uk.servlets;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;

@WebServlet("/uploadAudio")
@MultipartConfig
public class UploadAudioServlet extends HttpServlet {
    private static final String UPLOAD_DIR = "uploads/audio";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String uploadPath = getServletContext().getRealPath("") + File.separator + UPLOAD_DIR;
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdirs();

        Part audioPart = request.getPart("audio");
        if (audioPart != null && audioPart.getSize() > 0) {
            String fileName = "audio_" + System.currentTimeMillis() + ".webm";
            String filePath = uploadPath + File.separator + fileName;
            audioPart.write(filePath);
            response.setContentType("text/plain");
            response.getWriter().write(UPLOAD_DIR + "/" + fileName);
        } else {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "No audio file uploaded.");
        }
    }
}
