-- | Import `Control.Monad.ST.Unsafe` to use the exported functions from `base`.
module Control.Monad.ST.Unsafe where

  -- | unsafeDupableInterleaveST allows an ST computation to be deferred lazily. When passed a value of type ST a, the ST computation will only be performed when the value of the a is demanded.
  unsafeDupableInterleaveST :: ST s a -> ST s a

  -- | unsafeInterleaveST allows an ST computation to be deferred lazily. When passed a value of type ST a, the ST computation will only be performed when the value of the a is demanded.
  unsafeInterleaveST :: ST s a -> ST s a

  -- | Convert an IO action to an ST action. This relies on IO and ST having the same representation modulo the constraint on the state thread type parameter.
  unsafeIOToST :: IO a -> ST s a

  -- | Convert an ST action to an IO action. This relies on IO and ST having the same representation modulo the constraint on the state thread type parameter.
  unsafeSTToIO :: ST s a -> IO a
