module Acronym (abbreviate) where

import           Data.Char (isAlpha, isPunctuation, isUpper, toUpper)

abbreviate :: String -> String
abbreviate = concatMap mkAcronym . findLetters
    where mkAcronym :: (Char, [String]) -> String
          mkAcronym (h, t) = map toUpper (h : concat t)

          findLetters :: String -> [(Char, [String])]
          findLetters = map findFirstAndRest .  words

          findFirstAndRest :: String -> (Char, [String])
          findFirstAndRest w = (head w, findMore $ tail w)

          findMore :: String -> [String]
          findMore "" = []
          findMore xs | all uppercaseLetter xs = []
            where uppercaseLetter ch = not (isAlpha ch) || isUpper ch
          findMore (x:xs) | isUpper x       = [x] : findMore xs
                          | isPunctuation x = [head xs] : findMore (tail xs)
                          | otherwise       = findMore xs