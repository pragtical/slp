-- | Import `Data.Bool` to use the exported functions from `base`.
module Data.Bool where

  -- | Case analysis for the Bool type. bool f t p evaluates to f when p is False, and evaluates to t when p is True.
  bool :: a -> a -> Bool -> a

  -- | Boolean "not"
  not :: Bool -> Bool

  -- | otherwise is defined as the value True. It helps to make guards more readable. eg.
  otherwise :: Bool
