package ucl.ac.uk.model;

import java.io.*;
import java.nio.file.*;
import java.util.*;
import org.json.*;

public class NoteManager {
    private static final String FILE_PATH = "notes.json";
    private static NoteManager instance;
    private List<Note> notes;

    private NoteManager() {
        notes = new ArrayList<>();
        loadNotes();
    }

    public static synchronized NoteManager getInstance() {
        if (instance == null) {
            instance = new NoteManager();
        }
        return instance;
    }

    public List<Note> getNotes() {
        return notes;
    }

    public void addNote(Note note) {
        if (note.getText() == null) {
            note.setText("");
        }
        notes.add(note);
        saveNotes();
    }

    public void deleteNote(String name) {
        notes.removeIf(note -> note.getName().equals(name));
        saveNotes();
    }

    public Note findNote(String name) {
        for (Note note : notes) {
            if (note.getName().equals(name)) {
                return note;
            }
        }
        return null;
    }

    public List<Note> searchNotes(String keyword) {
        List<Note> results = new ArrayList<>();
        for (Note note : notes) {
            if ((note.getText() != null && note.getText().toLowerCase().contains(keyword.toLowerCase())) ||
                (note.getUrl() != null && note.getUrl().toLowerCase().contains(keyword.toLowerCase())) ||
                (note.getCategories() != null && note.getCategories().toString().toLowerCase().contains(keyword.toLowerCase()))) {
                results.add(note);
            }
        }
        return results;
    }

    public void saveNotes() {
        JSONArray jsonArray = new JSONArray();
        for (Note note : notes) {
            JSONObject obj = new JSONObject();
            obj.put("name", note.getName());
            obj.put("text", note.getText());
            obj.put("url", note.getUrl());
            obj.put("imagePath", note.getImagePath());
            obj.put("audioPath", note.getAudioPath()); 
            JSONArray categoriesArray = new JSONArray(note.getCategories());
            obj.put("categories", categoriesArray);

            jsonArray.put(obj);
        }
        try (FileWriter writer = new FileWriter(FILE_PATH)) {
            writer.write(jsonArray.toString(2));
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    private void loadNotes() {
        try {
            String content = new String(Files.readAllBytes(Paths.get(FILE_PATH)));
            JSONArray jsonArray = new JSONArray(content);
            for (int i = 0; i < jsonArray.length(); i++) {
                JSONObject obj = jsonArray.getJSONObject(i);
                String name = obj.getString("name");
                String text = obj.optString("text", "");
                String url = obj.optString("url", "");
                String imagePath = obj.optString("imagePath", "");
                String audioPath = obj.optString("audioPath", ""); 

                List<String> categories = new ArrayList<>();
                JSONArray catArray = obj.optJSONArray("categories");
                if (catArray != null) {
                    for (int j = 0; j < catArray.length(); j++) {
                        categories.add(catArray.getString(j));
                    }
                }

                notes.add(new Note(name, text, url, imagePath,audioPath, categories));
            }
        } catch (IOException | JSONException e) {

        }
    }

    public List<Note> getMostRecentNotes(int count) {
        int size = notes.size();
        if (count >= size) {
            return new ArrayList<>(notes);
        }
        return new ArrayList<>(notes.subList(size - count, size));
    }
}
