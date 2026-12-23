-- | Import `Foreign.Marshal.Alloc` to use the exported functions from `base`.
module Foreign.Marshal.Alloc where

  -- | alloca f executes the computation f, passing as argument a pointer to a temporarily allocated block of memory sufficient to hold values of type a.
  alloca :: Storable a => (Ptr a -> IO b) -> IO b

  -- | allocaBytes n f executes the computation f, passing as argument a pointer to a temporarily allocated block of memory of n bytes. The block of memory is sufficiently aligned for any of the basic foreign types that fits into a memory block of the allocated size.
  allocaBytes :: Int -> (Ptr a -> IO b) -> IO b

  -- | allocaBytesAligned size align f executes the computation f, passing as argument a pointer to a temporarily allocated block of memory of size bytes and aligned to align bytes. The value of align must be a power of two.
  allocaBytesAligned :: Int -> Int -> (Ptr a -> IO b) -> IO b

  -- | Like malloc but memory is filled with bytes of value zero.
  calloc :: Storable a => IO (Ptr a)

  -- | Like mallocBytes, but memory is filled with bytes of value zero.
  callocBytes :: Int -> IO (Ptr a)

  -- | A pointer to a foreign function equivalent to free, which may be used as a finalizer (cf ForeignPtr) for storage allocated with malloc, mallocBytes, realloc or reallocBytes.
  finalizerFree :: FinalizerPtr a

  -- | Free a block of memory that was allocated with malloc, mallocBytes, realloc, reallocBytes, new or any of the newX functions in Foreign.Marshal.Array or Foreign.C.String.
  free :: Ptr a -> IO ()

  -- | Allocate a block of memory that is sufficient to hold values of type a. The size of the area allocated is determined by the sizeOf method from the instance of Storable for the appropriate type.
  malloc :: Storable a => IO (Ptr a)

  -- | Allocate a block of memory of the given number of bytes. The block of memory is sufficiently aligned for any of the basic foreign types that fits into a memory block of the allocated size.
  mallocBytes :: Int -> IO (Ptr a)

  -- | Resize a memory area that was allocated with malloc or mallocBytes to the size needed to store values of type b. The returned pointer may refer to an entirely different memory area, but will be suitably aligned to hold values of type b. The contents of the referenced memory area will be the same as of the original pointer up to the minimum of the original size and the size of values of type b.
  realloc :: forall a b. Storable b => Ptr a -> IO (Ptr b)

  -- | Resize a memory area that was allocated with malloc or mallocBytes to the given size. The returned pointer may refer to an entirely different memory area, but will be sufficiently aligned for any of the basic foreign types that fits into a memory block of the given size. The contents of the referenced memory area will be the same as of the original pointer up to the minimum of the original size and the given size.
  reallocBytes :: Ptr a -> Int -> IO (Ptr a)
