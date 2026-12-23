-- | Import `System.Timeout` to use the exported functions from `base`.
module System.Timeout where

  -- | Wrap an IO computation to time out and return Nothing in case no result is available within n microseconds (1/10^6 seconds). In case a result is available before the timeout expires, Just a is returned. A negative timeout interval means "wait indefinitely". When specifying long timeouts, be careful not to exceed maxBound :: Int, which on 32-bit machines is only 2147483647 μs, less than 36 minutes. Consider using Control.Concurrent.Timeout.timeout from unbounded-delays package.
  timeout :: Int -> IO a -> IO (Maybe a)
