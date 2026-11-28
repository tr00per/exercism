module DNA (nucleotideCounts) where

import qualified Data.Map as M
import qualified Data.Set as S

nucleotideCounts :: String -> Either String (M.Map Char Int)
nucleotideCounts xs = checkErrors $ M.fromListWith (+) $ initial ++ countDna xs
    where
        initial = [('A', 0), ('C', 0), ('G', 0), ('T', 0)]
        checkErrors m = if M.keysSet m == S.fromList ['A', 'C', 'G', 'T']
                        then Right m
                        else Left "Unknown keys present in chain"

        countDna :: String -> [(Char, Int)]
        countDna s = zip s [1,1..]