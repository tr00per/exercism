module Prime (nth) where

nth :: Int -> Maybe Integer
nth n | n < 1     = Nothing
      | otherwise = Just $ head $ drop (n-1) primes

primes :: [Integer]
primes = 2:3:5:7:11:13:[x | x <- [17,19..], notDivisible x]

notDivisible :: Integer -> Bool
notDivisible el = all (\x -> el `mod` x /= 0) $ potentialFactors el

potentialFactors :: Integer -> [Integer]
potentialFactors el = takeWhile (<= el `div` 2) primes
