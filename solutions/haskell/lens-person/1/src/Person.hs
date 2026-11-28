{-# LANGUAGE TemplateHaskell #-}
module Person
  ( Address (..)
  , Born    (..)
  , Name    (..)
  , Person  (..)
  , bornStreet
  , renameStreets
  , setBirthMonth
  , setCurrentStreet
  ) where

import Control.Lens       (Lens', makeLensesFor, over, (.~), (^.))
import Data.Time.Calendar (Day, fromGregorian, toGregorian)

data Person = Person { _name    :: Name
                     , _born    :: Born
                     , _address :: Address
                     }

data Name = Name { _foreNames :: String
                 , _surName   :: String
                 }

data Born = Born { _bornAt :: Address
                 , _bornOn :: Day
                 }

data Address = Address { _street      :: String
                       , _houseNumber :: Int
                       , _place       :: String
                       , _country     :: String
                       }

$(makeLensesFor [("_name", "name"), ("_born", "born"), ("_address", "address")] ''Person)
$(makeLensesFor [("_foreNames", "foreNames"), ("_surName", "surName")] ''Name)
$(makeLensesFor [("_bornAt", "bornAt"), ("_bornOn", "bornOn")] ''Born)
$(makeLensesFor [("_street", "street"), ("_houseNumber", "houseNumber"), ("_place", "place"), ("_country", "country")] ''Address)

bornStreet :: Born -> String
bornStreet target = target ^. (bornAt . street)

setCurrentStreet :: String -> Person -> Person
setCurrentStreet newStreet person = (address . street) .~ newStreet $ person

setBirthMonth :: Int -> Person -> Person
setBirthMonth newMonth person = (born . bornOn) .~ newDate $ person
  where (oldYear, _, oldDay) = toGregorian $ person ^. (born . bornOn)
        newDate = fromGregorian oldYear newMonth oldDay

renameStreets :: (String -> String) -> Person -> Person
renameStreets f person = over (address . street) f $ over (born . bornAt . street) f person
