-- | Import `GHC.Conc.IO` to use the exported functions from `base`.
module GHC.Conc.IO where

  -- | Close a file descriptor in a concurrency-safe way as far as the runtime system is concerned (GHC only). If you are using threadWaitRead or threadWaitWrite to perform blocking I/O, you must use this function to close file descriptors, or blocked threads may not be woken.
  closeFdWith :: (Fd -> IO ()) -> Fd -> IO ()

  -- | Apply `GHC.Conc.IO.ensureIOManagerIsRunning` at type `IO ()`.
  ensureIOManagerIsRunning :: IO ()

  -- | Interrupts the current wait of the I/O manager if it is currently blocked. This instructs it to re-read how much it should wait and to process any pending events.
  interruptIOManager :: IO ()

  -- | Apply `GHC.Conc.IO.ioManagerCapabilitiesChanged` at type `IO ()`.
  ioManagerCapabilitiesChanged :: IO ()

  -- | Switch the value of returned TVar from initial value False to True after a given number of microseconds. The caveats associated with threadDelay also apply.
  registerDelay :: Int -> IO (TVar Bool)

  -- | Suspends the current thread for a given number of microseconds (GHC only).
  threadDelay :: Int -> IO ()

  -- | Block the current thread until data is available to read on the given file descriptor (GHC only).
  threadWaitRead :: Fd -> IO ()

  -- | Returns an STM action that can be used to wait for data to read from a file descriptor. The second returned value is an IO action that can be used to deregister interest in the file descriptor.
  threadWaitReadSTM :: Fd -> IO (STM (), IO ())

  -- | Block the current thread until data can be written to the given file descriptor (GHC only).
  threadWaitWrite :: Fd -> IO ()

  -- | Returns an STM action that can be used to wait until data can be written to a file descriptor. The second returned value is an IO action that can be used to deregister interest in the file descriptor.
  threadWaitWriteSTM :: Fd -> IO (STM (), IO ())
