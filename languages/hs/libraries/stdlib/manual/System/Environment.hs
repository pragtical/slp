-- | Import `System.Environment` to use the exported functions from `base`.
module System.Environment where

  -- | Get an action to query the absolute pathname of the current executable.
  executablePath :: Maybe (IO (Maybe FilePath))

  -- | Computation getArgs returns a list of the program's command line arguments (not including the program name).
  getArgs :: IO [String]

  -- | Computation getEnv var returns the value of the environment variable var. For the inverse, the setEnv function can be used.
  getEnv :: String -> IO String

  -- | getEnvironment retrieves the entire environment as a list of (key,value) pairs.
  getEnvironment :: IO [(String, String)]

  -- | Returns the absolute pathname of the current executable, or argv[0] if the operating system does not provide a reliable way query the current executable.
  getExecutablePath :: IO FilePath

  -- | Computation getProgName returns the name of the program as it was invoked.
  getProgName :: IO String

  -- | Return the value of the environment variable var, or Nothing if there is no such value.
  lookupEnv :: String -> IO (Maybe String)

  -- | setEnv name value sets the specified environment variable to value.
  setEnv :: String -> String -> IO ()

  -- | unsetEnv name removes the specified environment variable from the environment of the current process.
  unsetEnv :: String -> IO ()

  -- | withArgs args act - while executing action act, have getArgs return args.
  withArgs :: [String] -> IO a -> IO a

  -- | withProgName name act - while executing action act, have getProgName return name.
  withProgName :: String -> IO a -> IO a
