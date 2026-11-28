public class PangramChecker {

    private static final char[] alphabet;

    static {
        alphabet = new char['z' - 'a' + 1];
        for (char ch = 'a'; ch <= 'z'; ++ch) {
            alphabet[ch - 'a'] = ch;
        }
    }

    public boolean isPangram(String input) {
        String lowed = input.toLowerCase();
        for (Character ch : alphabet) {
            if (lowed.indexOf(ch) == -1) {
                return false;
            }
        }
        return true;
    }

}