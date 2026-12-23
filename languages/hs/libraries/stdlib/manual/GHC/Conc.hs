-- | Import `GHC.Conc` to use the exported functions from `base`.
module GHC.Conc where

  -- | Perform a series of STM actions atomically.
  atomically :: STM a -> IO a

  -- | Exception handling within STM actions.
  catchSTM :: Exception e => STM a -> (e -> STM a) -> STM a

  -- | Apply `GHC.Conc.childHandler` at type `SomeException -> IO ()`.
  childHandler :: SomeException -> IO ()

  -- | Close a file descriptor in a concurrency-safe way as far as the runtime system is concerned (GHC only). If you are using threadWaitRead or threadWaitWrite to perform blocking I/O, you must use this function to close file descriptors, or blocked threads may not be woken.
  closeFdWith :: (Fd -> IO ()) -> Fd -> IO ()

  -- | Disable allocation limit processing for the current thread.
  disableAllocationLimit :: IO ()

  -- | Enables the allocation counter to be treated as a limit for the current thread. 
  enableAllocationLimit :: IO ()

  -- | Apply `GHC.Conc.ensureIOManagerIsRunning` at type `IO ()`.
  ensureIOManagerIsRunning :: IO ()

  -- | Creates a new thread to run the IO computation passed as the first argument, and returns the ThreadId of the newly created thread.
  forkIO :: IO () -> IO ThreadId

  -- | Like forkIO, but the child thread is passed a function that can be used to unmask asynchronous exceptions. This function is typically used in the following way
  forkIOWithUnmask :: ((forall a. IO a -> IO a) -> IO ()) -> IO ThreadId

  -- | Like forkIO, but lets you specify on which capability the thread should run. Unlike a forkIO thread, a thread created by forkOn will stay on the same capability for its entire lifetime (forkIO threads can migrate between capabilities according to the scheduling policy). forkOn is useful for overriding the scheduling policy when you know in advance how best to distribute the threads.
  forkOn :: Int -> IO () -> IO ThreadId

  -- | Like forkIOWithUnmask, but the child thread is pinned to the given CPU, as with forkOn.
  forkOnWithUnmask :: Int -> ((forall a. IO a -> IO a) -> IO ()) -> IO ThreadId

  -- | Return the current value of the allocation counter for the current thread.
  getAllocationCounter :: IO Int64

  -- | Returns the number of Haskell threads that can run truly simultaneously (on separate physical processors) at any given time. To change this value, use setNumCapabilities.
  getNumCapabilities :: IO Int

  -- | Returns the number of CPUs that the machine has
  getNumProcessors :: IO Int

  -- | Apply `GHC.Conc.getUncaughtExceptionHandler` at type `IO (SomeException -> IO ())`.
  getUncaughtExceptionHandler :: IO (SomeException -> IO ())

  -- | Apply `GHC.Conc.ioManagerCapabilitiesChanged` at type `IO ()`.
  ioManagerCapabilitiesChanged :: IO ()

  -- | killThread raises the ThreadKilled exception in the given thread (GHC only).
  killThread :: ThreadId -> IO ()

  -- | labelThread stores a string as identifier for this thread. This identifier will be used in the debugging output to make distinction of different threads easier (otherwise you only have the thread state object's address in the heap). It also emits an event to the RTS eventlog.
  labelThread :: ThreadId -> String -> IO ()

  -- | List the Haskell threads of the current process.
  listThreads :: IO [ThreadId]

  -- | Make a weak pointer to a ThreadId. It can be important to do this if you want to hold a reference to a ThreadId while still allowing the thread to receive the BlockedIndefinitely family of exceptions (e.g. BlockedIndefinitelyOnMVar). Holding a normal ThreadId reference will prevent the delivery of BlockedIndefinitely exceptions because the reference could be used as the target of throwTo at any time, which would unblock the thread.
  mkWeakThreadId :: ThreadId -> IO (Weak ThreadId)

  -- | Returns the ThreadId of the calling thread (GHC only).
  myThreadId :: IO ThreadId

  -- | Make a StablePtr that can be passed to the C function hs_try_putmvar(). The RTS wants a StablePtr to the underlying MVar#, but a StablePtr# can only refer to lifted types, so we have to cheat by coercing.
  newStablePtrPrimMVar :: MVar a -> IO (StablePtr PrimMVar)

  -- | Create a new TVar holding a value supplied
  newTVar :: a -> STM (TVar a)

  -- | IO version of newTVar. This is useful for creating top-level TVars using unsafePerformIO, because using atomically inside unsafePerformIO isn't possible.
  newTVarIO :: a -> IO (TVar a)

  -- | the value passed to the +RTS -N flag. This is the number of Haskell threads that can run truly simultaneously at any given time, and is typically set to the number of physical processor cores on the machine.
  numCapabilities :: Int

  -- | Returns the number of sparks currently in the local spark pool
  numSparks :: IO Int

  -- | Compose two alternative STM actions (GHC only).
  orElse :: STM a -> STM a -> STM a

  -- | Apply `GHC.Conc.par` at type `a -> b -> b`.
  par :: a -> b -> b

  -- | Apply `GHC.Conc.pseq` at type `a -> b -> b`.
  pseq :: a -> b -> b

  -- | Return the current value stored in a TVar.
  readTVar :: TVar a -> STM a

  -- | Return the current value stored in a TVar. This is equivalent to
  readTVarIO :: TVar a -> IO a

  -- | Switch the value of returned TVar from initial value False to True after a given number of microseconds. The caveats associated with threadDelay also apply.
  registerDelay :: Int -> IO (TVar Bool)

  -- | Apply `GHC.Conc.reportError` at type `SomeException -> IO ()`.
  reportError :: SomeException -> IO ()

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-Conc.html
  reportHeapOverflow :: IO ()

  -- | Apply `GHC.Conc.reportStackOverflow` at type `IO ()`.
  reportStackOverflow :: IO ()

  -- | Retry execution of the current memory transaction because it has seen values in TVars which mean that it should not continue (e.g. the TVars represent a shared buffer that is now empty). The implementation may block the thread until one of the TVars that it has read from has been updated. (GHC only)
  retry :: STM a

  -- | Apply `GHC.Conc.runHandlers` at type `ForeignPtr Word8 -> Signal -> IO ()`.
  runHandlers :: ForeignPtr Word8 -> Signal -> IO ()

  -- | Internal function used by the RTS to run sparks.
  runSparks :: IO ()

  -- | Every thread has an allocation counter that tracks how much memory has been allocated by the thread. The counter is initialized to zero, and setAllocationCounter sets the current value. The allocation counter counts *down*, so in the absence of a call to setAllocationCounter its value is the negation of the number of bytes of memory allocated by the thread.
  setAllocationCounter :: Int64 -> IO ()

  -- | Apply `GHC.Conc.setHandler` at type `Signal -> Maybe (HandlerFun, Dynamic) -> IO (Maybe (HandlerFun, Dynamic))`.
  setHandler :: Signal -> Maybe (HandlerFun, Dynamic) -> IO (Maybe (HandlerFun, Dynamic))

  -- | Set the number of Haskell threads that can run truly simultaneously (on separate physical processors) at any given time. The number passed to forkOn is interpreted modulo this value. The initial value is given by the +RTS -N runtime flag.
  setNumCapabilities :: Int -> IO ()

  -- | Apply `GHC.Conc.setUncaughtExceptionHandler` at type `(SomeException -> IO ()) -> IO ()`.
  setUncaughtExceptionHandler :: (SomeException -> IO ()) -> IO ()

  -- | Returns the number of the capability on which the thread is currently running, and a boolean indicating whether the thread is locked to that capability or not. A thread is locked to a capability if it was created with forkOn.
  threadCapability :: ThreadId -> IO (Int, Bool)

  -- | Suspends the current thread for a given number of microseconds (GHC only).
  threadDelay :: Int -> IO ()

  -- | Query the current execution status of a thread.
  threadStatus :: ThreadId -> IO ThreadStatus

  -- | Block the current thread until data is available to read on the given file descriptor (GHC only).
  threadWaitRead :: Fd -> IO ()

  -- | Returns an STM action that can be used to wait for data to read from a file descriptor. The second returned value is an IO action that can be used to deregister interest in the file descriptor.
  threadWaitReadSTM :: Fd -> IO (STM (), IO ())

  -- | Block the current thread until data can be written to the given file descriptor (GHC only).
  threadWaitWrite :: Fd -> IO ()

  -- | Returns an STM action that can be used to wait until data can be written to a file descriptor. The second returned value is an IO action that can be used to deregister interest in the file descriptor.
  threadWaitWriteSTM :: Fd -> IO (STM (), IO ())

  -- | A variant of throw that can only be used within the STM monad.
  throwSTM :: Exception e => e -> STM a

  -- | throwTo raises an arbitrary exception in the target thread (GHC only).
  throwTo :: Exception e => ThreadId -> e -> IO ()

  -- | Unsafely performs IO in the STM monad. Beware: this is a highly dangerous thing to do.
  unsafeIOToSTM :: IO a -> STM a

  -- | Provide an IO action with the current value of an MVar. The MVar will be empty for the duration that the action is running.
  withMVar :: MVar a -> (a -> IO b) -> IO b

  -- | Write the supplied value into a TVar.
  writeTVar :: TVar a -> a -> STM ()

  -- | The yield action allows (forces, in a co-operative multitasking implementation) a context-switch to any other currently runnable threads (if any), and is occasionally useful when implementing concurrency abstractions.
  yield :: IO ()
