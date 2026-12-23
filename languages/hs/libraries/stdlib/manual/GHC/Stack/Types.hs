-- | Import `GHC.Stack.Types` to use the exported functions from `base`.
module GHC.Stack.Types where

  -- | The empty CallStack.
  emptyCallStack :: CallStack

  -- | Freeze a call-stack, preventing any further call-sites from being appended.
  freezeCallStack :: CallStack -> CallStack

  -- | Convert a list of call-sites to a CallStack.
  fromCallSiteList :: [([Char], SrcLoc)] -> CallStack

  -- | Extract a list of call-sites from the CallStack.
  getCallStack :: CallStack -> [([Char], SrcLoc)]

  -- | Push a call-site onto the stack.
  pushCallStack :: ([Char], SrcLoc) -> CallStack -> CallStack

  -- | Apply `GHC.Stack.Types.srcLocPackage` at type `SrcLoc -> [Char]`.
  srcLocPackage :: SrcLoc -> [Char]

  -- | Apply `GHC.Stack.Types.srcLocModule` at type `SrcLoc -> [Char]`.
  srcLocModule :: SrcLoc -> [Char]

  -- | Apply `GHC.Stack.Types.srcLocFile` at type `SrcLoc -> [Char]`.
  srcLocFile :: SrcLoc -> [Char]

  -- | Apply `GHC.Stack.Types.srcLocStartLine` at type `SrcLoc -> !Int`.
  srcLocStartLine :: SrcLoc -> !Int

  -- | Apply `GHC.Stack.Types.srcLocStartCol` at type `SrcLoc -> !Int`.
  srcLocStartCol :: SrcLoc -> !Int

  -- | Apply `GHC.Stack.Types.srcLocEndLine` at type `SrcLoc -> !Int`.
  srcLocEndLine :: SrcLoc -> !Int

  -- | Apply `GHC.Stack.Types.srcLocEndCol` at type `SrcLoc -> !Int`.
  srcLocEndCol :: SrcLoc -> !Int
