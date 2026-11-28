module BankAccount
    ( BankAccount
    , closeAccount
    , getBalance
    , incrementBalance
    , openAccount
    ) where

import Control.Concurrent

data BankAccount = BankAccount { open :: MVar Bool, balance :: MVar Integer }

peek :: MVar a -> IO a
peek var = do
  value <- takeMVar var
  putMVar var value
  return value

ifOpen :: BankAccount -> (BankAccount -> IO a) -> IO (Maybe a)
ifOpen account f = do
  isOpen <- peek (open account)
  if isOpen then do
      result <- f account
      return $ Just result
    else
      return Nothing

closeAccount :: BankAccount -> IO ()
closeAccount account = do
  _ <- takeMVar (open account)
  putMVar (open account) False

getBalance :: BankAccount -> IO (Maybe Integer)
getBalance acc = ifOpen acc $ \account -> do
  total <- peek (balance account)
  return total

incrementBalance :: BankAccount -> Integer -> IO (Maybe Integer)
incrementBalance acc amount = ifOpen acc $ \account -> do
  total <- takeMVar (balance account)
  let newTotal = total + amount
  putMVar (balance account) newTotal
  return newTotal

openAccount :: IO BankAccount
openAccount = do
  open <- newMVar True
  balance <- newMVar 0
  return $ BankAccount open balance
