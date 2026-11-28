module RunLength (decode, encode) where

import           Control.Arrow (first)
import           Data.Char     (isDigit)
import           Data.List     (group, span)

decode :: String -> String
decode = concat . concatMap (uncurry replicate) . spanGroup
    where spanGroup :: String -> [(Int, String)]
          spanGroup "" = []
          spanGroup xs = let (rep, rest) = span isDigit xs
                             repetitions = read $ showOnes rep
                         in (repetitions, [head rest]) : spanGroup (tail rest)

          showOnes s = if null s then "1" else s

encode :: String -> String
encode = concatMap (uncurry (++) . first hideOnes . both (show .length) ((:[]) . head)) . group
    where both :: (a -> b) -> (a -> c) -> a -> (b, c)
          both f g x = (f x, g x)

          hideOnes s = if s == "1" then "" else s