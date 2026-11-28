module Bob (responseFor) where

import           Data.Char (isAlpha, isSpace, isUpper)

responseFor :: String -> String
responseFor xs | null xst =
    "Fine. Be that way!"
               | any isAlpha xst && all (\ch -> not (isAlpha ch) || isAlpha ch && isUpper ch) xst =
    "Whoa, chill out!"
               | last xst == '?' =
    "Sure."
               | otherwise =
    "Whatever."
    where trim = let dropAndSwitch = reverse . dropWhile isSpace
                 in dropAndSwitch . dropAndSwitch
          xst = trim xs