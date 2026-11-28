module Pangram (isPangram) where

import           Data.Char

isPangram :: String -> Bool
isPangram text = all (`elem` lowed) ['a'..'z']
    where lowed = map toLower text