-- | Import `System.Exit` to use the exported functions from `base`.
module System.Exit where

  -- | Write given error message to stderr and terminate with exitFailure.
  die :: String -> IO a

  -- | The computation exitFailure is equivalent to exitWith (ExitFailure exitfail), where exitfail is implementation-dependent.
  exitFailure :: IO a

  -- | The computation exitSuccess is equivalent to exitWith ExitSuccess, It terminates the program successfully.
  exitSuccess :: IO a

  -- | Computation exitWith code throws ExitCode code. Normally this terminates the program, returning code to the program's caller.
  exitWith :: ExitCode -> IO a
