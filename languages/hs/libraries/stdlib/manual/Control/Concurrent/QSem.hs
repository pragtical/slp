-- | Import `Control.Concurrent.QSem` to use the exported functions from `base`.
module Control.Concurrent.QSem where

  -- | Build a new QSem with a supplied initial quantity. The initial quantity must be at least 0.
  newQSem :: Int -> IO QSem

  -- | Signal that a unit of the QSem is available.
  signalQSem :: QSem -> IO ()

  -- | Wait for a unit to become available.
  waitQSem :: QSem -> IO ()
