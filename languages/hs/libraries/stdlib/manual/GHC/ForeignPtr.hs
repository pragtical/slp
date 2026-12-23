-- | Import `GHC.ForeignPtr` to use the exported functions from `base`.
module GHC.ForeignPtr where

  -- | This function adds a finalizer to the given ForeignPtr. The finalizer will run before all other finalizers for the same object which have already been registered.
  addForeignPtrConcFinalizer :: ForeignPtr a -> IO () -> IO ()

  -- | This function adds a finalizer to the given foreign object. The finalizer will run before all other finalizers for the same object which have already been registered.
  addForeignPtrFinalizer :: FinalizerPtr a -> ForeignPtr a -> IO ()

  -- | Like addForeignPtrFinalizer but the finalizer is passed an additional environment parameter.
  addForeignPtrFinalizerEnv :: FinalizerEnvPtr env a -> Ptr env -> ForeignPtr a -> IO ()

  -- | This function casts a ForeignPtr parameterised by one type into another type.
  castForeignPtr :: ForeignPtr a -> ForeignPtr b

  -- | Causes the finalizers associated with a foreign pointer to be run immediately. The foreign pointer must not be used again after this function is called. If the foreign pointer does not support finalizers, this is a no-op.
  finalizeForeignPtr :: ForeignPtr a -> IO ()

  -- | Allocate some memory and return a ForeignPtr to it. The memory will be released automatically when the ForeignPtr is discarded.
  mallocForeignPtr :: Storable a => IO (ForeignPtr a)

  -- | This function is similar to mallocForeignPtrBytes, except that the size and alignment of the memory required is given explicitly as numbers of bytes.
  mallocForeignPtrAlignedBytes :: Int -> Int -> IO (ForeignPtr a)

  -- | This function is similar to mallocForeignPtr, except that the size of the memory required is given explicitly as a number of bytes.
  mallocForeignPtrBytes :: Int -> IO (ForeignPtr a)

  -- | Allocate some memory and return a ForeignPtr to it. The memory will be released automatically when the ForeignPtr is discarded.
  mallocPlainForeignPtr :: Storable a => IO (ForeignPtr a)

  -- | This function is similar to mallocForeignPtrAlignedBytes, except that the internally an optimised ForeignPtr representation with no finalizer is used. Attempts to add a finalizer will cause an exception to be thrown.
  mallocPlainForeignPtrAlignedBytes :: Int -> Int -> IO (ForeignPtr a)

  -- | This function is similar to mallocForeignPtrBytes, except that the internally an optimised ForeignPtr representation with no finalizer is used. Attempts to add a finalizer will cause an exception to be thrown.
  mallocPlainForeignPtrBytes :: Int -> IO (ForeignPtr a)

  -- | Turns a plain memory reference into a foreign object by associating a finalizer - given by the monadic operation - with the reference.
  newConcForeignPtr :: Ptr a -> IO () -> IO (ForeignPtr a)

  -- | Turns a plain memory reference into a foreign pointer that may be associated with finalizers by using addForeignPtrFinalizer.
  newForeignPtr_ :: Ptr a -> IO (ForeignPtr a)

  -- | Advances the given address by the given offset in bytes.
  plusForeignPtr :: ForeignPtr a -> Int -> ForeignPtr b

  -- | This function ensures that the foreign object in question is alive at the given place in the sequence of IO actions. However, this comes with a significant caveat: the contract above does not hold if GHC can demonstrate that the code preceding touchForeignPtr diverges (e.g. by looping infinitely or throwing an exception). For this reason, you are strongly advised to use instead withForeignPtr where possible.
  touchForeignPtr :: ForeignPtr a -> IO ()

  -- | This function extracts the pointer component of a foreign pointer. This is a potentially dangerous operations, as if the argument to unsafeForeignPtrToPtr is the last usage occurrence of the given foreign pointer, then its finalizer(s) will be run, which potentially invalidates the plain pointer just obtained. Hence, touchForeignPtr must be used wherever it has to be guaranteed that the pointer lives on - i.e., has another usage occurrence.
  unsafeForeignPtrToPtr :: ForeignPtr a -> Ptr a

  -- | This is similar to withForeignPtr but comes with an important caveat: the user must guarantee that the continuation does not diverge (e.g. loop or throw an exception). In exchange for this loss of generality, this function offers the ability of GHC to optimise more aggressively.
  unsafeWithForeignPtr :: ForeignPtr a -> (Ptr a -> IO b) -> IO b

  -- | This is a way to look at the pointer living inside a foreign object. 
  withForeignPtr :: ForeignPtr a -> (Ptr a -> IO b) -> IO b
