-- | Import `Control.Exception` to use the exported functions from `base`.
module Control.Exception where

  -- | Add more ExceptionContext to a SomeException.
  addExceptionContext :: ExceptionAnnotation a => a -> SomeException -> SomeException

  -- | When invoked inside mask, this function allows a masked asynchronous exception to be raised, if one exists. It is equivalent to performing an interruptible operation (see #interruptible), but does not involve any actual blocking.
  allowInterrupt :: IO ()

  -- | Execute an IO action, adding the given ExceptionContext to any thrown synchronous exceptions.
  annotateIO :: ExceptionAnnotation e => e -> IO a -> IO a

  -- | If the first argument evaluates to True, then the result is the second argument. Otherwise an AssertionFailed exception is raised, containing a String with the source file and line number of the call to assert.
  assert :: Bool -> a -> a

  -- | Since: base-4.7.0.0
  asyncExceptionFromException :: Exception e => SomeException -> Maybe e

  -- | Since: base-4.7.0.0
  asyncExceptionToException :: Exception e => e -> SomeException

  -- | Since: base-4.20.0.0
  backtraceDesired :: e -> Bool

  -- | When you want to acquire a resource, do some work with it, and then release the resource, it is a good idea to use bracket, because bracket will install the necessary exception handler to release the resource in the event that an exception is raised during the computation. If an exception is raised, then bracket will re-raise the exception (after performing the release).
  bracket :: IO a -> (a -> IO b) -> (a -> IO c) -> IO c

  -- | A variant of bracket where the return value from the first computation is not required.
  bracket_ :: IO a -> IO b -> IO c -> IO c

  -- | Like bracket, but only performs the final action if there was an exception raised by the in-between computation.
  bracketOnError :: IO a -> (a -> IO b) -> (a -> IO c) -> IO c

  -- | This is the simplest of the exception-catching functions. It takes a single argument, runs it, and if an exception is raised the "handler" is executed, with the value of the exception passed as an argument. Otherwise, the result is returned as normal. For example:
  catch :: Exception e => IO a -> (e -> IO a) -> IO a

  -- | Sometimes you want to catch two different sorts of exception. You could do something like
  catches :: IO a -> [Handler a] -> IO a

  -- | The function catchJust is like catch, but it takes an extra argument which is an exception predicate, a function which selects which type of exceptions we're interested in.
  catchJust :: Exception e => (e -> Maybe b) -> IO a -> (b -> IO a) -> IO a

  -- | A variant of catch which doesn't annotate the handler with the exception which was caught. This function should be used when you are implementing your own error handling functions which may rethrow the exceptions.
  catchNoPropagate :: Exception e => IO a -> (ExceptionWithContext e -> IO a) -> IO a

  -- | Render this exception value in a human-friendly manner.
  displayException :: e -> String

  -- | Displays a SomeException with additional information:
  displayExceptionWithInfo :: SomeException -> String

  -- | Evaluate the argument to weak head normal form.
  evaluate :: a -> IO a

  -- | A specialised variant of bracket with just a computation to run afterward.
  finally :: IO a -> IO b -> IO a

  -- | Apply `Control.Exception.fromException` at type `SomeException -> Maybe e`.
  fromException :: SomeException -> Maybe e

  -- | Returns the MaskingState for the current thread.
  getMaskingState :: IO MaskingState

  -- | A version of catch with the arguments swapped around; useful in situations where the code for the handler is shorter. For example:
  handle :: Exception e => (e -> IO a) -> IO a -> IO a

  -- | A version of catchJust with the arguments swapped around (see handle).
  handleJust :: Exception e => (e -> Maybe b) -> (b -> IO a) -> IO a -> IO a

  -- | Allow asynchronous exceptions to be raised even inside mask, making the operation interruptible (see the discussion of "Interruptible operations" in Exception).
  interruptible :: IO a -> IO a

  -- | Raise an IOError in the IO monad.
  ioError :: HasCallStack => IOError -> IO a

  -- | This function maps one exception into another as proposed in the paper "A semantics for imprecise exceptions".
  mapException :: (Exception e1, Exception e2) => (e1 -> e2) -> a -> a

  -- | Executes an IO computation with asynchronous exceptions masked. That is, any thread which attempts to raise an exception in the current thread with throwTo will be blocked until asynchronous exceptions are unmasked again.
  mask :: ((forall a. IO a -> IO a) -> IO b) -> IO b

  -- | Like mask, but does not pass a restore action to the argument.
  mask_ :: IO a -> IO a

  -- | Like finally, but only performs the final action if there was an exception raised by the computation.
  onException :: IO a -> IO b -> IO a

  -- | A utility to use when rethrowing exceptions, no new backtrace will be attached when rethrowing an exception but you must supply the existing context.
  rethrowIO :: Exception e => ExceptionWithContext e -> IO a

  -- | View the ExceptionContext of a SomeException.
  someExceptionContext :: SomeException -> ExceptionContext

  -- | Throw an exception. Exceptions may be thrown from purely functional code, but may only be caught within the IO monad.
  throw :: forall a e. (HasCallStack, Exception e) => e -> a

  -- | A variant of throw that can only be used within the IO monad.
  throwIO :: (HasCallStack, Exception e) => e -> IO a

  -- | throwTo raises an arbitrary exception in the target thread (GHC only).
  throwTo :: Exception e => ThreadId -> e -> IO ()

  -- | toException should produce a SomeException with no attached ExceptionContext.
  toException :: e -> SomeException

  -- | Similar to catch, but returns an Either result which is (Right a) if no exception of type e was raised, or (Left ex) if an exception of type e was raised and its value is ex. If any other type of exception is raised then it will be propagated up to the next enclosing exception handler.
  try :: Exception e => IO a -> IO (Either e a)

  -- | A variant of try that takes an exception predicate to select which exceptions are caught (c.f. catchJust). If the exception does not match the predicate, it is re-thrown.
  tryJust :: Exception e => (e -> Maybe b) -> IO a -> IO (Either b a)

  -- | Like try but also returns the exception context, which is useful if you intend to rethrow the exception later.
  tryWithContext :: Exception e => IO a -> IO (Either (ExceptionWithContext e) a)

  -- | Like mask, but the masked computation is not interruptible (see Control.Exception). THIS SHOULD BE USED WITH GREAT CARE, because if a thread executing in uninterruptibleMask blocks for any reason, then the thread (and possibly the program, if this is the main thread) will be unresponsive and unkillable. This function should only be necessary if you need to mask exceptions around an interruptible operation, and you can guarantee that the interruptible operation will only block for a short period of time.
  uninterruptibleMask :: ((forall a. IO a -> IO a) -> IO b) -> IO b

  -- | Like uninterruptibleMask, but does not pass a restore action to the argument.
  uninterruptibleMask_ :: IO a -> IO a
