-- | Import `GHC.IO` to use the exported functions from `base`.
module GHC.IO where

  -- | Apply `GHC.IO.bracket` at type `IO a -> (a -> IO b) -> (a -> IO c) -> IO c`.
  bracket :: IO a -> (a -> IO b) -> (a -> IO c) -> IO c

  -- | This is the simplest of the exception-catching functions. It takes a single argument, runs it, and if an exception is raised the "handler" is executed, with the value of the exception passed as an argument. Otherwise, the result is returned as normal. For example:
  catch :: Exception e => IO a -> (e -> IO a) -> IO a

  -- | Catch any Exception type in the IO monad.
  catchAny :: IO a -> (forall e. (HasExceptionContext, Exception e) => e -> IO a) -> IO a

  -- | Catch an exception in the IO monad.
  catchException :: Exception e => IO a -> (e -> IO a) -> IO a

  -- | Evaluate the argument to weak head normal form.
  evaluate :: a -> IO a

  -- | Apply `GHC.IO.finally` at type `IO a -> IO b -> IO a`.
  finally :: IO a -> IO b -> IO a

  -- | Returns the MaskingState for the current thread.
  getMaskingState :: IO MaskingState

  -- | Allow asynchronous exceptions to be raised even inside mask, making the operation interruptible (see the discussion of "Interruptible operations" in Exception).
  interruptible :: IO a -> IO a

  -- | Convert an IO action into an ST action. The type of the result is constrained to use a RealWorld state thread, and therefore the result cannot be passed to runST.
  ioToST :: IO a -> ST RealWorld a

  -- | Apply `GHC.IO.liftIO` at type `IO a -> State# RealWorld -> STret RealWorld a`.
  liftIO :: IO a -> State# RealWorld -> STret RealWorld a

  -- | Executes an IO computation with asynchronous exceptions masked. That is, any thread which attempts to raise an exception in the current thread with throwTo will be blocked until asynchronous exceptions are unmasked again.
  mask :: ((forall a. IO a -> IO a) -> IO b) -> IO b

  -- | Like mask, but does not pass a restore action to the argument.
  mask_ :: IO a -> IO a

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-IO.html
  mkUserError :: [Char] -> SomeException

  -- | Apply `GHC.IO.mplusIO` at type `IO a -> IO a -> IO a`.
  mplusIO :: IO a -> IO a -> IO a

  -- | Ensures that the suspensions under evaluation by the current thread are unique; that is, the current thread is not evaluating anything that is also under evaluation by another thread that has also executed noDuplicate.
  noDuplicate :: IO ()

  -- | Apply `GHC.IO.onException` at type `IO a -> IO b -> IO a`.
  onException :: IO a -> IO b -> IO a

  -- | Embed a strict state thread in an IO action. The RealWorld parameter indicates that the internal state used by the ST computation is a special one supplied by the IO monad, and thus distinct from those used by invocations of runST.
  stToIO :: ST RealWorld a -> IO a

  -- | A variant of throw that can only be used within the IO monad.
  throwIO :: (HasCallStack, Exception e) => e -> IO a

  -- | Like mask, but the masked computation is not interruptible (see Control.Exception). THIS SHOULD BE USED WITH GREAT CARE, because if a thread executing in uninterruptibleMask blocks for any reason, then the thread (and possibly the program, if this is the main thread) will be unresponsive and unkillable. This function should only be necessary if you need to mask exceptions around an interruptible operation, and you can guarantee that the interruptible operation will only block for a short period of time.
  uninterruptibleMask :: ((forall a. IO a -> IO a) -> IO b) -> IO b

  -- | Like uninterruptibleMask, but does not pass a restore action to the argument.
  uninterruptibleMask_ :: IO a -> IO a

  -- | Apply `GHC.IO.unIO` at type `IO a -> State# RealWorld -> (# State# RealWorld, a #)`.
  unIO :: IO a -> State# RealWorld -> (# State# RealWorld, a #)

  -- | unsafeDupableInterleaveIO allows an IO computation to be deferred lazily. When passed a value of type IO a, the IO will only be performed when the value of the a is demanded.
  unsafeDupableInterleaveIO :: IO a -> IO a

  -- | This version of unsafePerformIO is more efficient because it omits the check that the IO is only being performed by a single thread. 
  unsafeDupablePerformIO :: IO a -> a

  -- | unsafeInterleaveIO allows an IO computation to be deferred lazily. When passed a value of type IO a, the IO will only be performed when the value of the a is demanded. This is used to implement lazy file reading, see hGetContents.
  unsafeInterleaveIO :: IO a -> IO a

  -- | Convert an IO action to an ST action. This relies on IO and ST having the same representation modulo the constraint on the state thread type parameter.
  unsafeIOToST :: IO a -> ST s a

  -- | This is the "back door" into the IO monad, allowing IO computation to be performed at any time. For this to be safe, the IO computation should be free of side effects and independent of its environment.
  unsafePerformIO :: IO a -> a

  -- | Convert an ST action to an IO action. This relies on IO and ST having the same representation modulo the constraint on the state thread type parameter.
  unsafeSTToIO :: ST s a -> IO a

  -- | Apply `GHC.IO.unsafeUnmask` at type `IO a -> IO a`.
  unsafeUnmask :: IO a -> IO a
