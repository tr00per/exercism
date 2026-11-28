module Minesweeper (annotate) where

import Data.Char (intToDigit)

annotate :: [String] -> [String]
annotate board = map (map countNeighbours) (indexed board)
  where
    indexed =  map (\(y, xs) -> map (\(x, c) -> (y, x, c)) xs) . map (\(y, x) -> (y, zip [0..] x)) . zip [0..]

    maxY = length board
    maxX = length (head board)

    countNeighbours (y, x, c) = if c == '*' then '*' else showCounter $ sum $
      [ getNeightbour (y-1) (x-1), getNeightbour (y-1) x, getNeightbour (y-1) (x+1)
      , getNeightbour y     (x-1), 0,                     getNeightbour y     (x+1)
      , getNeightbour (y+1) (x-1), getNeightbour (y+1) x, getNeightbour (y+1) (x+1)
      ]

    showCounter x = if x == 0 then ' ' else intToDigit x

    getNeightbour y x = if y < 0 || y >= maxY || x < 0 || x >= maxX then 0
                        else if (board !! y) !! x == '*' then 1 else 0