-- | Import `GHC.Exception` to use the exported functions from `base`.
module GHC.Exception where

  -- | Since: base-4.20.0.0
  backtraceDesired :: e -> Bool

  -- | Render this exception value in a human-friendly manner.
  displayException :: e -> String

  -- | Apply `GHC.Exception.divZeroException` at type `SomeException`.
  divZeroException :: SomeException

  -- | Apply `GHC.Exception.errorCallException` at type `String -> SomeException`.
  errorCallException :: String -> SomeException

  -- | Apply `GHC.Exception.errorCallWithCallStackException` at type `String -> CallStack -> SomeException`.
  errorCallWithCallStackException :: String -> CallStack -> SomeException

  -- | Convert a list of call-sites to a CallStack.
  fromCallSiteList :: [([Char], SrcLoc)] -> CallStack

  -- | Apply `GHC.Exception.fromException` at type `SomeException -> Maybe e`.
  fromException :: SomeException -> Maybe e

  -- | Extract a list of call-sites from the CallStack.
  getCallStack :: CallStack -> [([Char], SrcLoc)]

  -- | Apply `GHC.Exception.overflowException` at type `SomeException`.
  overflowException :: SomeException

  -- | Pretty print a CallStack.
  prettyCallStack :: CallStack -> String

  -- | Apply `GHC.Exception.prettyCallStackLines` at type `CallStack -> [String]`.
  prettyCallStackLines :: CallStack -> [String]

  -- | Pretty print a SrcLoc.
  prettySrcLoc :: SrcLoc -> String

  -- | Apply `GHC.Exception.ratioZeroDenomException` at type `SomeException`.
  ratioZeroDenomException :: SomeException

  -- | Throw an exception. Exceptions may be thrown from purely functional code, but may only be caught within the IO monad.
  throw :: forall a e. (HasCallStack, Exception e) => e -> a

  -- | toException should produce a SomeException with no attached ExceptionContext.
  toException :: e -> SomeException

  -- | Apply `GHC.Exception.underflowException` at type `SomeException`.
  underflowException :: SomeException

  -- | Apply `GHC.Exception.srcLocPackage` at type `SrcLoc -> [Char]`.
  srcLocPackage :: SrcLoc -> [Char]

  -- | Apply `GHC.Exception.srcLocModule` at type `SrcLoc -> [Char]`.
  srcLocModule :: SrcLoc -> [Char]

  -- | Apply `GHC.Exception.srcLocFile` at type `SrcLoc -> [Char]`.
  srcLocFile :: SrcLoc -> [Char]

  -- | Apply `GHC.Exception.srcLocStartLine` at type `SrcLoc -> !Int`.
  srcLocStartLine :: SrcLoc -> !Int

  -- | Apply `GHC.Exception.srcLocStartCol` at type `SrcLoc -> !Int`.
  srcLocStartCol :: SrcLoc -> !Int

  -- | Apply `GHC.Exception.srcLocEndLine` at type `SrcLoc -> !Int`.
  srcLocEndLine :: SrcLoc -> !Int

  -- | Apply `GHC.Exception.srcLocEndCol` at type `SrcLoc -> !Int`.
  srcLocEndCol :: SrcLoc -> !Int
