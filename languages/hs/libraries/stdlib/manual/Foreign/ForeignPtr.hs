-- | Import `Foreign.ForeignPtr` to use the exported functions from `base`.
module Foreign.ForeignPtr where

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

  -- | This function is similar to mallocArray, but yields a memory area that has a finalizer attached that releases the memory area. As with mallocForeignPtr, it is not guaranteed that the block of memory was allocated by malloc.
  mallocForeignPtrArray :: Storable a => Int -> IO (ForeignPtr a)

  -- | This function is similar to mallocArray0, but yields a memory area that has a finalizer attached that releases the memory area. As with mallocForeignPtr, it is not guaranteed that the block of memory was allocated by malloc.
  mallocForeignPtrArray0 :: Storable a => Int -> IO (ForeignPtr a)

  -- | This function is similar to mallocForeignPtr, except that the size of the memory required is given explicitly as a number of bytes.
  mallocForeignPtrBytes :: Int -> IO (ForeignPtr a)

  -- | Turns a plain memory reference into a foreign pointer, and associates a finalizer with the reference. The finalizer will be executed after the last reference to the foreign object is dropped. There is no guarantee of promptness, however the finalizer will be executed before the program exits.
  newForeignPtr :: FinalizerPtr a -> Ptr a -> IO (ForeignPtr a)

  -- | Turns a plain memory reference into a foreign pointer that may be associated with finalizers by using addForeignPtrFinalizer.
  newForeignPtr_ :: Ptr a -> IO (ForeignPtr a)

  -- | This variant of newForeignPtr adds a finalizer that expects an environment in addition to the finalized pointer. The environment that will be passed to the finalizer is fixed by the second argument to newForeignPtrEnv.
  newForeignPtrEnv :: FinalizerEnvPtr env a -> Ptr env -> Ptr a -> IO (ForeignPtr a)

  -- | Advances the given address by the given offset in bytes.
  plusForeignPtr :: ForeignPtr a -> Int -> ForeignPtr b

  -- | This function ensures that the foreign object in question is alive at the given place in the sequence of IO actions. However, this comes with a significant caveat: the contract above does not hold if GHC can demonstrate that the code preceding touchForeignPtr diverges (e.g. by looping infinitely or throwing an exception). For this reason, you are strongly advised to use instead withForeignPtr where possible.
  touchForeignPtr :: ForeignPtr a -> IO ()

  -- | This is a way to look at the pointer living inside a foreign object. 
  withForeignPtr :: ForeignPtr a -> (Ptr a -> IO b) -> IO b
