module ETL (transform) where

import           Data.Char (toLower)
import qualified Data.Map  as M

transform :: M.Map a String -> M.Map Char a
transform = M.fromList . concatMap tr . M.toList
    where tr :: (a, String) -> [(Char, a)]
          tr (x, s:ss) = (toLower s, x) : tr (x, ss)
          tr (_, [])   = []