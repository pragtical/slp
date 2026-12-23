-- | Import `GHC.Event` to use the exported functions from `base`.
module GHC.Event where

  -- | Close a file descriptor in a race-safe way. It might block, although for a very short time; and thus it is interruptible by asynchronous exceptions.
  closeFd :: EventManager -> (Fd -> IO ()) -> Fd -> IO ()

  -- | Data is available to be read.
  evtRead :: Event

  -- | The file descriptor is ready to accept a write.
  evtWrite :: Event

  -- | Retrieve the system event manager for the capability on which the calling thread is running.
  getSystemEventManager :: IO (Maybe EventManager)

  -- | Apply `GHC.Event.getSystemTimerManager` at type `IO TimerManager`.
  getSystemTimerManager :: IO TimerManager

  -- | Create a new event manager.
  new :: IO EventManager

  -- | registerFd mgr cb fd evs lt registers interest in the events evs on the file descriptor fd for lifetime lt. cb is called for each event that occurs. Returns a cookie that can be handed to unregisterFd.
  registerFd :: EventManager -> IOCallback -> Fd -> Event -> Lifetime -> IO FdKey

  -- | Register a timeout in the given number of microseconds. The returned TimeoutKey can be used to later unregister or update the timeout. The timeout is automatically unregistered after the given time has passed.
  registerTimeout :: TimerManager -> Int -> TimeoutCallback -> IO TimeoutKey

  -- | Drop a previous file descriptor registration.
  unregisterFd :: EventManager -> FdKey -> IO ()

  -- | Drop a previous file descriptor registration, without waking the event manager thread. The return value indicates whether the event manager ought to be woken.
  unregisterFd_ :: EventManager -> FdKey -> IO Bool

  -- | Unregister an active timeout.
  unregisterTimeout :: TimerManager -> TimeoutKey -> IO ()

  -- | Update an active timeout to fire in the given number of microseconds.
  updateTimeout :: TimerManager -> TimeoutKey -> Int -> IO ()
