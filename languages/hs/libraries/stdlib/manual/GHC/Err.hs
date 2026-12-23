-- | Import `GHC.Err` to use the exported functions from `base`.
module GHC.Err where

  -- | Used for compiler-generated error message; encoding saves bytes of string junk.
  absentErr :: a

  -- | error stops execution and displays an error message.
  error :: HasCallStack => [Char] -> a

  -- | A variant of error that does not produce a stack trace.
  errorWithoutStackTrace :: [Char] -> a

  -- | A special case of error. It is expected that compilers will recognize this and insert error messages which are more appropriate to the context in which undefined appears.
  undefined :: HasCallStack => a
