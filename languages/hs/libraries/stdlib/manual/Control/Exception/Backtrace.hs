-- | Import `Control.Exception.Backtrace` to use the exported functions from `base`.
module Control.Exception.Backtrace where

  -- | Collect a set of Backtraces.
  collectBacktraces :: (?callStack :: CallStack) => IO Backtraces

  -- | Render a set of backtraces to a human-readable string.
  displayBacktraces :: Backtraces -> String

  -- | Will the given BacktraceMechanism be used when collecting backtraces?
  getBacktraceMechanismState :: BacktraceMechanism -> IO Bool

  -- | Set whether the given BacktraceMechanism will be used when collecting backtraces?
  setBacktraceMechanismState :: BacktraceMechanism -> Bool -> IO ()
