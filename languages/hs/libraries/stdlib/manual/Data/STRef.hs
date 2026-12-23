-- | Import `Data.STRef` to use the exported functions from `base`.
module Data.STRef where

  -- | Mutate the contents of an STRef.
  modifySTRef :: STRef s a -> (a -> a) -> ST s ()

  -- | Strict version of modifySTRef
  modifySTRef' :: STRef s a -> (a -> a) -> ST s ()

  -- | Build a new STRef in the current state thread
  newSTRef :: a -> ST s (STRef s a)

  -- | Read the value of an STRef
  readSTRef :: STRef s a -> ST s a

  -- | Write a new value into an STRef
  writeSTRef :: STRef s a -> a -> ST s ()
