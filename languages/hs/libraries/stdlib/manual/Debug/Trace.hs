-- | Import `Debug.Trace` to use the exported functions from `base`.
module Debug.Trace where

  -- | Immediately flush the event log, if enabled.
  flushEventLog :: IO ()

  -- | Deprecated: Use traceIO
  putTraceMsg :: String -> IO ()

  -- | The trace function outputs the trace message given as its first argument, before returning the second argument as its result.
  trace :: String -> a -> a

  -- | The traceEvent function behaves like trace with the difference that the message is emitted to the eventlog, if eventlog tracing is available and user event tracing is enabled at runtime.
  traceEvent :: String -> a -> a

  -- | The traceEventIO function emits a message to the eventlog, if eventlog tracing is available and user event tracing is enabled at runtime.
  traceEventIO :: String -> IO ()

  -- | Like traceEvent, but emits the result of calling a function on its argument.
  traceEventWith :: (a -> String) -> a -> a

  -- | Like trace but returns the message instead of a third value.
  traceId :: String -> String

  -- | The traceIO function outputs the trace message from the IO monad. This sequences the output with respect to other IO actions.
  traceIO :: String -> IO ()

  -- | Like trace but returning unit in an arbitrary Applicative context. Allows for convenient use in do-notation.
  traceM :: Applicative f => String -> f ()

  -- | The traceMarker function emits a marker to the eventlog, if eventlog tracing is available and enabled at runtime. The String is the name of the marker. The name is just used in the profiling tools to help you keep clear which marker is which.
  traceMarker :: String -> a -> a

  -- | The traceMarkerIO function emits a marker to the eventlog, if eventlog tracing is available and user event tracing is enabled at runtime.
  traceMarkerIO :: String -> IO ()

  -- | Like trace, but uses show on the argument to convert it to a String.
  traceShow :: Show a => a -> b -> b

  -- | Like traceShow but returns the shown value instead of a third value.
  traceShowId :: Show a => a -> a

  -- | Like traceM, but uses show on the argument to convert it to a String.
  traceShowM :: (Show a, Applicative f) => a -> f ()

  -- | Like traceWith, but uses show on the result of the function to convert it to a String.
  traceShowWith :: Show b => (a -> b) -> a -> a

  -- | like trace, but additionally prints a call stack if one is available.
  traceStack :: String -> a -> a

  -- | Like trace, but outputs the result of calling a function on the argument.
  traceWith :: (a -> String) -> a -> a
