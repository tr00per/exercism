module WordCount (wordCount) where

import           Data.Char
import           Data.List.Extra (replace, unsnoc)
import qualified Data.Map as Map

wordCount :: String -> [(String, Int)]
wordCount = Map.toAscList . histogram . normalize

normalize :: String -> [String]
normalize = map unquote
          . words
          . replaceMany ".:,!&@$%^&\t\n" ' '
          . map toLower

histogram :: [String] -> Map.Map String Int
histogram = foldr (\wrd hist ->
  Map.insertWith (+) wrd 1 hist) empty

empty :: Map.Map String Int
empty = Map.empty

replaceMany :: [Char] -> Char -> String -> String
replaceMany from to (x:xs)
  | x `elem` from = to : replaceMany from to xs
  | otherwise     = x : replaceMany from to xs
replaceMany _ _ []
  = []

unquote :: String -> String
unquote ('\'' : xs)
  | Just (wrd, '\'') <- unsnoc xs = wrd
unquote xs
  = xs
