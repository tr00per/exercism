module Robot
    ( Bearing(East,North,South,West)
    , bearing
    , coordinates
    , mkRobot
    , simulate
    , turnLeft
    , turnRight
    ) where

data Bearing = North
             | East
             | South
             | West
             deriving (Eq, Show)

type Position = (Integer, Integer)

data Robot = Robot { dir :: Bearing
                   , pos :: Position
                   }

bearing :: Robot -> Bearing
bearing = dir

coordinates :: Robot -> Position
coordinates = pos

mkRobot :: Bearing -> Position -> Robot
mkRobot = Robot

simulate :: Robot -> String -> Robot
simulate = foldl go
    where go r 'A' = r {pos = advance (dir r) (pos r)}
          go r 'L' = r {dir = turnLeft (dir r)}
          go r 'R' = r {dir = turnRight (dir r)}

advance :: Bearing -> Position -> Position
advance North (x, y) = (x, y+1)
advance East (x, y)  = (x+1, y)
advance South (x, y) = (x, y-1)
advance West (x, y)  = (x-1, y)

turnLeft :: Bearing -> Bearing
turnLeft North = West
turnLeft West  = South
turnLeft South = East
turnLeft East  = North

turnRight :: Bearing -> Bearing
turnRight North = East
turnRight East  = South
turnRight South = West
turnRight West  = North