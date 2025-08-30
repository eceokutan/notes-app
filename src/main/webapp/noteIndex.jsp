<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="ucl.ac.uk.model.NoteManager, ucl.ac.uk.model.Note, ucl.ac.uk.model.CategoryManager" %>
<%@ page import="java.util.*, java.net.URLEncoder" %>
<%
    String mode = request.getParameter("mode");
    String selectedCategory = request.getParameter("category");

    NoteManager noteManager = NoteManager.getInstance();
    CategoryManager categoryManager = CategoryManager.getInstance();

    List<Note> notes = new ArrayList<>(noteManager.getNotes());
        if ("sorted".equals(mode)) {
            notes.sort(Comparator.comparing(Note::getName));
        }
        
    if (selectedCategory != null && !selectedCategory.isEmpty()) {
        notes = new ArrayList<>();
        for (Note note : noteManager.getNotes()) {
            if (note.getCategories().contains(selectedCategory)) {
                notes.add(note);
            }
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Note Index</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to right, #6a11cb, #2575fc);
            color: #fff;
            padding: 40px;
        }

        h1 {
            text-align: center;
        }

        .filters {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 30px;
            margin-bottom: 30px;
        }

        select, input[type="text"], button {
            padding: 10px;
            border-radius: 6px;
            border: none;
            font-family: 'Poppins', sans-serif;
        }

        button {
            background: white;
            color: #2575fc;
            font-weight: bold;
            cursor: pointer;
        }

        ul {
            list-style: none;
            padding: 0;
        }

        li {
            background: rgba(255, 255, 255, 0.1);
            margin: 10px auto;
            padding: 15px;
            border-radius: 10px;
            width: 60%;
            box-shadow: 0 2px 10px rgba(0,0,0,0.2);
        }

        a {
            color: #fff;
            font-weight: bold;
            text-decoration: none;
        }

        a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <h1>Note Index</h1>

    <div class="filters">
        <form method="get" action="noteIndex.jsp">
            <label for="mode">Sort:</label>
            <select name="mode" onchange="this.form.submit()">
                <option value="" <%= (mode == null || "".equals(mode)) ? "selected" : "" %>>Insertion Order</option>
                <option value="sorted" <%= "sorted".equals(mode) ? "selected" : "" %>>Sorted by Name</option>
            </select>
        </form>

        <form method="get" action="noteIndex.jsp">
            <label for="category">Filter by Category:</label>
            <select name="category" onchange="this.form.submit()">
                <option value="">All</option>
                <%
                    for (String cat : categoryManager.getCategories()) {
                %>
                    <option value="<%= cat %>" <%= cat.equals(selectedCategory) ? "selected" : "" %>><%= cat %></option>
                <%
                    }
                %>
            </select>
        </form>

        <form method="get" action="search">
            <input type="text" name="query" placeholder="Search notes..." />
            <button type="submit">🔍 Search</button>
        </form>
    </div>

    <ul>
        <% for (Note note : notes) {
            String preview = note.getText() != null ? note.getText() : "";
            preview = preview.length() > 100 ? preview.substring(0, 100) + "..." : preview;
        %>
            <li>
                <a href="viewNote.jsp?name=<%= URLEncoder.encode(note.getName(), "UTF-8") %>">
                    <%= note.getName() %>
                </a>
                <div style="font-size: 0.85em; color: #ccc; margin-top: 4px;">
                    <%= preview %>
                </div>
            </li>
        <% } %>
    </ul>
    

    <div style="text-align:center; margin-top:40px;">
        <a href="notes.jsp">&larr; Back to Add Notes</a>
    </div>
</body>
</html>
