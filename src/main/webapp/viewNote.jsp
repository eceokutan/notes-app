<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="ucl.ac.uk.model.Note, ucl.ac.uk.model.NoteManager, java.net.URLEncoder" %>
<%@ page import="java.io.File, java.util.List" %>
<%@ page import="java.nio.file.Paths" %>

<%
    String name = request.getParameter("name");
    NoteManager noteManager = NoteManager.getInstance();

    if (request.getParameter("delete") != null) {
        noteManager.deleteNote(name);
        response.sendRedirect("notes.jsp");
        return;
    }

    Note note = noteManager.findNote(name);
    boolean editing = request.getParameter("edit") != null;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Note Details</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(to right, #6a11cb, #2575fc);
            color: #fff;
        }
        .container {
            width: 60%;
            margin: auto;
            padding: 40px 0;
        }
        .note-box {
            background: rgba(255, 255, 255, 0.1);
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
            position: relative;
        }
        h1, h2 {
            text-align: center;
        }
        label {
            display: block;
            margin-top: 10px;
        }
        input[type="text"], input[type="url"], textarea, input[type="file"] {
            width: 100%;
            padding: 10px;
            border-radius: 6px;
            border: none;
            margin-top: 5px;
        }
        button, .delete-button, .edit-button {
            margin-top: 20px;
            padding: 10px 20px;
            border: none;
            border-radius: 6px;
            font-weight: bold;
            cursor: pointer;
        }
        button {
            background: #fff;
            color: #2575fc;
        }
        button:hover {
            background: #e6e6e6;
        }
        .delete-button {
            background: #ff4d4d;
            color: white;
        }
        .delete-button:hover {
            background: #cc0000;
        }
        .edit-button {
            position: absolute;
            top: 20px;
            right: 20px;
            background: #ffffff;
            color: #6a11cb;
            border-radius: 6px;
            padding: 8px 16px;
            font-size: 14px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.15);
        }
        .edit-button:hover {
            background: #f1f1f1;
        }
        a {
            color: #fff;
            text-decoration: underline;
            word-break: break-word;
        }
        img {
            max-width: 100%;
            border-radius: 8px;
        }
        .category-label {
            background: rgba(255, 255, 255, 0.2);
            padding: 4px 10px;
            margin-right: 5px;
            border-radius: 10px;
            display: inline-block;
            font-size: 12px;
        }
        .note-content {
            word-wrap: break-word;
            white-space: pre-wrap;
            overflow-wrap: break-word;
            max-width: 100%;
            max-height: 400px;
            overflow-y: auto;
            padding: 10px 0;
            line-height: 1.4;
        }
    </style>
</head>
<body>
<div class="container">
    <h1>Note Details</h1>

    <% if (note != null) { %>
        <div class="note-box">
            <% if (!editing) { %>
                <form method="get" action="viewNote.jsp">
                    <input type="hidden" name="name" value="<%= note.getName() %>" />
                    <input type="submit" name="edit" value="Edit Note" class="edit-button" />
                </form>

                <h2><%= note.getName() %></h2>

                <% if (note.getText() != null && !note.getText().isEmpty()) { %>
                    <p class="note-content"><strong>Content:</strong> <br><%= note.getText().replaceAll("\n", "<br/>") %></p>
                <% } %>

                <% if (note.getUrl() != null && !note.getUrl().isEmpty()) { %>
                    <p><strong>URL:</strong> <a href="<%= note.getUrl() %>" target="_blank"><%= note.getUrl() %></a></p>
                <% } %>

                <% if (note.getImagePath() != null && !note.getImagePath().isEmpty()) { %>
                    <p><strong>Image:</strong><br>
                    <img src="<%= note.getImagePath() %>" alt="Note Image"></p>
                <% } %>

                <% if (note.getAudioPath() != null && !note.getAudioPath().isEmpty()) { %>
                    <p><strong>Voice Note:</strong><br>
                        <audio controls>
                            <source src="<%= note.getAudioPath() %>" type="audio/webm">
                            Your browser does not support the audio element.
                        </audio>
                    </p>
                <% } %>

                <% if (note.getCategories() != null && !note.getCategories().isEmpty()) { %>
                    <p><strong>Categories:</strong>
                        <% for (String cat : note.getCategories()) { %>
                            <span class="category-label"><%= cat %></span>
                        <% } %>
                    </p>
                <% } %>

            <% } else { %>
                <form method="post" action="editNote" enctype="multipart/form-data">
                    <input type="hidden" name="oldName" value="<%= note.getName() %>" />

                    <label for="newName">Title:</label>
                    <input type="text" id="newName" name="newName" value="<%= note.getName() %>" required />

                    <label for="text">Content:</label>
                    <textarea id="text" name="text" rows="4"><%= note.getText() %></textarea>

                    <label for="url">URL:</label>
                    <input type="url" id="url" name="url" value="<%= note.getUrl() %>" />

                    <label for="image">Change Image (Optional):</label>
                    <input type="file" id="image" name="image" />

                    <label for="audio">Replace Audio (Optional):</label>
                    <input type="file" id="audio" name="audio" accept="audio/*">

                    <% if (note.getAudioPath() != null && !note.getAudioPath().isEmpty()) { %>
                        <p><strong>Current Audio:</strong></p>
                        <audio controls>
                            <source src="<%= note.getAudioPath() %>" type="audio/webm">
                            Your browser does not support the audio element.
                        </audio>
                        <label style="margin-top: 10px; display: block;">
                            <input type="checkbox" name="removeAudio" value="true"> Remove current audio
                        </label>
                    <% } %>

                    <label>Or Re-record:</label>
                    <div style="margin-top: 10px;">
                        <button type="button" id="recordButton" onclick="toggleRecording()" style="
                            background-color: #ffffff;
                            color: #2575fc;
                            font-weight: bold;
                            border: none;
                            padding: 10px 25px;
                            border-radius: 6px;
                            font-size: 16px;
                            cursor: pointer;
                            transition: background 0.3s, color 0.3s;">Start Recording</button>

                        <audio id="audioPreview" controls style="display:none; margin-top:10px;"></audio>
                        <input type="hidden" id="recordedAudioPath" name="recordedAudioPath" />
                    </div>

                    <label>Select Categories:</label>
                    <div style="margin-top: 10px;">
                        <% for (String category : ucl.ac.uk.model.CategoryManager.getInstance().getCategories()) { %>
                            <label style="display:inline-block; margin-right:10px;">
                                <input type="checkbox" name="categories" value="<%= category %>"
                                    <%= note.getCategories() != null && note.getCategories().contains(category) ? "checked" : "" %> />
                                <%= category %>
                            </label>
                        <% } %>
                    </div>

                    <button type="submit">Save Changes</button>
                </form>
            <% } %>

            <form method="get" action="viewNote.jsp">
                <input type="hidden" name="name" value="<%= note.getName() %>" />
                <input type="submit" name="delete" value="Delete Note" class="delete-button" />
            </form>
        </div>

        <br><a href="notes.jsp">&larr; Back to Notes</a>
    <% } else { %>
        <p>Note not found.</p>
        <a href="notes.jsp">&larr; Back to Notes</a>
    <% } %>
</div>

<script>
    let mediaRecorder;
    let recordedChunks = [];
    let isRecording = false;
    let stream;

    async function toggleRecording() {
        const recordButton = document.getElementById("recordButton");

        if (!isRecording) {
            try {
                stream = await navigator.mediaDevices.getUserMedia({ audio: true });
                recordedChunks = [];

                mediaRecorder = new MediaRecorder(stream);

                mediaRecorder.ondataavailable = (e) => {
                    if (e.data.size > 0) recordedChunks.push(e.data);
                };

                mediaRecorder.onstop = async () => {
                    const blob = new Blob(recordedChunks, { type: 'audio/webm' });
                    const formData = new FormData();
                    formData.append("audio", blob);

                    const response = await fetch("uploadAudio", {
                        method: "POST",
                        body: formData
                    });

                    const audioPath = await response.text();
                    document.getElementById("recordedAudioPath").value = audioPath;

                    const audioPreview = document.getElementById("audioPreview");
                    audioPreview.src = audioPath;
                    audioPreview.style.display = "block";

                    if (stream) {
                        stream.getTracks().forEach(track => track.stop());
                    }
                };

                mediaRecorder.start();
                isRecording = true;
                recordButton.innerText = "Stop Recording";
                recordButton.style.backgroundColor = "#ff4d4d";
                recordButton.style.color = "#ffffff";

            } catch (err) {
                console.error("Recording failed:", err);
                alert("Microphone access was denied or an error occurred.");
            }
        } else {
            if (mediaRecorder && mediaRecorder.state === "recording") {
                mediaRecorder.stop();
                isRecording = false;
                recordButton.innerText = "Start Recording";
                recordButton.style.backgroundColor = "#ffffff";
                recordButton.style.color = "#2575fc";
            }
        }
    }
</script>
</body>
</html>
