module Luhn (isValid) where

isValid :: String -> Bool
isValid xs = let sanitized = noSpaces xs in
             if invalidLength sanitized then False
             else checkLuhn sanitized
  where
    invalidLength (_:[]) = True
    invalidLength []     = True
    invalidLength _      = False

    checkLuhn = check . sum . normalize . doubleEvenFromRight . toDigits

    check x = x `mod` 10 == 0
    
    normalize = map (\x -> if x > 9 then x - 9 else x)

    doubleEvenFromRight = doubleEvenFromLeft . reverse

    doubleEvenFromLeft (x:y:xs) = x : y * 2 : doubleEvenFromLeft xs
    doubleEvenFromLeft [x]      = [x]
    doubleEvenFromLeft []       = []

    toDigits = map (\x -> read [x]::Int)

    noSpaces = filter (/= ' ')