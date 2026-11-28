module GuessingGame (reply) where

reply :: Int -> String
reply 42            = "Correct"
reply x | x < 41    = "Too low"
        | x > 43    = "Too high"
        | otherwise = "So close"
