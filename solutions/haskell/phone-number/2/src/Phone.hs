{-# LANGUAGE FlexibleContexts #-}
{-# LANGUAGE QuasiQuotes      #-}
module Phone (number) where

import           Data.Char             (isNumber)
import           Text.Regex.PCRE.Heavy (re, (=~))


number :: String -> Maybe String
number = fmap skipCC . validate . strip
    where strip = filter isNumber
          validate xs = if isValid xs then Just xs else Nothing
          isValid = (=~ [re|^1?([2-9]\d{2}){2}\d{4}$|])
          skipCC xs = if head xs == '1' then tail xs else xs