module DNA (toRNA) where

toRNA :: String -> Maybe String
toRNA = mapM tr
    where tr 'G' = Just 'C'
          tr 'C' = Just 'G'
          tr 'T' = Just 'A'
          tr 'A' = Just 'U'
          tr _   = Nothing