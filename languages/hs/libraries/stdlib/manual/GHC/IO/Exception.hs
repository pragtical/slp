-- | Import `GHC.IO.Exception` to use the exported functions from `base`.
module GHC.IO.Exception where

  -- | Apply `GHC.IO.Exception.allocationLimitExceeded` at type `SomeException`.
  allocationLimitExceeded :: SomeException

  -- | Apply `GHC.IO.Exception.assertError` at type `(?callStack :: CallStack) => Bool -> a -> a`.
  assertError :: (?callStack :: CallStack) => Bool -> a -> a

  -- | Since: base-4.7.0.0
  asyncExceptionFromException :: Exception e => SomeException -> Maybe e

  -- | Since: base-4.7.0.0
  asyncExceptionToException :: Exception e => e -> SomeException

  -- | Apply `GHC.IO.Exception.blockedIndefinitelyOnMVar` at type `SomeException`.
  blockedIndefinitelyOnMVar :: SomeException

  -- | Apply `GHC.IO.Exception.blockedIndefinitelyOnSTM` at type `SomeException`.
  blockedIndefinitelyOnSTM :: SomeException

  -- | Apply `GHC.IO.Exception.cannotCompactFunction` at type `SomeException`.
  cannotCompactFunction :: SomeException

  -- | Apply `GHC.IO.Exception.cannotCompactMutable` at type `SomeException`.
  cannotCompactMutable :: SomeException

  -- | Apply `GHC.IO.Exception.cannotCompactPinned` at type `SomeException`.
  cannotCompactPinned :: SomeException

  -- | Apply `GHC.IO.Exception.heapOverflow` at type `SomeException`.
  heapOverflow :: SomeException

  -- | Raise an IOError in the IO monad.
  ioError :: HasCallStack => IOError -> IO a

  -- | Apply `GHC.IO.Exception.ioException` at type `HasCallStack => IOException -> IO a`.
  ioException :: HasCallStack => IOException -> IO a

  -- | Apply `GHC.IO.Exception.stackOverflow` at type `SomeException`.
  stackOverflow :: SomeException

  -- | Apply `GHC.IO.Exception.unsupportedOperation` at type `IOError`.
  unsupportedOperation :: IOError

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-IO-Exception.html
  untangle :: Addr# -> String -> String

  -- | Construct an IOError value with a string describing the error. The fail method of the IO instance of the Monad class raises a userError, thus:
  userError :: String -> IOError

  -- | the handle used by the action flagging the error.
  ioe_handle :: IOException -> Maybe Handle

  -- | what it was.
  ioe_type :: IOException -> IOErrorType

  -- | Apply `GHC.IO.Exception.ioe_location` at type `IOException -> String`.
  ioe_location :: IOException -> String

  -- | error type specific information.
  ioe_description :: IOException -> String

  -- | errno leading to this error, if any.
  ioe_errno :: IOException -> Maybe CInt

  -- | filename the error is related to (some libraries may assume different encodings when constructing this field from e.g. ByteString or other types)
  ioe_filename :: IOException -> Maybe FilePath
