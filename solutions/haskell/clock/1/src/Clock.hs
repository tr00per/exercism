module Clock (addDelta, fromHourMin, toString) where

data Clock = Clock Int Int
  deriving Eq

zero = Clock 0 0

fromHourMin :: Int -> Int -> Clock
fromHourMin hour min = addDelta hour min zero

toString :: Clock -> String
toString (Clock h m) = pad h ++ ":" ++ pad m
  where pad number = if number < 10 && number >= 0
                       then "0" ++ show number
                       else show number

addDelta :: Int -> Int -> Clock -> Clock
addDelta hour min (Clock h m) = Clock dhour mmin
  where (mhour, mmin) = (m + min) `divMod` 60
        dhour = (h + hour + mhour) `mod` 24
