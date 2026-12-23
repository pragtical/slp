-- | Import `Foreign.Marshal.Error` to use the exported functions from `base`.
module Foreign.Marshal.Error where

  -- | Execute an IO action, throwing a userError if the predicate yields True when applied to the result returned by the IO action. If no exception is raised, return the result of the computation.
  throwIf :: (a -> Bool) -> (a -> String) -> IO a -> IO a

  -- | Like throwIf, but discarding the result
  throwIf_ :: (a -> Bool) -> (a -> String) -> IO a -> IO ()

  -- | Guards against negative result values
  throwIfNeg :: (Ord a, Num a) => (a -> String) -> IO a -> IO a

  -- | Like throwIfNeg, but discarding the result
  throwIfNeg_ :: (Ord a, Num a) => (a -> String) -> IO a -> IO ()

  -- | Guards against null pointers
  throwIfNull :: String -> IO (Ptr a) -> IO (Ptr a)

  -- | Deprecated: use void instead
  void :: IO a -> IO ()
