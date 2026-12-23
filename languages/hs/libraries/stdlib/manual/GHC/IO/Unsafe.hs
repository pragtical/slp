-- | Import `GHC.IO.Unsafe` to use the exported functions from `base`.
module GHC.IO.Unsafe where

  -- | Ensures that the suspensions under evaluation by the current thread are unique; that is, the current thread is not evaluating anything that is also under evaluation by another thread that has also executed noDuplicate.
  noDuplicate :: IO ()

  -- | unsafeDupableInterleaveIO allows an IO computation to be deferred lazily. When passed a value of type IO a, the IO will only be performed when the value of the a is demanded.
  unsafeDupableInterleaveIO :: IO a -> IO a

  -- | This version of unsafePerformIO is more efficient because it omits the check that the IO is only being performed by a single thread. 
  unsafeDupablePerformIO :: IO a -> a

  -- | unsafeInterleaveIO allows an IO computation to be deferred lazily. When passed a value of type IO a, the IO will only be performed when the value of the a is demanded. This is used to implement lazy file reading, see hGetContents.
  unsafeInterleaveIO :: IO a -> IO a

  -- | This is the "back door" into the IO monad, allowing IO computation to be performed at any time. For this to be safe, the IO computation should be free of side effects and independent of its environment.
  unsafePerformIO :: IO a -> a
