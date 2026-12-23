-- | Import `Foreign.Concurrent` to use the exported functions from `base`.
module Foreign.Concurrent where

  -- | This function adds a finalizer to the given ForeignPtr. The finalizer will run before all other finalizers for the same object which have already been registered.
  addForeignPtrFinalizer :: ForeignPtr a -> IO () -> IO ()

  -- | Turns a plain memory reference into a foreign object by associating a finalizer - given by the monadic operation - with the reference.
  newForeignPtr :: Ptr a -> IO () -> IO (ForeignPtr a)
