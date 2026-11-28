module Garden
    ( Plant (..)
    , defaultGarden
    , garden
    , lookupPlants
    ) where

import           Data.List  (sort)
import           Data.Map   (Map)
import qualified Data.Map   as M
import           Data.Maybe (fromMaybe)

data Plant = Clover
           | Grass
           | Radishes
           | Violets
           deriving (Eq, Show)

defaultGarden :: String -> Map String [Plant]
defaultGarden = garden  [ "Alice", "Bob", "Charlie", "David"
                        , "Eve", "Fred", "Ginny", "Harriet"
                        , "Ileana", "Joseph", "Kincaid", "Larry"
                        ]

garden :: [String] -> String -> Map String [Plant]
garden students plants = M.fromList $ zipWith settle [0..] (sort students)
    where [r1, r2] = map (map trPlants) $ lines plants
          settle idx name = (name, slice2 idx r1 ++ slice2 idx r2)
          slice2 idx = take 2 . drop (idx * 2)

          trPlants 'C' = Clover
          trPlants 'G' = Grass
          trPlants 'R' = Radishes
          trPlants 'V' = Violets
          trPlants x   = error $ x : " <- unknown plant"

lookupPlants :: String -> Map String [Plant] -> [Plant]
lookupPlants student gar = fromMaybe [] $ M.lookup student gar