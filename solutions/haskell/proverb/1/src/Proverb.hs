module Proverb(recite) where

recite :: [String] -> String
recite xs = iter (head xs) xs []

iter :: String -> [String] -> [String] -> String
iter _ [] _
  = []
iter first [_] accum
  = concat $ reverse $ ("And all for the want of a " ++ first ++ ".") : accum
iter first (one:two:xs) accum
  = iter first (two:xs) $ ("For want of a " ++ one ++ " the " ++ two ++ " was lost.\n") : accum
