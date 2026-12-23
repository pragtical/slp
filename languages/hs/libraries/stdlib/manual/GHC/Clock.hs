-- | Import `GHC.Clock` to use the exported functions from `base`.
module GHC.Clock where

  -- | Return monotonic time in seconds, since some unspecified starting point
  getMonotonicTime :: IO Double

  -- | Return monotonic time in nanoseconds, since some unspecified starting point
  getMonotonicTimeNSec :: IO Word64
