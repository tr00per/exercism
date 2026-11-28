module ArmstrongNumbers (armstrong) where

import           Data.Char (digitToInt)
import           Data.List (foldl')

armstrong :: (Show a, Integral a) => a -> Bool
armstrong x = toInteger x == toInteger (foldl' (\acc d -> acc + d ^ expon) 0 digits)
    where strX   = show x
          expon  = length strX
          digits = map digitToInt strX
