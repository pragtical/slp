-- | Import `Data.Unique` to use the exported functions from `base`.
module Data.Unique where

  -- | Hashes a Unique into an Int. Two Uniques may hash to the same value, although in practice this is unlikely. The Int returned makes a good hash key.
  hashUnique :: Unique -> Int

  -- | Creates a new object of type Unique. The value returned will not compare equal to any other value of type Unique returned by previous calls to newUnique. There is no limit on the number of times newUnique may be called.
  newUnique :: IO Unique
