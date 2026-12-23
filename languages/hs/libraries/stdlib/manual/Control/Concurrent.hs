-- | Import `Control.Concurrent` to use the exported functions from `base`.
module Control.Concurrent where

  -- | Fork a thread and call the supplied function when the thread is about to terminate, with an exception or a returned value. The function is called with asynchronous exceptions masked.
  forkFinally :: IO a -> (Either SomeException a -> IO ()) -> IO ThreadId

  -- | Creates a new thread to run the IO computation passed as the first argument, and returns the ThreadId of the newly created thread.
  forkIO :: IO () -> IO ThreadId

  -- | Like forkIO, but the child thread is passed a function that can be used to unmask asynchronous exceptions. This function is typically used in the following way
  forkIOWithUnmask :: ((forall a. IO a -> IO a) -> IO ()) -> IO ThreadId

  -- | Like forkIO, but lets you specify on which capability the thread should run. Unlike a forkIO thread, a thread created by forkOn will stay on the same capability for its entire lifetime (forkIO threads can migrate between capabilities according to the scheduling policy). forkOn is useful for overriding the scheduling policy when you know in advance how best to distribute the threads.
  forkOn :: Int -> IO () -> IO ThreadId

  -- | Like forkIOWithUnmask, but the child thread is pinned to the given CPU, as with forkOn.
  forkOnWithUnmask :: Int -> ((forall a. IO a -> IO a) -> IO ()) -> IO ThreadId

  -- | Like forkIO, this sparks off a new thread to run the IO computation passed as the first argument, and returns the ThreadId of the newly created thread.
  forkOS :: IO () -> IO ThreadId

  -- | Like forkIOWithUnmask, but the child thread is a bound thread, as with forkOS.
  forkOSWithUnmask :: ((forall a. IO a -> IO a) -> IO ()) -> IO ThreadId

  -- | Returns the number of Haskell threads that can run truly simultaneously (on separate physical processors) at any given time. To change this value, use setNumCapabilities.
  getNumCapabilities :: IO Int

  -- | Returns True if the calling thread is bound, that is, if it is safe to use foreign libraries that rely on thread-local state from the calling thread.
  isCurrentThreadBound :: IO Bool

  -- | killThread raises the ThreadKilled exception in the given thread (GHC only).
  killThread :: ThreadId -> IO ()

  -- | Make a weak pointer to a ThreadId. It can be important to do this if you want to hold a reference to a ThreadId while still allowing the thread to receive the BlockedIndefinitely family of exceptions (e.g. BlockedIndefinitelyOnMVar). Holding a normal ThreadId reference will prevent the delivery of BlockedIndefinitely exceptions because the reference could be used as the target of throwTo at any time, which would unblock the thread.
  mkWeakThreadId :: ThreadId -> IO (Weak ThreadId)

  -- | Returns the ThreadId of the calling thread (GHC only).
  myThreadId :: IO ThreadId

  -- | True if bound threads are supported. If rtsSupportsBoundThreads is False, isCurrentThreadBound will always return False and both forkOS and runInBoundThread will fail.
  rtsSupportsBoundThreads :: Bool

  -- | Run the IO computation passed as the first argument. If the calling thread is not bound, a bound thread is created temporarily. runInBoundThread doesn't finish until the IO computation finishes.
  runInBoundThread :: IO a -> IO a

  -- | Run the IO computation passed as the first argument. If the calling thread is bound, an unbound thread is created temporarily using forkIO. runInBoundThread doesn't finish until the IO computation finishes.
  runInUnboundThread :: IO a -> IO a

  -- | Set the number of Haskell threads that can run truly simultaneously (on separate physical processors) at any given time. The number passed to forkOn is interpreted modulo this value. The initial value is given by the +RTS -N runtime flag.
  setNumCapabilities :: Int -> IO ()

  -- | Returns the number of the capability on which the thread is currently running, and a boolean indicating whether the thread is locked to that capability or not. A thread is locked to a capability if it was created with forkOn.
  threadCapability :: ThreadId -> IO (Int, Bool)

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

  -- | throwTo raises an arbitrary exception in the target thread (GHC only).
  throwTo :: Exception e => ThreadId -> e -> IO ()

  -- | The yield action allows (forces, in a co-operative multitasking implementation) a context-switch to any other currently runnable threads (if any), and is occasionally useful when implementing concurrency abstractions.
  yield :: IO ()
