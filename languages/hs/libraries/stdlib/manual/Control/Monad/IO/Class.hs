-- | Import `Control.Monad.IO.Class` to use the exported functions from `base`.
module Control.Monad.IO.Class where

  -- | Lift a computation from the IO monad. This allows us to run IO computations in any monadic stack, so long as it supports these kinds of operations (i.e. IO is the base monad for the stack).
  liftIO :: IO a -> m a
