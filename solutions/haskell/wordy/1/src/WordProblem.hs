{-# LANGUAGE OverloadedStrings #-}
module WordProblem (answer) where

import Data.Attoparsec
import Data.Attoparsec.ByteString.Char8
import Data.Attoparsec.Combinator
import Data.ByteString.Char8 (pack)

answer :: String -> Maybe Integer
answer = maybeResult . parse wordy . pack

wordy :: Parser Integer
wordy = do
  string "What is "
  num0 <- signed decimal
  nums <- many' followup
  char '?'
  let result = foldl (flip ($)) num0 nums
  return result
  where
    op :: Integral a => Parser (a -> a -> a)
    op = choice
         [ string " plus " *> pure (+)
         , string " minus " *> pure (-)
         , string " multiplied by " *> pure (*)
         , string " divided by " *> pure (div)
         ]  

    followup :: Integral a => Parser (a -> a)
    followup = do
      o <- op
      n <- signed decimal
      return (`o` n)
