-- | Import `Control.Monad.ST.Lazy.Safe` to use the exported functions from `base`.
module Control.Monad.ST.Lazy.Safe where

  -- | Allow the result of an ST computation to be used (lazily) inside the computation. Note that if f is strict, fixST f = _|_.
  fixST :: (a -> ST s a) -> ST s a

  -- | Convert a lazy ST computation into a strict one.
  lazyToStrictST :: ST s a -> ST s a

  -- | Return the value computed by an ST computation. The forall ensures that the internal state used by the ST computation is inaccessible to the rest of the program.
  runST :: (forall s. ST s a) -> a

  -- | Convert a strict ST computation into a lazy one. The strict state thread passed to strictToLazyST is not performed until the result of the lazy state thread it returns is demanded.
  strictToLazyST :: ST s a -> ST s a

  -- | A monad transformer embedding lazy ST in the IO monad. The RealWorld parameter indicates that the internal state used by the ST computation is a special one supplied by the IO monad, and thus distinct from those used by invocations of runST.
  stToIO :: ST RealWorld a -> IO a
