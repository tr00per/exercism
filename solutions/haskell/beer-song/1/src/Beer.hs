module Beer (song) where

import           Data.Char (toUpper)
import           Data.List (intercalate)

song :: String
song = intercalate "\n" $ map (mapHead toUpper . verse) [99,98..0] where
            verse n =
                bottles n ++ " of beer on the wall, " ++ bottles n ++ " of beer.\n\
                \" ++ consume n ++ ", " ++ bottles (prev n) ++ " of beer on the wall.\n"

            bottles 0 = "no more bottles"
            bottles 1 = "1 bottle"
            bottles n = show n ++ " bottles"

            prev 0 = 99
            prev n = n - 1

            consume 0 = "Go to the store and buy some more"
            consume n = "Take " ++ it n ++ " down and pass it around"

            it 1 = "it"
            it _ = "one"

mapHead _ []     = []
mapHead f (x:xs) = f x : xs