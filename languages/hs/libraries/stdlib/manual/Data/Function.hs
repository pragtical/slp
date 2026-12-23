-- | Import `Data.Function` to use the exported functions from `base`.
module Data.Function where

  -- | applyWhen applies a function to a value if a condition is true, otherwise, it returns the value unchanged.
  applyWhen :: Bool -> (a -> a) -> a -> a

  -- | const x y always evaluates to x, ignoring its second argument.
  const :: a -> b -> a

  -- | fix f is the least fixed point of the function f, i.e. the least defined x such that f x = x.
  fix :: (a -> a) -> a

  -- | flip f takes its (first) two arguments in the reverse order of f.
  flip :: (a -> b -> c) -> b -> a -> c

  -- | Identity function.
  id :: a -> a

  -- | on b u x y runs the binary function b on the results of applying unary function u to two arguments x and y. From the opposite perspective, it transforms two inputs and combines the outputs.
  on :: (b -> b -> c) -> (a -> b) -> a -> a -> c
