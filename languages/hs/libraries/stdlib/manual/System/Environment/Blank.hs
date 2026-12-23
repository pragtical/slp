-- | Import `System.Environment.Blank` to use the exported functions from `base`.
module System.Environment.Blank where

  -- | Computation getArgs returns a list of the program's command line arguments (not including the program name).
  getArgs :: IO [String]

  -- | Similar to lookupEnv.
  getEnv :: String -> IO (Maybe String)

  -- | Get an environment value or a default value.
  getEnvDefault :: String -> String -> IO String

  -- | getEnvironment retrieves the entire environment as a list of (key,value) pairs.
  getEnvironment :: IO [(String, String)]

  -- | Returns the absolute pathname of the current executable, or argv[0] if the operating system does not provide a reliable way query the current executable.
  getExecutablePath :: IO FilePath

  -- | Computation getProgName returns the name of the program as it was invoked.
  getProgName :: IO String

  -- | Like setEnv, but allows blank environment values and mimics the function signature of setEnv from the unix package.
  setEnv :: String -> String -> Bool -> IO ()

  -- | Like unsetEnv, but allows for the removal of blank environment variables. May throw an exception if the underlying platform doesn't support unsetting of environment variables.
  unsetEnv :: String -> IO ()

  -- | withArgs args act - while executing action act, have getArgs return args.
  withArgs :: [String] -> IO a -> IO a

  -- | withProgName name act - while executing action act, have getProgName return name.
  withProgName :: String -> IO a -> IO a
