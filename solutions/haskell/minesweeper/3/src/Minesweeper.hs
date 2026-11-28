module Minesweeper (annotate) where

import           Data.Char        (intToDigit)
import qualified Data.Matrix as M

bomb :: Char
bomb = '*'

annotate :: [String] -> [String]
annotate []    = []
annotate board = M.toLists $ M.mapPos countNeighbours matrixBoard
  where
    matrixBoard = M.fromLists board

    maxY = length board
    maxX = length (head board)

    countNeighbours :: (Int, Int) -> Char -> Char
    countNeighbours (y, x) c = if c == bomb then bomb else showCounter $ sum $
      [ getNeightbour (y-1) (x-1), getNeightbour (y-1) x, getNeightbour (y-1) (x+1)
      , getNeightbour y     (x-1), 0,                     getNeightbour y     (x+1)
      , getNeightbour (y+1) (x-1), getNeightbour (y+1) x, getNeightbour (y+1) (x+1)
      ]

    showCounter x = if x == 0 then ' ' else intToDigit x

    getNeightbour y x = if y < 1 || y > maxY || x < 1 || x > maxX then 0
                        else if M.unsafeGet y x matrixBoard == bomb then 1 else 0
