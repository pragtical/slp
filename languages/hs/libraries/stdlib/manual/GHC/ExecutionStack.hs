-- | Import `GHC.ExecutionStack` to use the exported functions from `base`.
module GHC.ExecutionStack where

  -- | Get a trace of the current execution stack state.
  getStackTrace :: IO (Maybe [Location])

  -- | Get a string representation of the current execution stack state.
  showStackTrace :: IO (Maybe String)

  -- | Apply `GHC.ExecutionStack.objectName` at type `Location -> String`.
  objectName :: Location -> String

  -- | Apply `GHC.ExecutionStack.functionName` at type `Location -> String`.
  functionName :: Location -> String

  -- | Apply `GHC.ExecutionStack.srcLoc` at type `Location -> Maybe SrcLoc`.
  srcLoc :: Location -> Maybe SrcLoc

  -- | Apply `GHC.ExecutionStack.sourceFile` at type `SrcLoc -> String`.
  sourceFile :: SrcLoc -> String

  -- | Apply `GHC.ExecutionStack.sourceLine` at type `SrcLoc -> Int`.
  sourceLine :: SrcLoc -> Int

  -- | Apply `GHC.ExecutionStack.sourceColumn` at type `SrcLoc -> Int`.
  sourceColumn :: SrcLoc -> Int
