public class Twofer {
    public String twofer(String name) {
        String effectiveName = name == null ? "you" : name;
        return "One for " + effectiveName + ", one for me.";
    }
}