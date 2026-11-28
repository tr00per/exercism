module ComplexNumbers
(Complex(..),
 conjugate,
 abs,
 exp,
 mul,
 add,
 sub,
 div,
 complex) where

import Prelude hiding (div, abs, exp, recip)
import qualified Prelude as P

-- Data definition -------------------------------------------------------------
data Complex a
  = Complex
  { real :: a
  , imaginary :: a
  }
  deriving(Eq, Show)

complex :: (a, a) -> Complex a
complex (r, i) = Complex r i

-- unary operators -------------------------------------------------------------
conjugate :: Num a => Complex a -> Complex a
conjugate (Complex r i) = Complex r (-i)

abs :: Floating a => Complex a -> a
abs (Complex r i) = sqrt (r*r + i*i)

exp :: Floating a => Complex a -> Complex a
exp (Complex r i) = Complex (P.exp r * P.cos i) (P.exp r * P.sin i)

-- binary operators ------------------------------------------------------------
mul :: Num a => Complex a -> Complex a -> Complex a
mul (Complex r1 i1) (Complex r2 i2) = Complex (r1 * r2 - i1 * i2) (i1 * r2 + r1 * i2)

add :: Num a => Complex a -> Complex a -> Complex a
add (Complex r1 i1) (Complex r2 i2) = Complex (r1+r2) (i1+i2) 

sub :: Num a => Complex a -> Complex a -> Complex a
sub (Complex r1 i1) (Complex r2 i2) = Complex (r1-r2) (i1-i2)

div :: Fractional a => Complex a -> Complex a -> Complex a
div c1 c2 = mul c1 (recip c2)

recip :: Fractional a => Complex a -> Complex a
recip (Complex r i) = Complex (r / (r*r + i*i)) ((-i) / (r*r + i*i))
