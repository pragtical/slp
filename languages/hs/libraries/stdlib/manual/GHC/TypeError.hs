-- | Import `GHC.TypeError` to use the exported functions from `base`.
module GHC.TypeError where

  -- | Prove anything within a context with an Unsatisfiable constraint.
  unsatisfiable :: forall (msg :: ErrorMessage) a. Unsatisfiable msg => a
