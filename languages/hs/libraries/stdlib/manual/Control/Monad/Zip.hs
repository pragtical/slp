-- | Import `Control.Monad.Zip` to use the exported functions from `base`.
module Control.Monad.Zip where

  -- | Since: base-4.15.0.0
  munzip :: m (a, b) -> (m a, m b)

  -- | Apply `Control.Monad.Zip.mzip` at type `m a -> m b -> m (a, b)`.
  mzip :: m a -> m b -> m (a, b)

  -- | Apply `Control.Monad.Zip.mzipWith` at type `(a -> b -> c) -> m a -> m b -> m c`.
  mzipWith :: (a -> b -> c) -> m a -> m b -> m c
