-- | Import `GHC.Weak` to use the exported functions from `base`.
module GHC.Weak where

  -- | Dereferences a weak pointer. If the key is still alive, then Just v is returned (where v is the value in the weak pointer), otherwise Nothing is returned.
  deRefWeak :: Weak v -> IO (Maybe v)

  -- | Causes a the finalizer associated with a weak pointer to be run immediately.
  finalize :: Weak v -> IO ()

  -- | Get the global action called to report exceptions thrown by weak pointer finalizers to the user.
  getFinalizerExceptionHandler :: IO (SomeException -> IO ())

  -- | Establishes a weak pointer to k, with value v and a finalizer.
  mkWeak :: k -> v -> Maybe (IO ()) -> IO (Weak v)

  -- | An exception handler for Handle finalization that prints the error to the given Handle, but doesn't rethrow it.
  printToHandleFinalizerExceptionHandler :: Handle -> SomeException -> IO ()

  -- | Set the global action called to report exceptions thrown by weak pointer finalizers to the user.
  setFinalizerExceptionHandler :: (SomeException -> IO ()) -> IO ()
