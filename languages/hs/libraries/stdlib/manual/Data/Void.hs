-- | Import `Data.Void` to use the exported functions from `base`.
module Data.Void where

  -- | Since Void values logically don't exist, this witnesses the logical reasoning tool of "ex falso quodlibet".
  absurd :: Void -> a

  -- | If Void is uninhabited then any Functor that holds only values of type Void is holding no values. It is implemented in terms of fmap absurd.
  vacuous :: Functor f => f Void -> f a
