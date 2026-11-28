module Meetup (Weekday(..), Schedule(..), meetupDay) where

import           Data.List          (iterate)
import           Data.Time.Calendar (Day, addDays, fromGregorian, toGregorian)
import           Data.Time.Format   (defaultTimeLocale, formatTime)

data Weekday = Monday
             | Tuesday
             | Wednesday
             | Thursday
             | Friday
             | Saturday
             | Sunday
             deriving (Read, Eq)

data Schedule = First
              | Second
              | Third
              | Fourth
              | Last
              | Teenth

meetupDay :: Schedule -> Weekday -> Integer -> Int -> Day
meetupDay schedule weekday year month =
          let startOfMonth = fromGregorian year month 1
              endOfMonth = fromGregorian year month 31
          in findDay [startOfMonth..endOfMonth]

      where

          findDay :: [Day] -> Day
          findDay =
              let sameMonth = undefined
                  getWeekday = read . formatTime defaultTimeLocale "%A"
                  weekdayMatches d = getWeekday d == weekday
              in pick schedule . filter weekdayMatches

          pick :: Schedule -> [Day] -> Day
          pick First  = head
          pick Second = head . tail
          pick Third  = (!! 2)
          pick Fourth = (!! 3)
          pick Last   = last
          pick Teenth = let trd (_, _, x) = x
                            dayPair x = (trd $ toGregorian x, x)
                            isTeenth (d, _) = d > 12 && d < 20
                        in snd . head . filter isTeenth . map dayPair