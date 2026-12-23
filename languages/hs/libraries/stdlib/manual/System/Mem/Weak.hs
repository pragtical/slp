-- | Import `System.Mem.Weak` to use the exported functions from `base`.
module System.Mem.Weak where

  -- | A specialised version of mkWeakPtr, where the Weak object returned is simply thrown away (however the finalizer will be remembered by the garbage collector, and will still be run when the key becomes unreachable).
  addFinalizer :: key -> IO () -> IO ()

  -- | Dereferences a weak pointer. If the key is still alive, then Just v is returned (where v is the value in the weak pointer), otherwise Nothing is returned.
  deRefWeak :: Weak v -> IO (Maybe v)

  -- | Causes a the finalizer associated with a weak pointer to be run immediately.
  finalize :: Weak v -> IO ()

  -- | Get the global action called to report exceptions thrown by weak pointer finalizers to the user.
  getFinalizerExceptionHandler :: IO (SomeException -> IO ())

  -- | Establishes a weak pointer to k, with value v and a finalizer.
  mkWeak :: k -> v -> Maybe (IO ()) -> IO (Weak v)

  -- | A specialised version of mkWeak where the value is actually a pair of the key and value passed to mkWeakPair:
  mkWeakPair :: k -> v -> Maybe (IO ()) -> IO (Weak (k, v))

  -- | A specialised version of mkWeak, where the key and the value are the same object:
  mkWeakPtr :: k -> Maybe (IO ()) -> IO (Weak k)

  -- | An exception handler for Handle finalization that prints the error to the given Handle, but doesn't rethrow it.
  printToHandleFinalizerExceptionHandler :: Handle -> SomeException -> IO ()

  -- | Set the global action called to report exceptions thrown by weak pointer finalizers to the user.
  setFinalizerExceptionHandler :: (SomeException -> IO ()) -> IO ()
