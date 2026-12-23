-- | Import `GHC.ST` to use the exported functions from `base`.
module GHC.ST where

  -- | Apply `GHC.ST.liftST` at type `ST s a -> State# s -> STret s a`.
  liftST :: ST s a -> State# s -> STret s a

  -- | Return the value computed by a state thread. The forall ensures that the internal state used by the ST computation is inaccessible to the rest of the program.
  runST :: (forall s. ST s a) -> a

  -- | unsafeDupableInterleaveST allows an ST computation to be deferred lazily. When passed a value of type ST a, the ST computation will only be performed when the value of the a is demanded.
  unsafeDupableInterleaveST :: ST s a -> ST s a

  -- | unsafeInterleaveST allows an ST computation to be deferred lazily. When passed a value of type ST a, the ST computation will only be performed when the value of the a is demanded.
  unsafeInterleaveST :: ST s a -> ST s a
