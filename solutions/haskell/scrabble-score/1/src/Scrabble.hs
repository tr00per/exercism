module Scrabble (scoreLetter, scoreWord) where

import           Data.Char (isAlpha, toLower)

scoreLetter :: Char -> Integer
scoreLetter = score . toLower
    where score l | l `elem` "dg"    = 2
                  | l `elem` "bcmp"  = 3
                  | l `elem` "fhvwy" = 4
                  | l == 'k'         = 5
                  | l `elem` "jx"    = 8
                  | l `elem` "qz"    = 10
                  | isAlpha l        = 1
                  | otherwise        = 0

scoreWord :: String -> Integer
scoreWord = sum . map scoreLetter