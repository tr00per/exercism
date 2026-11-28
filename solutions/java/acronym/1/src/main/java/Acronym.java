import java.util.stream.Stream;

import static java.util.Objects.requireNonNull;
import static java.util.stream.Collectors.joining;

class Acronym {

    private final String acronym;

    Acronym(String phrase) {
        requireNonNull(phrase);
        acronym = Stream.of(phrase.split("\\W+"))
                .filter(s -> !s.isEmpty())
                .map(s -> s.charAt(0))
                .map(ch -> ch.toString().toUpperCase())
                .collect(joining());
    }

    String get() {
        return acronym;
    }

}