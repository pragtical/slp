-- | Import `Data.Functor.Compose` to use the exported functions from `base`.
module Data.Functor.Compose where

  -- | Apply `Data.Functor.Compose.getCompose` at type `Compose -> f (g a)`.
  getCompose :: Compose -> f (g a)
