module Isogram (isIsogram) where

import           Data.Char
import           Data.List

isIsogram :: String -> Bool
isIsogram = noPairs . group . sort . map toLower . filter isAlpha where
    noPairs = all (\xs -> length xs < 2)
