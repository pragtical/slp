-- | Import `GHC.Stack.CloneStack` to use the exported functions from `base`.
module GHC.Stack.CloneStack where

  -- | Clone the stack of the executing thread
  cloneMyStack :: IO StackSnapshot

  -- | Clone the stack of a thread identified by its ThreadId
  cloneThreadStack :: ThreadId -> IO StackSnapshot

  -- | Decode a StackSnapshot to a stacktrace (a list of StackEntry). The stack trace is created from return frames with according InfoProvEnt entries. To generate them, use the GHC flag -finfo-table-map. If there are no InfoProvEnt entries, an empty list is returned.
  decode :: StackSnapshot -> IO [StackEntry]

  -- | Apply `GHC.Stack.CloneStack.functionName` at type `StackEntry -> String`.
  functionName :: StackEntry -> String

  -- | Apply `GHC.Stack.CloneStack.moduleName` at type `StackEntry -> String`.
  moduleName :: StackEntry -> String

  -- | Apply `GHC.Stack.CloneStack.srcLoc` at type `StackEntry -> String`.
  srcLoc :: StackEntry -> String

  -- | Apply `GHC.Stack.CloneStack.closureType` at type `StackEntry -> ClosureType`.
  closureType :: StackEntry -> ClosureType
