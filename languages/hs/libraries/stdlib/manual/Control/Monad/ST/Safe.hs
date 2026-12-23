-- | Import `Control.Monad.ST.Safe` to use the exported functions from `base`.
module Control.Monad.ST.Safe where

  -- | Allow the result of an ST computation to be used (lazily) inside the computation.
  fixST :: (a -> ST s a) -> ST s a

  -- | Return the value computed by a state thread. The forall ensures that the internal state used by the ST computation is inaccessible to the rest of the program.
  runST :: (forall s. ST s a) -> a

  -- | Embed a strict state thread in an IO action. The RealWorld parameter indicates that the internal state used by the ST computation is a special one supplied by the IO monad, and thus distinct from those used by invocations of runST.
  stToIO :: ST RealWorld a -> IO a
