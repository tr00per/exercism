module Diamond (diamond) where

import Data.Char

diamond :: Char -> Maybe [String]
diamond c | not $ isAlpha c = Nothing
          | otherwise       = let upC = toUpper c
                              in Just $ diamond' succ 'A' (ord upC - ord 'A') []

diamond' :: (Char -> Char) -> Char -> Int -> [String] -> [String]
diamond' _ '@' _ accum
  = accum
diamond' _ c depth accum | ord c - ord 'A' > depth
  = diamond' pred (pred $ pred c) depth accum
diamond' next 'A' depth accum
  = let margin = replicate depth ' '
  in diamond' next (next 'A') depth
  $ (margin ++ "A" ++ margin) : accum
diamond' next c depth accum
  = let distance = ord c - ord 'A'
        margin = replicate (depth - distance) ' '
        space = replicate (2 * distance - 1) ' '
  in diamond' next (next c) depth
  $ (margin ++ [c] ++ space ++ [c] ++ margin) : accum
