-- | Import `Control.Concurrent.MVar` to use the exported functions from `base`.
module Control.Concurrent.MVar where

  -- | Deprecated: use mkWeakMVar instead
  addMVarFinalizer :: MVar a -> IO () -> IO ()

  -- | Check whether a given MVar is empty.
  isEmptyMVar :: MVar a -> IO Bool

  -- | Make a Weak pointer to an MVar, using the second argument as a finalizer to run when the MVar is garbage-collected
  mkWeakMVar :: MVar a -> IO () -> IO (Weak (MVar a))

  -- | A slight variation on modifyMVar_ that allows a value to be returned (b) in addition to the modified value of the MVar.
  modifyMVar :: MVar a -> (a -> IO (a, b)) -> IO b

  -- | An exception-safe wrapper for modifying the contents of an MVar. Like withMVar, modifyMVar will replace the original contents of the MVar if an exception is raised during the operation. This function is only atomic if there are no other producers for this MVar. In other words, it cannot guarantee that, by the time modifyMVar_ gets the chance to write to the MVar, the value of the MVar has not been altered by a write operation from another thread.
  modifyMVar_ :: MVar a -> (a -> IO a) -> IO ()

  -- | Like modifyMVar, but the IO action in the second argument is executed with asynchronous exceptions masked.
  modifyMVarMasked :: MVar a -> (a -> IO (a, b)) -> IO b

  -- | Like modifyMVar_, but the IO action in the second argument is executed with asynchronous exceptions masked.
  modifyMVarMasked_ :: MVar a -> (a -> IO a) -> IO ()

  -- | Create an MVar which is initially empty.
  newEmptyMVar :: IO (MVar a)

  -- | Create an MVar which contains the supplied value.
  newMVar :: a -> IO (MVar a)

  -- | Put a value into an MVar. If the MVar is currently full, putMVar will wait until it becomes empty.
  putMVar :: MVar a -> a -> IO ()

  -- | Atomically read the contents of an MVar. If the MVar is currently empty, readMVar will wait until it is full. readMVar is guaranteed to receive the next putMVar.
  readMVar :: MVar a -> IO a

  -- | Take a value from an MVar, put a new value into the MVar and return the value taken. This function is atomic only if there are no other producers for this MVar. In other words, it cannot guarantee that, by the time swapMVar gets the chance to write to the MVar, the value of the MVar has not been altered by a write operation from another thread.
  swapMVar :: MVar a -> a -> IO a

  -- | Return the contents of the MVar. If the MVar is currently empty, takeMVar will wait until it is full. After a takeMVar, the MVar is left empty.
  takeMVar :: MVar a -> IO a

  -- | A non-blocking version of putMVar. The tryPutMVar function attempts to put the value a into the MVar, returning True if it was successful, or False otherwise.
  tryPutMVar :: MVar a -> a -> IO Bool

  -- | A non-blocking version of readMVar. The tryReadMVar function returns immediately, with Nothing if the MVar was empty, or Just a if the MVar was full with contents a.
  tryReadMVar :: MVar a -> IO (Maybe a)

  -- | A non-blocking version of takeMVar. The tryTakeMVar function returns immediately, with Nothing if the MVar was empty, or Just a if the MVar was full with contents a. After tryTakeMVar, the MVar is left empty.
  tryTakeMVar :: MVar a -> IO (Maybe a)

  -- | withMVar is an exception-safe wrapper for operating on the contents of an MVar. This operation is exception-safe: it will replace the original contents of the MVar if an exception is raised (see Control.Exception). However, it is only atomic if there are no other producers for this MVar. In other words, it cannot guarantee that, by the time withMVar gets the chance to write to the MVar, the value of the MVar has not been altered by a write operation from another thread.
  withMVar :: MVar a -> (a -> IO b) -> IO b

  -- | Like withMVar, but the IO action in the second argument is executed with asynchronous exceptions masked.
  withMVarMasked :: MVar a -> (a -> IO b) -> IO b
