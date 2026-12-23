-- | Import `System.Info` to use the exported functions from `base`.
module System.Info where

  -- | The machine architecture on which the program is running. Common values include:
  arch :: String

  -- | The Haskell implementation with which the program was compiled or is being interpreted. On the GHC platform, the value is "ghc".
  compilerName :: String

  -- | The version of compilerName with which the program was compiled or is being interpreted.
  compilerVersion :: Version

  -- | The full version of compilerName with which the program was compiled or is being interpreted. It includes the major, minor, revision and an additional identifier, generally in the form "yearmonthday".
  fullCompilerVersion :: Version

  -- | The operating system on which the program is running. Common values include:
  os :: String
