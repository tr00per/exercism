module LinkedList
    ( LinkedList
    , datum
    , fromList
    , isNil
    , new
    , next
    , nil
    , reverseLinkedList
    , toList
    ) where

data LinkedList a = Cons a (LinkedList a) | Nil deriving (Eq, Show)

instance Foldable LinkedList where
    foldr _ z Nil         = z
    foldr f z (Cons x xs) = f x $ foldr f z xs

datum :: LinkedList a -> a
datum (Cons x _) = x
datum Nil        = error "Cannot read datum of an empty list"

fromList :: [a] -> LinkedList a
fromList = foldr Cons Nil

isNil :: LinkedList a -> Bool
isNil Nil = True
isNil _   = False

new :: a -> LinkedList a -> LinkedList a
new = Cons

next :: LinkedList a -> LinkedList a
next Nil          = error "Cannot read next item from an empty list"
next (Cons _ nxt) = nxt

nil :: LinkedList a
nil = Nil

reverseLinkedList :: LinkedList a -> LinkedList a
reverseLinkedList linkedList = rev linkedList Nil
    where rev Nil rxs         = rxs
          rev (Cons x xs) rxs = rev xs (Cons x rxs)

toList :: LinkedList a -> [a]
toList = foldr (:) []