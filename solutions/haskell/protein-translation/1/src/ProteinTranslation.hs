{-# LANGUAGE TupleSections #-}
module ProteinTranslation (proteins) where

import Data.List (unfoldr)

proteins :: String -> Maybe [String]
proteins = Just . unfoldr protein

protein :: String -> Maybe (String, String)
protein (a:b:c:xs) = (, xs) <$> translate [a,b,c]
protein _          = Nothing

translate :: String -> Maybe String
translate "AUG" = Just "Methionine"
translate "UUU" = Just "Phenylalanine"
translate "UUC" = Just "Phenylalanine"
translate "UUA" = Just "Leucine"
translate "UUG" = Just "Leucine"
translate "UCU" = Just "Serine"
translate "UCC" = Just "Serine"
translate "UCA" = Just "Serine"
translate "UCG" = Just "Serine"
translate "UAU" = Just "Tyrosine"
translate "UAC" = Just "Tyrosine"
translate "UGU" = Just "Cysteine"
translate "UGC" = Just "Cysteine"
translate "UGG" = Just "Tryptophan"
translate "UAA" = Nothing
translate "UAG" = Nothing
translate "UGA" = Nothing
