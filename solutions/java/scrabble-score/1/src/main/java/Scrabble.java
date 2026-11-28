import java.util.HashMap;
import java.util.Map;
import java.util.stream.Stream;

import static java.util.Objects.requireNonNull;

class Scrabble {

    private final int score;

    private static final Map<Character, Integer> points;

    static {
        points = new HashMap<>();

        points.put('D', 2);
        points.put('G', 2);

        points.put('B', 3);
        points.put('C', 3);
        points.put('M', 3);
        points.put('P', 3);

        points.put('F', 4);
        points.put('H', 4);
        points.put('V', 4);
        points.put('W', 4);
        points.put('Y', 4);

        points.put('K', 5);

        points.put('J', 8);
        points.put('X', 8);

        points.put('Q', 10);
        points.put('Z', 10);
    }

    Scrabble(String word) {
        requireNonNull(word);
        String normalized = word.trim().toUpperCase();
        if (normalized.isEmpty()) {
            score = 0;
        } else {
            score = Stream.of(normalized.split(""))
                    .mapToInt(ch -> points.getOrDefault(ch.charAt(0), 1))
                    .sum();
        }
    }

    int getScore() {
        return score;
    }

}