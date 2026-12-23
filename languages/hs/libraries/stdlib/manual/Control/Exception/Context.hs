-- | Import `Control.Exception.Context` to use the exported functions from `base`.
module Control.Exception.Context where

  -- | Construct a singleton ExceptionContext from an ExceptionAnnotation.
  addExceptionAnnotation :: ExceptionAnnotation a => a -> ExceptionContext -> ExceptionContext

  -- | Render ExceptionContext to a human-readable String.
  displayExceptionContext :: ExceptionContext -> String

  -- | An ExceptionContext containing no annotations.
  emptyExceptionContext :: ExceptionContext

  -- | Apply `Control.Exception.Context.getAllExceptionAnnotations` at type `ExceptionContext -> [SomeExceptionAnnotation]`.
  getAllExceptionAnnotations :: ExceptionContext -> [SomeExceptionAnnotation]

  -- | Retrieve all ExceptionAnnotations of the given type from an ExceptionContext.
  getExceptionAnnotations :: ExceptionAnnotation a => ExceptionContext -> [a]
