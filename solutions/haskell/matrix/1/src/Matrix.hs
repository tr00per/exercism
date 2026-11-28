module Matrix
    ( Matrix
    , cols
    , column
    , flatten
    , fromList
    , fromString
    , reshape
    , row
    , rows
    , shape
    , transpose
    ) where

-- For "transpose"
import qualified Data.List
--For "chunksOf" (requires adding new dependency: "extra")
import qualified Data.List.Extra
import           Data.Vector     (Vector)
import qualified Data.Vector     as V

-- Changed from data to newtype to decreases laziness, as suggested by "hlint"
newtype Matrix a = Matrix [[a]]
    deriving (Eq, Show)

cols :: Matrix a -> Int
cols (Matrix [])  = 0
cols (Matrix xss) = length (head xss)

column :: Int -> Matrix a -> Vector a
column x (Matrix xss) = V.fromList $ map (!! (x - 1)) xss

flatten :: Matrix a -> Vector a
flatten (Matrix xss) = V.fromList (concat xss)

fromList :: [[a]] -> Matrix a
fromList = Matrix

fromString :: Read a => String -> Matrix a
fromString = Matrix . map (map (read::Read a => String -> a) . words) . lines

reshape :: (Int, Int) -> Matrix a -> Matrix a
-- Using Data.List.Extra.chunksOf
reshape (a, b) (Matrix xss) = Matrix $ take a $ Data.List.Extra.chunksOf b $ concat xss

row :: Int -> Matrix a -> Vector a
row x (Matrix xss) = V.fromList $ xss !! (x - 1)

rows :: Matrix a -> Int
rows (Matrix xss) = length xss

shape :: Matrix a -> (Int, Int)
shape (Matrix [])  = (0, 0)
shape (Matrix xss) = (length xss, length (head xss))

transpose :: Matrix a -> Matrix a
-- Using Data.List.transpose
transpose (Matrix xss) = Matrix $ Data.List.transpose xss
------------------------------
-- My blind approach
-- transpose (Matrix [])  = Matrix []
-- transpose (Matrix xss) = Matrix $ take (length (head xss)) . map (map head) . iterate (map tail) $ xss
