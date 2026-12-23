-- | Import `GHC.Exception.Type` to use the exported functions from `base`.
module GHC.Exception.Type where

  -- | Since: base-4.20.0.0
  backtraceDesired :: e -> Bool

  -- | Render this exception value in a human-friendly manner.
  displayException :: e -> String

  -- | Apply `GHC.Exception.Type.divZeroException` at type `SomeException`.
  divZeroException :: SomeException

  -- | Apply `GHC.Exception.Type.fromException` at type `SomeException -> Maybe e`.
  fromException :: SomeException -> Maybe e

  -- | Apply `GHC.Exception.Type.overflowException` at type `SomeException`.
  overflowException :: SomeException

  -- | Apply `GHC.Exception.Type.ratioZeroDenomException` at type `SomeException`.
  ratioZeroDenomException :: SomeException

  -- | toException should produce a SomeException with no attached ExceptionContext.
  toException :: e -> SomeException

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-Exception-Type.html
  underflowException :: SomeException
