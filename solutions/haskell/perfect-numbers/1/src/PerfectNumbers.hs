module PerfectNumbers (classify, Classification(..)) where

data Classification = Deficient | Perfect | Abundant deriving (Eq, Show)

classify :: Int -> Maybe Classification
classify x | x <= 0          = Nothing
           | sumFactors == x = Just Perfect
           | sumFactors >  x = Just Abundant
           | otherwise       = Just Deficient
  where sumFactors = sum $ factors x

factors :: Int -> [Int]
factors x = [ factor | factor <- [1..x `div` 2], x `mod` factor == 0]
