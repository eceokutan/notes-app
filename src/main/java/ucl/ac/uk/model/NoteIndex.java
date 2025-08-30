package ucl.ac.uk.model;

import java.util.*;

public class NoteIndex {
    private List<Note> insertionOrder;

    public NoteIndex(List<Note> notes) {
        this.insertionOrder = new ArrayList<>(notes);
    }

    public List<Note> getSortedByName() {
        List<Note> sorted = new ArrayList<>(insertionOrder);
        sorted.sort(Comparator.comparing(Note::getName));
        return sorted;
    }
    public List<Note> getInsertionOrder() {
        return new ArrayList<>(insertionOrder);
    }
    public List<String> getSummaries() {
        List<String> summaries = new ArrayList<>();
        for (Note note : insertionOrder) {
            String preview = note.getText() != null ? note.getText() : "";
            preview = preview.length() > 100 ? preview.substring(0, 100) + "..." : preview;
            summaries.add(note.getName() + ": " + preview);
        }
        return summaries;
    }

    public void update(List<Note> newNotes) {
        this.insertionOrder = new ArrayList<>(newNotes);
    }
}
