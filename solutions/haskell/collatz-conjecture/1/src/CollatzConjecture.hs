{-# LANGUAGE BangPatterns #-}

module CollatzConjecture (collatz) where

collatz :: Integer -> Maybe Integer
collatz x = loop 0 x where
    loop !n !i | i <= 0         = Nothing
               | i == 1         = Just n
               | i `mod` 2 == 0 = loop (n+1) (i `div` 2)
               | otherwise      = loop (n+1) (3 * i + 1)
