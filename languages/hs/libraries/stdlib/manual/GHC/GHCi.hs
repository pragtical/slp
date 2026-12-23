-- | Import `GHC.GHCi` to use the exported functions from `base`.
module GHC.GHCi where

  -- | Since: base-4.4.0.0
  ghciStepIO :: m a -> IO a
