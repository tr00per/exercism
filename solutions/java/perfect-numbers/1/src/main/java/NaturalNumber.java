import java.util.HashSet;
import java.util.Set;

class NaturalNumber {

    private final Classification classification;

    public NaturalNumber(int nn) {
        if (nn <= 0) {
            throw new IllegalArgumentException("You must supply a natural number (positive integer)");
        }

        int sum = gatherFactors(nn).stream().reduce(0, (a, b) -> a + b);

        if (sum == nn) {
            classification = Classification.PERFECT;
        } else if (sum > nn) {
            classification = Classification.ABUNDANT;
        } else {
            classification = Classification.DEFICIENT;
        }

    }

    // \nn -> 1 : concat [[x, nn `div` x] | x <- [2..(floor . sqrt . fromIntegral) nn], nn `mod` x == 0]
    private Set<Integer> gatherFactors(int nn) {
        Set<Integer> factors = new HashSet<>();
        int limit = (int) Math.floor(Math.sqrt(nn));
        for (int x = 1; x <= limit; ++x) {
            if (nn % x == 0) {
                factors.add(x);
                factors.add(nn / x);
            }
        }
        factors.remove(nn);
        return factors;
    }

    public Classification getClassification() {
        return classification;
    }
}