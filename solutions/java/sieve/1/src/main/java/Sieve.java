import io.vavr.collection.Stream;
import lombok.Getter;

import java.util.List;

class Sieve {
    @Getter(lazy = true)
    private final List<Integer> primes = computePrimes().takeWhile(x -> x <= getMaxPrime()).asJava();

    @Getter
    private final int maxPrime;

    // primes = let sieve (x:xs) = x : [ n | n <- tail xs, n `mod` x /= 0 ] in sieve [2..]
    private Stream<Integer> computePrimes() {
        return sieve(Stream.from(2));
    }

    private Stream<Integer> sieve(Stream<Integer> from) {
        Integer head = from.head();
        return Stream.cons(head, () -> sieve(from.tail().filter(x -> x % head != 0)));
    }

    Sieve(int maxPrime) {
        this.maxPrime = maxPrime;
    }

}