<%@ page import="java.util.List, java.util.Set" %>
<%@ page import="ucl.ac.uk.model.Note, ucl.ac.uk.model.NoteManager, ucl.ac.uk.model.CategoryManager" %>
<%@ page import="java.net.URLEncoder" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Notes</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to right, #6a11cb, #2575fc);
            color: #fff;
            min-height: 100vh;
            position: relative;
        }

        .container {
            width: 80%;
            margin: auto;
            padding: 40px 0;
        }

        h1, h2 {
            text-align: center;
            font-weight: 500;
        }

        .top-right {
            position: absolute;
            top: 20px;
            right: 40px;
        }

        .top-right a {
            background: #fff;
            color: #2575fc;
            padding: 10px 20px;
            border-radius: 6px;
            font-weight: bold;
            text-decoration: none;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
        }

        .top-right a:hover {
            background: #e6e6e6;
        }

        form {
            background: rgba(255, 255, 255, 0.1);
            padding: 20px;
            border-radius: 12px;
            margin-bottom: 40px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
        }

        label {
            display: block;
            margin-top: 10px;
            font-weight: 500;
        }

        input[type="text"],
        input[type="url"],
        textarea,
        input[type="file"] {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            border: none;
            border-radius: 6px;
            outline: none;
            font-family: 'Poppins', sans-serif;
        }

        .category-select {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 10px;
        }

        .category-select label {
            background: rgba(255, 255, 255, 0.2);
            padding: 6px 10px;
            border-radius: 6px;
            cursor: pointer;
        }

        .category-select input[type="checkbox"] {
            margin-right: 5px;
        }

        button {
            margin-top: 20px;
            padding: 12px 30px;
            border: none;
            border-radius: 6px;
            background: #ffffff;
            color: #2575fc;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.3s;
            font-size: 16px;
        }

        button:hover {
            background: #e6e6e6;
        }

        ul {
            list-style-type: none;
            padding: 0;
        }

        ul li {
            background: rgba(255, 255, 255, 0.15);
            margin: 10px 0;
            padding: 15px;
            border-radius: 10px;
            transition: background 0.3s;
        }

        ul li:hover {
            background: rgba(255, 255, 255, 0.3);
        }

        ul li a {
            color: #fff;
            text-decoration: none;
            font-weight: bold;
        }

        ul li a:hover {
            text-decoration: underline;
        }

        .audio-controls {
            margin-top: 10px;
        }

        .view-all-notes {
            display: inline-block;
            margin-top: 40px;
            font-size: 18px;
            padding: 16px 36px;
            background-color: #ffffff;
            color: #2575fc;
            border-radius: 10px;
            font-weight: bold;
            text-decoration: none;
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.25);
            transition: background-color 0.3s, color 0.3s;
        }

        .view-all-notes:hover {
            background-color: #e6e6e6;
            color: #6a11cb;
        }
    </style>
</head>
<body>
    <div class="top-right">
        <a href="categories.jsp"> Manage Categories</a>
    </div>

    <div class="container">
        <h1>My Notes</h1>

        <h2>Create New Note</h2>
        <form action="notes" method="post" enctype="multipart/form-data" id="noteForm">
            <label for="name">Note Name:</label>
            <input type="text" id="name" name="name" required>

            <label for="text">Text:</label>
            <textarea id="text" name="text" rows="4"></textarea>

            <label for="url">URL (Optional):</label>
            <input type="url" id="url" name="url">

            <label for="image">Image (Optional):</label>
            <input type="file" id="image" name="image">

            <label for="audio">Upload Voice Note (Optional):</label>
            <input type="file" id="audio" name="audio" accept="audio/*">

            <label>Or Record Voice:</label>
            <div class="audio-controls">
                <button type="button" id="recordButton" onclick="toggleRecording()" style="
                    background-color: #ffffff;
                    color: #2575fc;
                    font-weight: bold;
                    border: none;
                    padding: 10px 25px;
                    border-radius: 6px;
                    font-size: 16px;
                    cursor: pointer;
                    transition: background 0.3s, color 0.3s;
                ">Start Recording</button>

                <audio id="audioPreview" controls style="display:none; margin-top:10px;"></audio>
                <input type="hidden" id="recordedAudioPath" name="recordedAudioPath" />
            </div>

            <label>Select Categories:</label>
            <div class="category-select">
                <% 
                    for (String cat : CategoryManager.getInstance().getCategories()) {
                %>
                    <label>
                        <input type="checkbox" name="categories" value="<%= cat %>"> <%= cat %>
                    </label>
                <% } %>
            </div>

            <button type="submit"> Add Note</button>
        </form>

        <h2>Most Recent Notes</h2>
        <ul>
            <%
                NoteManager noteManager = NoteManager.getInstance();
                List<Note> notes = noteManager.getMostRecentNotes(3);
                for (Note note : notes) {
            %>
                <li>
                    <a href="viewNote.jsp?name=<%= URLEncoder.encode(note.getName(), "UTF-8") %>">
                        <%= note.getName() %>
                    </a>
                </li>
            <%
                }
            %>
        </ul>

        <div style="text-align:center;">
            <a href="noteIndex.jsp" class="view-all-notes">View All Notes</a>
        </div>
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
