-- | Import `GHC.MVar` to use the exported functions from `base`.
module GHC.MVar where

  -- | Add a finalizer to an MVar (GHC only). See Foreign.ForeignPtr and System.Mem.Weak for more about finalizers.
  addMVarFinalizer :: MVar a -> IO () -> IO ()

  -- | Check whether a given MVar is empty.
  isEmptyMVar :: MVar a -> IO Bool

  -- | Create an MVar which is initially empty.
  newEmptyMVar :: IO (MVar a)

  -- | Create an MVar which contains the supplied value.
  newMVar :: a -> IO (MVar a)

  -- | Put a value into an MVar. If the MVar is currently full, putMVar will wait until it becomes empty.
  putMVar :: MVar a -> a -> IO ()

  -- | Atomically read the contents of an MVar. If the MVar is currently empty, readMVar will wait until it is full. readMVar is guaranteed to receive the next putMVar.
  readMVar :: MVar a -> IO a

  -- | Return the contents of the MVar. If the MVar is currently empty, takeMVar will wait until it is full. After a takeMVar, the MVar is left empty.
  takeMVar :: MVar a -> IO a

  -- | A non-blocking version of putMVar. The tryPutMVar function attempts to put the value a into the MVar, returning True if it was successful, or False otherwise.
  tryPutMVar :: MVar a -> a -> IO Bool

  -- | A non-blocking version of readMVar. The tryReadMVar function returns immediately, with Nothing if the MVar was empty, or Just a if the MVar was full with contents a.
  tryReadMVar :: MVar a -> IO (Maybe a)

  -- | A non-blocking version of takeMVar. The tryTakeMVar function returns immediately, with Nothing if the MVar was empty, or Just a if the MVar was full with contents a. After tryTakeMVar, the MVar is left empty.
  tryTakeMVar :: MVar a -> IO (Maybe a)
