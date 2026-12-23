-- | Import `Control.Monad.Fail` to use the exported functions from `base`.
module Control.Monad.Fail where

  -- | Defined in GHC.Internal.TH.Syntax
  fail :: HasCallStack => String -> m a
