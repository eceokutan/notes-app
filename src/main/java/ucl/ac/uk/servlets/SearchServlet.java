package ucl.ac.uk.servlets;

import java.io.*;
import java.util.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import ucl.ac.uk.model.Note;
import ucl.ac.uk.model.NoteManager;

@WebServlet("/search")
public class SearchServlet extends HttpServlet {
    private NoteManager noteManager = NoteManager.getInstance();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String query = request.getParameter("query");
        List<Note> results = new ArrayList<>();

        if (query != null && !query.isEmpty()) {
            for (Note note : noteManager.getNotes()) {
                if ((note.getName() != null && note.getName().toLowerCase().contains(query.toLowerCase())) ||
                    (note.getText() != null && note.getText().toLowerCase().contains(query.toLowerCase())) ||
                    (note.getUrl() != null && note.getUrl().toLowerCase().contains(query.toLowerCase()))) {
                    results.add(note);
                }
            }
        }
        out.println("<html><head><title>Search Results</title>");
        out.println("<link href='https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap' rel='stylesheet'>");
        out.println("<style>");
        out.println("body { font-family: 'Poppins', sans-serif; background: linear-gradient(to right, #6a11cb, #2575fc); color: #fff; padding: 40px; }");
        out.println("h1 { text-align: center; }");
        out.println("ul { list-style-type: none; padding: 0; width: 60%; margin: auto; }");
        out.println("li { background: rgba(255,255,255,0.1); padding: 20px; margin: 10px 0; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.2); }");
        out.println("a { color: #fff; font-weight: bold; text-decoration: none; }");
        out.println("a:hover { text-decoration: underline; }");
        out.println("</style></head><body>");
        out.println("<h1>Search Results</h1>");

        if (results.isEmpty()) {
            out.println("<p style='text-align:center;'>No matching notes found.</p>");
        } else {
            out.println("<ul>");
            for (Note note : results) {
                out.println("<li>");
                out.println("<a href='viewNote.jsp?name=" + java.net.URLEncoder.encode(note.getName(), "UTF-8") + "'>");
                out.println(note.getName() + "</a><br>");
                String preview = note.getText() != null ? note.getText() : "";
                preview = preview.length() > 100 ? preview.substring(0, 100) + "..." : preview;
                out.println("<p>" + preview + "</p>");
                out.println("</li>");
            }
            out.println("</ul>");
        }
        out.println("<div style='text-align:center; margin-top:30px;'><a href='noteIndex.jsp'> Back to Index</a></div>");
        out.println("</body></html>");
    }
}
