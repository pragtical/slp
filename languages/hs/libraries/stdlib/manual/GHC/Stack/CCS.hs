-- | Import `GHC.Stack.CCS` to use the exported functions from `base`.
module GHC.Stack.CCS where

  -- | Get the label of a CostCentre.
  ccLabel :: Ptr CostCentre -> IO CString

  -- | Get the module of a CostCentre.
  ccModule :: Ptr CostCentre -> IO CString

  -- | Get the CostCentre at the head of a CostCentreStack.
  ccsCC :: Ptr CostCentreStack -> IO (Ptr CostCentre)

  -- | Get the tail of a CostCentreStack.
  ccsParent :: Ptr CostCentreStack -> IO (Ptr CostCentreStack)

  -- | Get the source span of a CostCentre.
  ccSrcSpan :: Ptr CostCentre -> IO CString

  -- | Format a CostCentreStack as a list of lines.
  ccsToStrings :: Ptr CostCentreStack -> IO [String]

  -- | Run a computation with an empty cost-center stack. For example, this is used by the interpreter to run an interpreted computation without the call stack showing that it was invoked from GHC.
  clearCCS :: IO a -> IO a

  -- | Returns a [String] representing the current call stack. This can be useful for debugging.
  currentCallStack :: IO [String]

  -- | Get the CostCentreStack associated with the given value.
  getCCSOf :: a -> IO (Ptr CostCentreStack)

  -- | Returns the current CostCentreStack (value is nullPtr if the current program was not compiled with profiling support). Takes a dummy argument which can be used to avoid the call to getCurrentCCS being floated out by the simplifier, which would result in an uninformative stack (CAF).
  getCurrentCCS :: dummy -> IO (Ptr CostCentreStack)

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-Stack-CCS.html
  renderStack :: [String] -> String

  -- | Get the stack trace attached to an object.
  whoCreated :: a -> IO [String]
