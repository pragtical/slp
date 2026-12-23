-- | Import `Foreign.Marshal.Pool` to use the exported functions from `base`.
module Foreign.Marshal.Pool where

  -- | Deallocate a memory pool and everything which has been allocated in the pool itself.
  freePool :: Pool -> IO ()

  -- | Allocate a fresh memory pool.
  newPool :: IO Pool

  -- | Allocate space for storable type in the given pool. The size of the area allocated is determined by the sizeOf method from the instance of Storable for the appropriate type.
  pooledMalloc :: Storable a => Pool -> IO (Ptr a)

  -- | Allocate storage for the given number of elements of a storable type in the pool.
  pooledMallocArray :: Storable a => Pool -> Int -> IO (Ptr a)

  -- | Allocate storage for the given number of elements of a storable type in the pool, but leave room for an extra element to signal the end of the array.
  pooledMallocArray0 :: Storable a => Pool -> Int -> IO (Ptr a)

  -- | Allocate the given number of bytes of storage in the pool.
  pooledMallocBytes :: Pool -> Int -> IO (Ptr a)

  -- | Allocate storage for a value in the given pool and marshal the value into this storage.
  pooledNew :: Storable a => Pool -> a -> IO (Ptr a)

  -- | Allocate consecutive storage for a list of values in the given pool and marshal these values into it.
  pooledNewArray :: Storable a => Pool -> [a] -> IO (Ptr a)

  -- | Allocate consecutive storage for a list of values in the given pool and marshal these values into it, terminating the end with the given marker.
  pooledNewArray0 :: Storable a => Pool -> a -> [a] -> IO (Ptr a)

  -- | Adjust the storage area for an element in the pool to the given size of the required type.
  pooledRealloc :: Storable a => Pool -> Ptr a -> IO (Ptr a)

  -- | Adjust the size of an array in the given pool.
  pooledReallocArray :: Storable a => Pool -> Ptr a -> Int -> IO (Ptr a)

  -- | Adjust the size of an array with an end marker in the given pool.
  pooledReallocArray0 :: Storable a => Pool -> Ptr a -> Int -> IO (Ptr a)

  -- | Adjust the storage area for an element in the pool to the given size. Note that the previously allocated space is still retained in the same Pool and will only be freed when the entire Pool is freed.
  pooledReallocBytes :: Pool -> Ptr a -> Int -> IO (Ptr a)

  -- | Execute an action with a fresh memory pool, which gets automatically deallocated (including its contents) after the action has finished.
  withPool :: (Pool -> IO b) -> IO b
