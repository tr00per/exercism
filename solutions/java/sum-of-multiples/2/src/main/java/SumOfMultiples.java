import java.util.function.IntPredicate;
import java.util.stream.IntStream;

class SumOfMultiples {
    private int sum;

    SumOfMultiples(int number, int[] set) {
        IntPredicate onlyMultiples = isMultipleOfAny(set);
        sum = IntStream.range(1, number).filter(onlyMultiples).sum();
    }

    private IntPredicate isMultipleOfAny(int[] set) {
        return i -> IntStream.of(set).reduce(1, (p, x) -> p * (i % x)) == 0;
    }

    int getSum() {
        return sum;
    }
}