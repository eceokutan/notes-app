package ucl.ac.uk.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import ucl.ac.uk.model.Note;
import ucl.ac.uk.model.NoteManager;
import java.net.URLEncoder;
import java.io.*;
import java.nio.file.*;
import java.util.*;

@WebServlet("/editNote")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2,
                 maxFileSize = 1024 * 1024 * 10,
                 maxRequestSize = 1024 * 1024 * 50)
public class EditNoteServlet extends HttpServlet {
    private NoteManager noteManager = NoteManager.getInstance();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String oldName = request.getParameter("oldName");
        String newName = request.getParameter("newName");
        String text = request.getParameter("text");
        String url = request.getParameter("url");
        String recordedAudioPath = request.getParameter("recordedAudioPath");
        boolean removeAudio = "true".equals(request.getParameter("removeAudio"));

        String[] selectedCategories = request.getParameterValues("categories");
        List<String> categoryList = (selectedCategories != null) ? Arrays.asList(selectedCategories) : new ArrayList<>();

        Note note = noteManager.findNote(oldName);
        if (note == null) {
            response.sendRedirect("notes.jsp?error=notfound");
            return;
        }

        note.setName(newName);
        note.setText(text);
        note.setUrl(url);
        note.setCategories(categoryList);
        Part imagePart = request.getPart("image");
        if (imagePart != null && imagePart.getSize() > 0) {
            String fileName = Paths.get(imagePart.getSubmittedFileName()).getFileName().toString();
            String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdirs();
            String imagePath = "uploads/" + fileName;
            imagePart.write(uploadPath + File.separator + fileName);
            note.setImagePath(imagePath);
        }
        Part audioPart = request.getPart("audio");
        if (audioPart != null && audioPart.getSize() > 0) {
            String audioFileName = "audio_" + System.currentTimeMillis() + ".webm";
            String audioUploadPath = getServletContext().getRealPath("") + File.separator + "uploads/audio";
            File audioDir = new File(audioUploadPath);
            if (!audioDir.exists()) audioDir.mkdirs();
            String audioPath = "uploads/audio/" + audioFileName;
            audioPart.write(audioUploadPath + File.separator + audioFileName);
            note.setAudioPath(audioPath);
        } else if (recordedAudioPath != null && !recordedAudioPath.isEmpty()) {
            note.setAudioPath(recordedAudioPath);
        } else if (removeAudio) {
            note.setAudioPath("");
        }
        noteManager.saveNotes();
        response.sendRedirect("viewNote.jsp?name=" + URLEncoder.encode(newName, "UTF-8"));
    }
}
