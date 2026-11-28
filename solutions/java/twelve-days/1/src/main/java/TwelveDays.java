import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;
import java.util.stream.IntStream;

class TwelveDays {
    private static final List<String> things = Arrays.asList("twelve Drummers Drumming", "eleven Pipers Piping", "ten Lords-a-Leaping",
            "nine Ladies Dancing", "eight Maids-a-Milking", "seven Swans-a-Swimming", "six Geese-a-Laying",
            "five Gold Rings", "four Calling Birds", "three French Hens", "two Turtle Doves", "a Partridge in a Pear Tree");
    private static final List<String> numbers = Arrays.asList("first", "second", "third", "fourth", "fifth", "sixth",
            "seventh", "eighth", "ninth", "tenth", "eleventh", "twelfth");
    private static final String verseTemplate = "On the %s day of Christmas my true love gave to me, %s.\n";

    private String makeListOfThings(int limit) {
        return things.stream().skip(things.size() - limit).collect(Collectors.joining(", "));
    }

    String verse(int verseNumber) {
        String verse = String.format(verseTemplate, numbers.get(verseNumber - 1), makeListOfThings(verseNumber));
        if (verse.indexOf(',') != verse.lastIndexOf(',')) {
            return new StringBuilder(verse.length() + 4).append(verse).insert(verse.lastIndexOf(',') + 1, " and").toString();
        }
        return verse;
    }

    String verses(int startVerse, int endVerse) {
        return IntStream.rangeClosed(startVerse, endVerse).mapToObj(this::verse).collect(Collectors.joining("\n"));
    }

    String sing() {
        return verses(1, 12);
    }
}