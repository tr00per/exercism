module BST
    ( BST
    , bstLeft
    , bstRight
    , bstValue
    , empty
    , fromList
    , insert
    , singleton
    , toList
    ) where

data BST a
  = Nil
  | Leaf a
  | Node a (BST a) (BST a)
  deriving (Eq, Show)

bstLeft :: BST a -> Maybe (BST a)
bstLeft (Node _ left _) = Just left
bstLeft _               = Nothing

bstRight :: BST a -> Maybe (BST a)
bstRight (Node _ _ right) = Just right
bstRight _                = Nothing

bstValue :: BST a -> Maybe a
bstValue (Node value _ _) = Just value
bstValue (Leaf value)     = Just value
bstValue _                = Nothing

empty :: BST a
empty = Nil

fromList :: Ord a => [a] -> BST a
fromList = foldl (flip insert) empty

insert :: Ord a => a -> BST a -> BST a
insert x (Node v l r)
  | x <= v    = Node v (insert x l) r
  | otherwise = Node v l (insert x r)
insert x (Leaf v)
  | x <= v    = Node v (Leaf x) Nil
  | otherwise = Node v Nil (Leaf x)
insert x Nil
  = Leaf x

singleton :: a -> BST a
singleton = Leaf

toList :: BST a -> [a]
toList (Node value left right)
  = toList left ++ [value] ++ toList right
toList (Leaf value)
  = [value]
toList Nil
  = []
