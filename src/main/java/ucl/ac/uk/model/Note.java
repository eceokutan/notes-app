package ucl.ac.uk.model;

import java.util.ArrayList;
import java.util.List;

public class Note {
    private String name;
    private String text;
    private String url;
    private String imagePath;
    private String audioPath;
    private List<String> categories;

    public Note(String name, String text, String url, String imagePath, String audioPath, List<String> categories) {
        this.name = name;
        this.text = (text != null) ? text : "";
        this.url = (url != null) ? url : "";
        this.imagePath = (imagePath != null) ? imagePath : "";
        this.audioPath = (audioPath != null) ? audioPath : "";
        this.categories = (categories != null) ? categories : new ArrayList<>();
    }

    public Note(String name, String text, String url, String imagePath, List<String> categories) {
        this(name, text, url, imagePath, "", categories);
    }

    public String getName() { return name; }
    public String getText() { return text; }
    public String getUrl() { return url; }
    public String getImagePath() { return imagePath; }
    public String getAudioPath() { return audioPath; }
    public List<String> getCategories() { return categories; }
    public void setName(String name) { this.name = name; }
    public void setText(String text) { this.text = (text != null) ? text : ""; }
    public void setUrl(String url) { this.url = (url != null) ? url : ""; }
    public void setImagePath(String imagePath) { this.imagePath = (imagePath != null) ? imagePath : ""; }
    public void setAudioPath(String audioPath) { this.audioPath = (audioPath != null) ? audioPath : ""; }
    public void setCategories(List<String> categories) {
        this.categories = (categories != null) ? categories : new ArrayList<>();
    }
}
