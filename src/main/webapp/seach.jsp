<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, ucl.ac.uk.model.Note, ucl.ac.uk.model.NoteManager" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Search Results</title>
</head>
<body>
    <h1>Search Results</h1>

    <ul>
        <%
            String query = request.getParameter("query");
            NoteManager noteManager = NoteManager.getInstance();
            List<Note> results = noteManager.searchNotes(query);
            if (results.isEmpty()) {
        %>
            <p>No results found.</p>
        <%
            } else {
                for (Note note : results) {
        %>
            <li><strong><%= note.getName() %></strong>: <%= note.getContent() %></li>
        <%
                }
            }
        %>
    </ul>

    <a href="notes.jsp"> Back to Notes</a>
</body>
</html>
