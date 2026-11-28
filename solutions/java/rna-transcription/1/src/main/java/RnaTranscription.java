public class RnaTranscription {

    private char getReplacement(char ch) {
        switch (ch) {
            case 'G':
                return 'C';
            case 'C':
                return 'G';
            case 'T':
                return 'A';
            case 'A':
                return 'U';
        }
        throw new IllegalArgumentException("Unknown code: " + ch);
    }

    public String transcribe(String dnaStrand) {
        StringBuilder rna = new StringBuilder(dnaStrand.length());
        for (int i = 0; i < dnaStrand.length(); ++i) {
            rna.append(getReplacement(dnaStrand.charAt(i)));
        }
        return rna.toString();
    }
}