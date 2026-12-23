-- | Import `GHC.IO.Handle.Lock` to use the exported functions from `base`.
module GHC.IO.Handle.Lock where

  -- | If a Handle references a file descriptor, attempt to lock contents of the underlying file in appropriate mode. If the file is already locked in incompatible mode, this function blocks until the lock is established. The lock is automatically released upon closing a Handle.
  hLock :: Handle -> LockMode -> IO ()

  -- | Non-blocking version of hLock.
  hTryLock :: Handle -> LockMode -> IO Bool

  -- | Release a lock taken with hLock or hTryLock.
  hUnlock :: Handle -> IO ()
