module Roman (numerals) where

numerals :: Integer -> Maybe String
numerals 0 = Nothing
numerals n = Just (roman n []) where
    roman 0 fs = foldr ($) "" fs
    roman x fs | x >= 1000 = roman (x - 1000) $ (++ "M"):fs
               | x >= 900  = roman (x - 900) $ (++ "CM"):fs
               | x >= 500  = roman (x - 500) $ (++ "D"):fs
               | x >= 400  = roman (x - 400) $ (++ "CD"):fs
               | x >= 100  = roman (x - 100) $ (++ "C"):fs
               | x >= 90   = roman (x - 90) $ (++ "XC"):fs
               | x >= 50   = roman (x - 50) $ (++ "L"):fs
               | x >= 40   = roman (x - 40) $ (++ "XL"):fs
               | x >= 10   = roman (x - 10) $ (++ "X"):fs
               | x >= 9    = roman (x - 9) $ (++ "IX"):fs
               | x >= 5    = roman (x - 5) $ (++ "V"):fs
               | x >= 4    = roman (x - 4) $ (++ "IV"):fs
               | x >= 1    = roman (x - 1) $ (++ "I"):fs
               | otherwise = error "Negative numbers are not supported"