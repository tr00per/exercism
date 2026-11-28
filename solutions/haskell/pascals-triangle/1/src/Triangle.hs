module Triangle (rows) where

import Data.List (unfoldr)

rows :: Int -> [[Integer]]
rows 0 = []
rows 1 = [[1]]
rows 2 = [[1], [1, 1]]
rows x = previousRows ++ [newRow]
  where
    previousRows = rows (x-1)
    previousRow = last previousRows
    newRow = 1 : unfoldr sums previousRow
    
    sums (a:b:xs) = Just (a+b, b:xs)
    sums [x]      = Just (x, [])
    sums []       = Nothing
