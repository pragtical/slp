-- | Import `Control.Concurrent.QSemN` to use the exported functions from `base`.
module Control.Concurrent.QSemN where

  -- | Build a new QSemN with a supplied initial quantity. The initial quantity must be at least 0.
  newQSemN :: Int -> IO QSemN

  -- | Signal that a given quantity is now available from the QSemN.
  signalQSemN :: QSemN -> Int -> IO ()

  -- | Wait for the specified quantity to become available.
  waitQSemN :: QSemN -> Int -> IO ()
