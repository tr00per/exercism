module Squares (difference, squareOfSums, sumOfSquares) where

difference :: Integral a => a -> a
difference n = squareOfSums n - sumOfSquares n

squareOfSums :: Integral a => a -> a
squareOfSums n = let s = sum [1..n] in s * s

sumOfSquares :: Integral a => a -> a
sumOfSquares n = sum [x*x | x <- [1..n]]