-- | Import `Control.Exception.Annotation` to use the exported functions from `base`.
module Control.Exception.Annotation where

  -- | Render the annotation for display to the user.
  displayExceptionAnnotation :: a -> String
