module DND ( Character(..)
           , ability
           , modifier
           , character
           ) where

import Data.Functor    ((<$>))
import Data.List       (sort)
import Test.QuickCheck (Gen, choose)

data Character = Character
  { strength     :: Int
  , dexterity    :: Int
  , constitution :: Int
  , intelligence :: Int
  , wisdom       :: Int
  , charisma     :: Int
  , hitpoints    :: Int
  }
  deriving (Show, Eq)

modifier :: Int -> Int
modifier x = x `div` 2  - 5

ability :: Gen Int
ability = (sum . tail . sort) <$> sequence [ choose (1, 6) | _ <- [1..4] ]

character :: Gen Character
character = do
  str <- ability
  dex <- ability
  con <- ability
  int <- ability
  wis <- ability
  cha <- ability
  return $ Character str dex con int wis cha (10 + modifier con)
