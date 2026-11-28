module CustomSet
  ( delete
  , difference
  , empty
  , fromList
  , insert
  , intersection
  , isDisjointFrom
  , isSubsetOf
  , member
  , null
  , size
  , toList
  , union
  ) where

import Prelude hiding (null)

data CustomSet a
  = Empty
  | Node a (CustomSet a) (CustomSet a)
  deriving (Show)

instance Eq a => Eq (CustomSet a) where
  (==) Empty Empty = True
  (==) Empty a     = False
  (==) a Empty     = False
  (==) a b         = toList a == toList b

delete :: Ord a => a -> CustomSet a -> CustomSet a
delete x n@Empty = n
delete x (Node n l r)
  | x == n = union l r
  | x < n  = Node n (delete x l) r
  | x > n  = Node n l (delete x r)

difference :: Ord a => CustomSet a -> CustomSet a -> CustomSet a
difference setA setB = foldr delete setA $ toList setB

empty :: CustomSet a
empty = Empty

fromList :: Ord a => [a] -> CustomSet a
fromList = foldr insert empty

insert :: Ord a => a -> CustomSet a -> CustomSet a
insert x Empty = Node x Empty Empty
insert x node@(Node n l r)
  | x == n = node
  | x < n  = Node n (insert x l) r
  | x > n  = Node n l (insert x r)

intersection :: Ord a => CustomSet a -> CustomSet a -> CustomSet a
intersection Empty _ = Empty
intersection _ Empty = Empty
intersection setA setB
  = fromList $ filter (flip member $ setB) $ toList setA

isDisjointFrom :: Ord a => CustomSet a -> CustomSet a -> Bool
isDisjointFrom Empty _ = True
isDisjointFrom _ Empty = True
isDisjointFrom a b
  = null $ intersection a b

isSubsetOf :: Ord a => CustomSet a -> CustomSet a -> Bool
isSubsetOf a Empty = a == Empty
isSubsetOf Empty b = True
isSubsetOf (Node an al ar) b
  = an `member` b
  && al `isSubsetOf` b
  && ar `isSubsetOf` b

member :: Ord a => a -> CustomSet a -> Bool
member x Empty = False
member x (Node n l r)
  | x == n = True
  | x < n  = member x l
  | x > n  = member x r

null :: CustomSet a -> Bool
null Empty = True
null _     = False

size :: CustomSet a -> Int
size Empty = 0
size (Node _ l r)
  = 1 + size l + size r 

toList :: CustomSet a -> [a]
toList Empty        = []
toList (Node x l r) = toList l ++ [x] ++ toList r

union :: Ord a => CustomSet a -> CustomSet a -> CustomSet a
union Empty Empty = Empty
union a Empty     = a
union Empty b     = b
union a b         = foldr insert a $ toList b
