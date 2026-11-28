module Anagram (anagramsFor) where

import           Data.Char (toLower)
import           Data.List (permutations)

anagramsFor :: String -> [String] -> [String]
anagramsFor candidate =
    let base = map toLower candidate
        everyBase = permutations base
    in filter ((\xs -> xs /= base && xs `elem` everyBase) . map toLower)