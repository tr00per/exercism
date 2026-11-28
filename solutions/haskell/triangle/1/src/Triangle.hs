module Triangle (TriangleType(..), triangleType) where

data TriangleType = Equilateral
                  | Isosceles
                  | Scalene
                  | Illegal
                  deriving (Eq, Show)

triangleType :: (Ord a, Num a) => a -> a -> a -> TriangleType
triangleType a b c = if isLegal then whatType else Illegal
    where isLegal = a + b > c && b + c > a && a + c > b
          whatType | a == b && b == c           = Equilateral
                   | a == b || b == c || a == c = Isosceles
                   | otherwise                  = Scalene