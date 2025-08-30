package ucl.ac.uk.model;

import org.json.JSONArray;
import java.io.*;
import java.nio.file.*;
import java.util.*;

public class CategoryManager {
    private static final String CATEGORY_FILE = "categories.json";
    private static CategoryManager instance;
    private Set<String> categories;

    private CategoryManager() {
        categories = new HashSet<>();
        loadCategories();
        categories.add("default note");
    }

    public static synchronized CategoryManager getInstance() {
        if (instance == null) {
            instance = new CategoryManager();
        }
        return instance;
    }

    public Set<String> getCategories() {
        return new TreeSet<>(categories); 
    }

    public void addCategory(String category) {
        if (category != null && !category.trim().isEmpty()) {
            categories.add(category.trim());
            saveCategories();
        }
    }

    public void deleteCategory(String category) {
        categories.remove(category);
        removeCategoryFromAllNotes(category); 
        saveCategories();
    }
    
    
    
    private void removeCategoryFromAllNotes(String categoryToRemove) {
        List<Note> allNotes = NoteManager.getInstance().getNotes();
        for (Note note : allNotes) {
            List<String> updatedCategories = new ArrayList<>(note.getCategories());
            updatedCategories.removeIf(cat -> cat.trim().equalsIgnoreCase(categoryToRemove.trim()));
            note.setCategories(updatedCategories);
        }
        NoteManager.getInstance().saveNotes(); 
    }
    

    private void saveCategories() {
        JSONArray array = new JSONArray(categories);
        try (FileWriter writer = new FileWriter(CATEGORY_FILE)) {
            writer.write(array.toString(2));
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    private void loadCategories() {
        try {
            String content = new String(Files.readAllBytes(Paths.get(CATEGORY_FILE)));
            JSONArray array = new JSONArray(content);
            for (int i = 0; i < array.length(); i++) {
                categories.add(array.getString(i));
            }
        } catch (IOException | org.json.JSONException e) {

        }
    }
}
