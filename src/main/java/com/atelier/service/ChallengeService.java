package com.atelier.service;

import com.atelier.model.Challenge;

import java.util.List;
import java.util.concurrent.ThreadLocalRandom;

public class ChallengeService {

    private final List<Challenge> challenges = List.of(

            new Challenge(
                    "Midnight in Paris",
                    "Design an elegant evening outfit using black, gold and burgundy.",
                    "Intermediate",
                    "Parisian Luxury"
            ),

            new Challenge(
                    "Cherry Affair",
                    "Create a romantic outfit inspired by cherries and vintage fashion.",
                    "Beginner",
                    "Romantic Editorial"
            ),

            new Challenge(
                    "Golden Hour",
                    "Design a summer outfit inspired by the colours of a sunset.",
                    "Beginner",
                    "Summer Couture"
            ),

            new Challenge(
                    "The Royal Edit",
                    "Create a statement gown using velvet and antique gold accents.",
                    "Advanced",
                    "Royal Couture"
            ),

            new Challenge(
                    "Monochrome Muse",
                    "Design an entire outfit using different shades of one colour.",
                    "Intermediate",
                    "Minimalism"
            ),

            new Challenge(
                    "A Walk Through Versailles",
                    "Create a modern outfit inspired by historical French fashion.",
                    "Advanced",
                    "Historical Romance"
            ),

            new Challenge(
                    "Sunday in Provence",
                    "Design a relaxed outfit using linen and soft neutral colours.",
                    "Beginner",
                    "French Countryside"
            ),

            new Challenge(
                    "After Hours",
                    "Create a dramatic party outfit using satin and metallic accents.",
                    "Intermediate",
                    "Evening Glamour"
            ),

            new Challenge(
                    "The Future of Fashion",
                    "Imagine an outfit for a futuristic runway collection.",
                    "Advanced",
                    "Futurism"
            ),

            new Challenge(
                    "The Ballet Edit",
                    "Design a delicate outfit inspired by ballet and soft textures.",
                    "Beginner",
                    "Balletcore"
            ),

            new Challenge(
                    "Letters from Milan",
                    "Design a sophisticated outfit using tailored silhouettes.",
                    "Intermediate",
                    "Italian Elegance"
            ),

            new Challenge(
                    "La Vie en Rose",
                    "Create a dreamy outfit using blush pink, ivory and lace.",
                    "Beginner",
                    "French Romance"
            )
    );

    public List<Challenge> getAllChallenges() {
        return challenges;
    }

    public Challenge getRandomChallenge() {

        int index = ThreadLocalRandom.current()
                .nextInt(challenges.size());

        return challenges.get(index);
    }
}