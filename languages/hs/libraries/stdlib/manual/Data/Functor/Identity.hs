-- | Import `Data.Functor.Identity` to use the exported functions from `base`.
module Data.Functor.Identity where

  -- | Apply `Data.Functor.Identity.runIdentity` at type `Identity -> a`.
  runIdentity :: Identity -> a
