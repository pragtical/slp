-- | Import `Foreign.ForeignPtr.Unsafe` to use the exported functions from `base`.
module Foreign.ForeignPtr.Unsafe where

  -- | This function extracts the pointer component of a foreign pointer. This is a potentially dangerous operations, as if the argument to unsafeForeignPtrToPtr is the last usage occurrence of the given foreign pointer, then its finalizer(s) will be run, which potentially invalidates the plain pointer just obtained. Hence, touchForeignPtr must be used wherever it has to be guaranteed that the pointer lives on - i.e., has another usage occurrence.
  unsafeForeignPtrToPtr :: ForeignPtr a -> Ptr a
