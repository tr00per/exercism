module Yacht (yacht, Category(..)) where

import Data.List (groupBy, sort)

data Category = Ones
              | Twos
              | Threes
              | Fours
              | Fives
              | Sixes
              | FullHouse
              | FourOfAKind
              | LittleStraight
              | BigStraight
              | Choice
              | Yacht

yacht :: Category -> [Int] -> Int
yacht Ones           = sum . filter (== 1)
yacht Twos           = sum . filter (== 2)
yacht Threes         = sum . filter (== 3)
yacht Fours          = sum . filter (== 4)
yacht Fives          = sum . filter (== 5)
yacht Sixes          = sum . filter (== 6)
yacht FullHouse      = \ds -> case groups ds of
  [first,second] -> if length first `elem` [2,3] then sum first + sum second else 0
  _              -> 0
yacht FourOfAKind    = \ds -> case groups ds of
  [single]       -> sum $ drop 1 single
  [first,second] -> if length first == 4 then sum first
                    else if length second == 4 then sum second
                    else 0
  _              -> 0
yacht LittleStraight = \ds -> if sort ds == [1,2,3,4,5] then 30 else 0
yacht BigStraight    = \ds -> if sort ds == [2,3,4,5,6] then 30 else 0
yacht Choice         = sum
yacht Yacht          = \(d:ds) -> if all (== d) ds then 50 else 0

groups :: [Int] -> [[Int]]
groups = groupBy (==) . sort
