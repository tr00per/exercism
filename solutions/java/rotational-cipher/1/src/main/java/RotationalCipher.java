import java.util.stream.IntStream;

public class RotationalCipher {
    private static final String alphabet = new String(IntStream.rangeClosed('a', 'z').toArray(), 0, 'z' - 'a' + 1);
    private final String rot;

    public RotationalCipher(int shift) {
        int normalized = shift % alphabet.length();
        rot = new StringBuilder(alphabet).append(alphabet).substring(normalized, normalized + alphabet.length());
    }

    public String rotate(String input) {
        if (input == null) {
            return null;
        }
        return new String(input.chars().map(this::transform).toArray(), 0, input.length());
    }

    private int transform(int ch) {
        if (!Character.isLetter(ch)) {
            return ch;
        }
        int tr = rot.charAt(Character.toLowerCase(ch) - 'a');
        return Character.isUpperCase(ch) ? Character.toUpperCase(tr) : tr;
    }
}