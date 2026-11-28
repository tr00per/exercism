import java.util.stream.Stream;

public class DifferenceOfSquaresCalculator {

    public int computeSquareOfSumTo(int max) {
        int sum = Stream.iterate(1, x -> x + 1)
                .limit(max)
                .mapToInt(Integer::intValue)
                .sum();
        return sum * sum;
    }

    public int computeSumOfSquaresTo(int max) {
        return Stream.iterate(1, x -> x + 1)
                .limit(max)
                .mapToInt(i -> i * i)
                .sum();
    }

    public int computeDifferenceOfSquares(int max) {
        return computeSquareOfSumTo(max) - computeSumOfSquaresTo(max);
    }
}