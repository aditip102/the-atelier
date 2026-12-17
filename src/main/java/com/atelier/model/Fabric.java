package com.atelier.model;

public class Fabric {

    private final String name;
    private final String description;
    private final String texture;
    private final String season;
    private final String suitableFor;
    private final String color;

    public Fabric(String name, String description,
                  String texture, String season,
                  String suitableFor, String color) {

        this.name = name;
        this.description = description;
        this.texture = texture;
        this.season = season;
        this.suitableFor = suitableFor;
        this.color = color;
    }

    public String getName() {
        return name;
    }

    public String getDescription() {
        return description;
    }

    public String getTexture() {
        return texture;
    }

    public String getSeason() {
        return season;
    }

    public String getSuitableFor() {
        return suitableFor;
    }

    public String getColor() {
        return color;
    }
}