module PrimeFactors (primeFactors) where

import           Control.Monad.State (State, execState, modify)

type Start = Integer
type Primes = [Integer]
type Factors = [Integer]

primeFactors :: Start -> Factors
primeFactors n = reverse $ execState (factoring n primes) []
    where
        factoring :: Start -> Primes -> State Factors ()
        factoring 1 _  = return ()
        factoring n pps@(p:ps) =
            if n `mod` p == 0
            then modify (\xs -> p:xs) >> factoring (n `div` p) pps
            else factoring n ps

        primes = let primes' (x:xs) = x:[p | p <- xs, p `mod` x /= 0]
                 in 2:primes' [3,5..]