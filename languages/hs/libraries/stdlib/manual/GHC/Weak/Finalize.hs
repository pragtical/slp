-- | Import `GHC.Weak.Finalize` to use the exported functions from `base`.
module GHC.Weak.Finalize where

  -- | Get the global action called to report exceptions thrown by weak pointer finalizers to the user.
  getFinalizerExceptionHandler :: IO (SomeException -> IO ())

  -- | An exception handler for Handle finalization that prints the error to the given Handle, but doesn't rethrow it.
  printToHandleFinalizerExceptionHandler :: Handle -> SomeException -> IO ()

  -- | Deprecated: This function is internal to GHC. It will not be exported in future.
  runFinalizerBatch :: Int -> Array# (State# RealWorld -> State# RealWorld) -> IO ()

  -- | Set the global action called to report exceptions thrown by weak pointer finalizers to the user.
  setFinalizerExceptionHandler :: (SomeException -> IO ()) -> IO ()
