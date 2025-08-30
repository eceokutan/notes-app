package ucl.ac.uk.servlets;

import java.io.*;
import java.nio.file.*;
import java.util.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import ucl.ac.uk.model.Note;
import ucl.ac.uk.model.NoteManager;

@WebServlet("/notes")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2,
                 maxFileSize = 1024 * 1024 * 10,
                 maxRequestSize = 1024 * 1024 * 50)
public class NoteServlet extends HttpServlet {
    private NoteManager noteManager = NoteManager.getInstance();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {

        request.setCharacterEncoding("UTF-8");

        String name = request.getParameter("name");
        String text = request.getParameter("text");
        String url = request.getParameter("url");
        String recordedAudioPath = request.getParameter("recordedAudioPath");

        String[] selectedCategories = request.getParameterValues("categories");
        List<String> categoryList = (selectedCategories != null && selectedCategories.length > 0)
                ? Arrays.asList(selectedCategories)
                : new ArrayList<>();
        String imagePath = "";
        Part imagePart = request.getPart("image");
        if (imagePart != null && imagePart.getSize() > 0) {
            String fileName = Paths.get(imagePart.getSubmittedFileName()).getFileName().toString();
            String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdir();
            imagePath = "uploads/" + fileName;
            imagePart.write(uploadPath + File.separator + fileName);
        }
        String audioPath = "";
        Part audioPart = request.getPart("audio");
        if (audioPart != null && audioPart.getSize() > 0) {
            String audioFileName = "audio_" + System.currentTimeMillis() + ".webm";
            String audioUploadPath = getServletContext().getRealPath("") + File.separator + "uploads/audio";
            File audioDir = new File(audioUploadPath);
            if (!audioDir.exists()) audioDir.mkdirs();
            audioPath = "uploads/audio/" + audioFileName;
            audioPart.write(audioUploadPath + File.separator + audioFileName);
        } else if (recordedAudioPath != null && !recordedAudioPath.trim().isEmpty()) {
            audioPath = recordedAudioPath.trim();
        }

        if (name != null && !name.trim().isEmpty()) {
            Note newNote = new Note(name.trim(), text, url, imagePath, audioPath, categoryList);
            noteManager.addNote(newNote);
            response.sendRedirect("notes.jsp?added=true");
        } else {
            response.sendRedirect("notes.jsp?error=missingFields");
        }
    }
}
