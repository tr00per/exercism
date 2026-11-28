module ResistorColors (Color(..), Resistor(..), label, ohms) where

data Color =
    Black
  | Brown
  | Red
  | Orange
  | Yellow
  | Green
  | Blue
  | Violet
  | Grey
  | White
  deriving (Show, Enum, Bounded)

newtype Resistor = Resistor { bands :: (Color, Color, Color) }
  deriving Show

label :: Resistor -> String
label resistor = case ohms resistor of
  val | val >= giga -> show (val `div` giga) ++ " gigaohms"
      | val >= mega -> show (val `div` mega) ++ " megaohms"
      | val >= kilo -> show (val `div` kilo) ++ " kiloohms"
      | otherwise   -> show val ++ " ohms"
  where kilo = 1000
        mega = 1000000
        giga = 1000000000

ohms :: Resistor -> Int
ohms Resistor{bands=(a, b, c)} = (fromEnum a * 10 + fromEnum b) * 10 ^ (fromEnum c)
