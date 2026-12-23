-- | Import `Control.Arrow` to use the exported functions from `base`.
module Control.Arrow where

  -- | Since: base-2.1
  app :: a (a b c, b) c

  -- | Lift a function to an arrow.
  arr :: (b -> c) -> a b c

  -- | Send the first component of the input through the argument arrow, and copy the rest unchanged to the output.
  first :: a b c -> a (b, d) (c, d)

  -- | Feed marked inputs through the argument arrow, passing the rest through unchanged to the output.
  left :: a b c -> a (Either b d) (Either c d)

  -- | Any instance of ArrowApply can be made into an instance of ArrowChoice by defining left = leftApp.
  leftApp :: ArrowApply a => a b c -> a (Either b d) (Either c d)

  -- | Beware that for many monads (those for which the >>= operation is strict) this instance will not satisfy the right-tightening law required by the ArrowLoop class.
  loop :: a (b, d) (c, d) -> a b c

  -- | The identity arrow, which plays the role of return in arrow notation.
  returnA :: Arrow a => a b b

  -- | A mirror image of left.
  right :: a b c -> a (Either d b) (Either d c)

  -- | Apply `Control.Arrow.runKleisli` at type `Kleisli -> a -> m b`.
  runKleisli :: Kleisli -> a -> m b

  -- | Send the second component of the input through the argument arrow, and copy the rest unchanged to the output.
  second :: a b c -> a (d, b) (d, c)

  -- | Since: base-2.1
  zeroArrow :: a b c
