-- | Import `Foreign.Storable` to use the exported functions from `base`.
module Foreign.Storable where

  -- | Computes the alignment constraint of the argument. An alignment constraint x is fulfilled by any address divisible by x. The alignment must be a power of two if this instance is to be used with alloca or allocaArray. The value of the argument is not used.
  alignment :: a -> Int

  -- | Read a value from the given memory location.
  peek :: Ptr a -> IO a

  -- | Read a value from a memory location given by a base address and offset. The following equality holds:
  peekByteOff :: Ptr b -> Int -> IO a

  -- | Read a value from a memory area regarded as an array of values of the same kind. The first argument specifies the start address of the array and the second the index into the array (the first element of the array has index 0). The following equality holds,
  peekElemOff :: Ptr a -> Int -> IO a

  -- | Write the given value to the given memory location. Alignment restrictions might apply; see peek.
  poke :: Ptr a -> a -> IO ()

  -- | Write a value to a memory location given by a base address and offset. The following equality holds:
  pokeByteOff :: Ptr b -> Int -> a -> IO ()

  -- | Write a value to a memory area regarded as an array of values of the same kind. The following equality holds:
  pokeElemOff :: Ptr a -> Int -> a -> IO ()

  -- | Computes the storage requirements (in bytes) of the argument. The value of the argument is not used.
  sizeOf :: a -> Int
