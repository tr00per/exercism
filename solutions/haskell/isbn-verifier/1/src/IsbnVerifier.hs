module IsbnVerifier (isbn) where

import Data.Char (digitToInt, isDigit)
import Data.List (findIndex, concatMap)

isbn :: String -> Bool
isbn = formatCheck (check . sum . zipWith (*) weights) makeDigits
  where
    weights = [10,9..1]

    check :: Int -> Bool
    check x = x `mod` 11 == 0

formatCheck :: ([Int] -> Bool) -> (String -> [Int]) -> String -> Bool
formatCheck sumCheck normalize xs =
  case findIndex (== 'X') xs of
    Nothing               -> continue
    Just x
      | x == lastPosition -> continue
      | otherwise         -> False
  where
    lastPosition = length xs - 1

    continue = let normalized = normalize xs in
      case length normalized of
        10 -> sumCheck normalized
        _  -> False

makeDigits :: String -> [Int]
makeDigits = concatMap translate
  where
    translate 'X' = [10]
    translate x | isDigit x = [digitToInt x]
                | otherwise = []
