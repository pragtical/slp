-- | Import `Control.Monad.Fix` to use the exported functions from `base`.
module Control.Monad.Fix where

  -- | fix f is the least fixed point of the function f, i.e. the least defined x such that f x = x.
  fix :: (a -> a) -> a

  -- | The fixed point of a monadic computation. mfix f executes the action f only once, with the eventual output fed back as the input. Hence f should not be strict, for then mfix f would diverge.
  mfix :: (a -> m a) -> m a
