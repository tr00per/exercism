module Grains (square, total) where

fields :: [Integer]
fields = 1 : iterate (*2) 2

square :: Integer -> Maybe Integer
square n | n >= 1 && n <= 64 = Just $ fields !! fromIntegral (n - 1)
         | otherwise         = Nothing

total :: Integer
total = sum $ take 64 fields