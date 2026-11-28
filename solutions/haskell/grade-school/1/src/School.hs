module School (School, add, empty, grade, sorted) where

import           Data.List  (sortOn)
import qualified Data.Map   as M
import           Data.Maybe (fromMaybe)

newtype School = School (M.Map Int [String])

add :: Int -> String -> School -> School
add gradeNum student (School school) = School $ M.insertWith insert gradeNum [student] school
    where insert :: [String] -> [String] -> [String]
          insert xs [] = xs
          insert [] ys = ys
          insert xxs@(x:xs) yys@(y:ys) | x < y     = x : insert xs yys
                                       | otherwise = y : insert xxs ys

empty :: School
empty = School M.empty

grade :: Int -> School -> [String]
grade gradeNum (School school) = fromMaybe [] (M.lookup gradeNum school)

sorted :: School -> [(Int, [String])]
sorted (School school) = sortOn fst $ M.toList school