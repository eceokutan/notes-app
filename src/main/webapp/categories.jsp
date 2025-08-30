<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="ucl.ac.uk.model.CategoryManager" %>
<%@ page import="java.util.Set" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Categories</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to right, #6a11cb, #2575fc);
            color: #fff;
            min-height: 100vh;
        }

        .container {
            width: 60%;
            margin: auto;
            padding: 40px 0;
        }

        h1 {
            text-align: center;
            font-weight: 500;
            margin-bottom: 30px;
        }

        form {
            background: rgba(255, 255, 255, 0.1);
            padding: 20px;
            border-radius: 12px;
            margin-bottom: 30px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
        }

        label {
            display: block;
            margin-top: 10px;
            font-weight: 500;
        }

        input[type="text"] {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            border: none;
            border-radius: 6px;
            outline: none;
            font-family: 'Poppins', sans-serif;
        }

        .button-group {
            margin-top: 15px;
        }

        button {
            padding: 10px 20px;
            margin-right: 10px;
            border: none;
            border-radius: 6px;
            background: #ffffff;
            color: #2575fc;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.3s;
        }

        button:hover {
            background: #e6e6e6;
        }

        .delete-btn {
            background: #ff4d4d;
            color: white;
        }

        .delete-btn:hover {
            background: #cc0000;
        }

        ul {
            list-style-type: none;
            padding: 0;
        }

        li {
            margin-bottom: 15px;
            background: rgba(255, 255, 255, 0.15);
            padding: 12px;
            border-radius: 8px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        a.back-link {
            display: block;
            margin-top: 30px;
            text-align: center;
            color: #fff;
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Manage Categories</h1>
        <form action="category" method="post">
            <input type="hidden" name="action" value="add" />
            <label for="newCategory">Add New Category:</label>
            <input type="text" id="newCategory" name="category" required>
            <div class="button-group">
                <button type="submit">Add Category</button>
            </div>
        </form>
        <ul>
            <%
                CategoryManager.getInstance(); // Ensures singleton is initialized
                CategoryManager categoryManager = CategoryManager.getInstance();
                Set<String> categories = categoryManager.getCategories();
            %>
            <ul>
                <%
                    for (String cat : categories) {
                %>
                    <li>
                        <span><%= cat %></span>
                        <form action="category" method="post" style="margin: 0;">
                            <input type="hidden" name="action" value="delete" />
                            <input type="hidden" name="category" value="<%= cat %>" />
                            <button type="submit" class="delete-btn">Delete</button>
                        </form>
                    </li>
                <%
                    }
                %>
            </ul>


        <a href="notes.jsp" class="back-link">&larr; Back to Notes</a>
    </div>
</body>
</html>
