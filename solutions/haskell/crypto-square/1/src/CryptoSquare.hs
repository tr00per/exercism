module CryptoSquare (encode) where

import Data.Char (toLower, isAlphaNum)
import Data.List (transpose)

encode :: String -> String
encode = unwords . transpose . fitInABox . normalize

normalize :: String -> String
normalize = map toLower . filter isAlphaNum

fitInABox :: String -> [String]
fitInABox xs = let (r, c) = findRectangle xs
   in boxIt c r xs

findRectangle :: String -> (Int, Int)
findRectangle xs = let len = length xs
                       m = floor . sqrt . fromIntegral $ len
   in head $ [(a, b) | (a, b) <- [(m, m), (m, m+1), (m+1, m+1), (m+1, m+2)], a * b >= len]

boxIt :: Int -> Int -> String -> [String]
boxIt c r = take r . map (padSpaceRight c . fst) . continousSplit c

padSpaceRight :: Int -> String -> String
padSpaceRight p xs = let missing = p - length xs
                         padding = take missing $ repeat ' '
                     in xs ++ padding

continousSplit :: Int -> [a] -> [([a], [a])]
continousSplit n xs = tail $ iterate (splitSecond n) ([], xs)

splitSecond :: Int -> ([a], [a]) -> ([a], [a])
splitSecond n (_, xs) = splitAt n xs
