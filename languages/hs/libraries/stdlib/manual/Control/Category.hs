-- | Import `Control.Category` to use the exported functions from `base`.
module Control.Category where

  -- | The identity morphism. Implementations should satisfy two laws:
  id :: forall (a :: k). cat a a
