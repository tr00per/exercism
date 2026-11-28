module SecretHandshake (handshake) where

import           Control.Monad.State (State, execState, modify)
import           Data.Bits           ((.&.))

handshake :: Int -> [String]
handshake n = execState (secret n) []

secret :: Int -> State [String] ()
secret n | n == 0        = modify reverse
         | n .&. 1 /= 0  = modify ("wink":) >> secret (n - 1)
         | n .&. 2 /= 0  = modify ("double blink":) >> secret (n - 2)
         | n .&. 4 /= 0  = modify ("close your eyes":) >> secret (n - 4)
         | n .&. 8 /= 0  = modify ("jump":) >> secret (n - 8)
         | n .&. 16 /= 0 = modify reverse >> secret (n - 16)
         | otherwise     = secret (n .&. 31)