-- | Import `GHC.Enum` to use the exported functions from `base`.
module GHC.Enum where

  -- | Apply `GHC.Enum.boundedEnumFrom` at type `(Enum a, Bounded a) => a -> [a]`.
  boundedEnumFrom :: (Enum a, Bounded a) => a -> [a]

  -- | Apply `GHC.Enum.boundedEnumFromThen` at type `(Enum a, Bounded a) => a -> a -> [a]`.
  boundedEnumFromThen :: (Enum a, Bounded a) => a -> a -> [a]

  -- | Used in Haskell's translation of [n..] with [n..] = enumFrom n, a possible implementation being enumFrom n = n : enumFrom (succ n).
  enumFrom :: a -> [a]

  -- | Used in Haskell's translation of [n,n'..] with [n,n'..] = enumFromThen n n', a possible implementation being enumFromThen n n' = n : n' : worker (f x) (f x n'), worker s v = v : worker s (s v), x = fromEnum n' - fromEnum n and
  enumFromThen :: a -> a -> [a]

  -- | Used in Haskell's translation of [n,n'..m] with [n,n'..m] = enumFromThenTo n n' m, a possible implementation being enumFromThenTo n n' m = worker (f x) (c x) n m, x = fromEnum n' - fromEnum n, c x = bool (>=) ((x 0)
  enumFromThenTo :: a -> a -> a -> [a]

  -- | Used in Haskell's translation of [n..m] with [n..m] = enumFromTo n m, a possible implementation being
  enumFromTo :: a -> a -> [a]

  -- | Convert to an Int. It is implementation-dependent what fromEnum returns when applied to a value that is too large to fit in an Int.
  fromEnum :: a -> Int

  -- | Apply `GHC.Enum.fromEnumError` at type `Show a => String -> a -> b`.
  fromEnumError :: Show a => String -> a -> b

  -- | Since: base-4.11.0.0
  maxBound :: a

  -- | Apply `GHC.Enum.minBound` at type `a`.
  minBound :: a

  -- | Predecessor of a value. For numeric types, pred subtracts 1.
  pred :: a -> a

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-Enum.html
  predError :: String -> a

  -- | Successor of a value. For numeric types, succ adds 1.
  succ :: a -> a

  -- | Apply `GHC.Enum.succError` at type `String -> a`.
  succError :: String -> a

  -- | Convert from an Int.
  toEnum :: Int -> a

  -- | Apply `GHC.Enum.toEnumError` at type `Show a => String -> Int -> (a, a) -> b`.
  toEnumError :: Show a => String -> Int -> (a, a) -> b
