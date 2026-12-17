package com.atelier.model;

public class Challenge {

    private final String title;
    private final String description;
    private final String difficulty;
    private final String theme;

    public Challenge(String title, String description,
                     String difficulty, String theme) {

        this.title = title;
        this.description = description;
        this.difficulty = difficulty;
        this.theme = theme;
    }

    public String getTitle() {
        return title;
    }

    public String getDescription() {
        return description;
    }

    public String getDifficulty() {
        return difficulty;
    }

    public String getTheme() {
        return theme;
    }
}