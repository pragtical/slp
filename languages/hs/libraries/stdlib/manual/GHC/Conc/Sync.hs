-- | Import `GHC.Conc.Sync` to use the exported functions from `base`.
module GHC.Conc.Sync where

  -- | Map a thread to an integer identifier which is unique within the current process.
  fromThreadId :: ThreadId -> Word64

  -- | Apply `GHC.Conc.Sync.showThreadId` at type `ThreadId -> String`.
  showThreadId :: ThreadId -> String

  -- | Returns the ThreadId of the calling thread (GHC only).
  myThreadId :: IO ThreadId

  -- | killThread raises the ThreadKilled exception in the given thread (GHC only).
  killThread :: ThreadId -> IO ()

  -- | throwTo raises an arbitrary exception in the target thread (GHC only).
  throwTo :: Exception e => ThreadId -> e -> IO ()

  -- | The yield action allows (forces, in a co-operative multitasking implementation) a context-switch to any other currently runnable threads (if any), and is occasionally useful when implementing concurrency abstractions.
  yield :: IO ()

  -- | labelThread stores a string as identifier for this thread. This identifier will be used in the debugging output to make distinction of different threads easier (otherwise you only have the thread state object's address in the heap). It also emits an event to the RTS eventlog.
  labelThread :: ThreadId -> String -> IO ()

  -- | Make a weak pointer to a ThreadId. It can be important to do this if you want to hold a reference to a ThreadId while still allowing the thread to receive the BlockedIndefinitely family of exceptions (e.g. BlockedIndefinitelyOnMVar). Holding a normal ThreadId reference will prevent the delivery of BlockedIndefinitely exceptions because the reference could be used as the target of throwTo at any time, which would unblock the thread.
  mkWeakThreadId :: ThreadId -> IO (Weak ThreadId)

  -- | List the Haskell threads of the current process.
  listThreads :: IO [ThreadId]

  -- | Query the label of thread, returning Nothing if the thread's label has not been set.
  threadLabel :: ThreadId -> IO (Maybe String)

  -- | Query the current execution status of a thread.
  threadStatus :: ThreadId -> IO ThreadStatus

  -- | Returns the number of the capability on which the thread is currently running, and a boolean indicating whether the thread is locked to that capability or not. A thread is locked to a capability if it was created with forkOn.
  threadCapability :: ThreadId -> IO (Int, Bool)

  -- | Creates a new thread to run the IO computation passed as the first argument, and returns the ThreadId of the newly created thread.
  forkIO :: IO () -> IO ThreadId

  -- | Like forkIO, but the child thread is passed a function that can be used to unmask asynchronous exceptions. This function is typically used in the following way
  forkIOWithUnmask :: ((forall a. IO a -> IO a) -> IO ()) -> IO ThreadId

  -- | Like forkIO, but lets you specify on which capability the thread should run. Unlike a forkIO thread, a thread created by forkOn will stay on the same capability for its entire lifetime (forkIO threads can migrate between capabilities according to the scheduling policy). forkOn is useful for overriding the scheduling policy when you know in advance how best to distribute the threads.
  forkOn :: Int -> IO () -> IO ThreadId

  -- | Like forkIOWithUnmask, but the child thread is pinned to the given CPU, as with forkOn.
  forkOnWithUnmask :: Int -> ((forall a. IO a -> IO a) -> IO ()) -> IO ThreadId

  -- | the value passed to the +RTS -N flag. This is the number of Haskell threads that can run truly simultaneously at any given time, and is typically set to the number of physical processor cores on the machine.
  numCapabilities :: Int

  -- | Returns the number of Haskell threads that can run truly simultaneously (on separate physical processors) at any given time. To change this value, use setNumCapabilities.
  getNumCapabilities :: IO Int

  -- | Set the number of Haskell threads that can run truly simultaneously (on separate physical processors) at any given time. The number passed to forkOn is interpreted modulo this value. The initial value is given by the +RTS -N runtime flag.
  setNumCapabilities :: Int -> IO ()

  -- | Returns the number of CPUs that the machine has
  getNumProcessors :: IO Int

  -- | Returns the number of sparks currently in the local spark pool
  numSparks :: IO Int

  -- | Apply `GHC.Conc.Sync.childHandler` at type `SomeException -> IO ()`.
  childHandler :: SomeException -> IO ()

  -- | Apply `GHC.Conc.Sync.par` at type `a -> b -> b`.
  par :: a -> b -> b

  -- | Apply `GHC.Conc.Sync.pseq` at type `a -> b -> b`.
  pseq :: a -> b -> b

  -- | Internal function used by the RTS to run sparks.
  runSparks :: IO ()

  -- | Make a StablePtr that can be passed to the C function hs_try_putmvar(). The RTS wants a StablePtr to the underlying MVar#, but a StablePtr# can only refer to lifted types, so we have to cheat by coercing.
  newStablePtrPrimMVar :: MVar a -> IO (StablePtr PrimMVar)

  -- | Every thread has an allocation counter that tracks how much memory has been allocated by the thread. The counter is initialized to zero, and setAllocationCounter sets the current value. The allocation counter counts *down*, so in the absence of a call to setAllocationCounter its value is the negation of the number of bytes of memory allocated by the thread.
  setAllocationCounter :: Int64 -> IO ()

  -- | Return the current value of the allocation counter for the current thread.
  getAllocationCounter :: IO Int64

  -- | Enables the allocation counter to be treated as a limit for the current thread. 
  enableAllocationLimit :: IO ()

  -- | Disable allocation limit processing for the current thread.
  disableAllocationLimit :: IO ()

  -- | Perform a series of STM actions atomically.
  atomically :: STM a -> IO a

  -- | Retry execution of the current memory transaction because it has seen values in TVars which mean that it should not continue (e.g. the TVars represent a shared buffer that is now empty). The implementation may block the thread until one of the TVars that it has read from has been updated. (GHC only)
  retry :: STM a

  -- | Compose two alternative STM actions (GHC only).
  orElse :: STM a -> STM a -> STM a

  -- | A variant of throw that can only be used within the STM monad.
  throwSTM :: Exception e => e -> STM a

  -- | Exception handling within STM actions.
  catchSTM :: Exception e => STM a -> (e -> STM a) -> STM a

  -- | Create a new TVar holding a value supplied
  newTVar :: a -> STM (TVar a)

  -- | IO version of newTVar. This is useful for creating top-level TVars using unsafePerformIO, because using atomically inside unsafePerformIO isn't possible.
  newTVarIO :: a -> IO (TVar a)

  -- | Return the current value stored in a TVar.
  readTVar :: TVar a -> STM a

  -- | Return the current value stored in a TVar. This is equivalent to
  readTVarIO :: TVar a -> IO a

  -- | Write the supplied value into a TVar.
  writeTVar :: TVar a -> a -> STM ()

  -- | Unsafely performs IO in the STM monad. Beware: this is a highly dangerous thing to do.
  unsafeIOToSTM :: IO a -> STM a

  -- | Provide an IO action with the current value of an MVar. The MVar will be empty for the duration that the action is running.
  withMVar :: MVar a -> (a -> IO b) -> IO b

  -- | Modify the value of an MVar.
  modifyMVar_ :: MVar a -> (a -> IO a) -> IO ()

  -- | Apply `GHC.Conc.Sync.setUncaughtExceptionHandler` at type `(SomeException -> IO ()) -> IO ()`.
  setUncaughtExceptionHandler :: (SomeException -> IO ()) -> IO ()

  -- | Apply `GHC.Conc.Sync.getUncaughtExceptionHandler` at type `IO (SomeException -> IO ())`.
  getUncaughtExceptionHandler :: IO (SomeException -> IO ())

  -- | Apply `GHC.Conc.Sync.reportError` at type `SomeException -> IO ()`.
  reportError :: SomeException -> IO ()

  -- | Apply `GHC.Conc.Sync.reportStackOverflow` at type `IO ()`.
  reportStackOverflow :: IO ()

  -- | Apply `GHC.Conc.Sync.reportHeapOverflow` at type `IO ()`.
  reportHeapOverflow :: IO ()

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-Conc-Sync.html
  sharedCAF :: a -> (Ptr a -> IO (Ptr a)) -> IO a
