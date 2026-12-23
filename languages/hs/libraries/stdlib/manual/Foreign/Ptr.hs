-- | Import `Foreign.Ptr` to use the exported functions from `base`.
module Foreign.Ptr where

  -- | Given an arbitrary address and an alignment constraint, alignPtr yields the next higher address that fulfills the alignment constraint. An alignment constraint x is fulfilled by any address divisible by x. This operation is idempotent.
  alignPtr :: Ptr a -> Int -> Ptr a

  -- | Casts a FunPtr to a FunPtr of a different type.
  castFunPtr :: FunPtr a -> FunPtr b

  -- | Casts a FunPtr to a Ptr.
  castFunPtrToPtr :: FunPtr a -> Ptr b

  -- | The castPtr function casts a pointer from one type to another.
  castPtr :: Ptr a -> Ptr b

  -- | Casts a Ptr to a FunPtr.
  castPtrToFunPtr :: Ptr a -> FunPtr b

  -- | Release the storage associated with the given FunPtr, which must have been obtained from a wrapper stub. This should be called whenever the return value from a foreign import wrapper function is no longer required; otherwise, the storage it uses will leak.
  freeHaskellFunPtr :: FunPtr a -> IO ()

  -- | casts an IntPtr to a Ptr
  intPtrToPtr :: IntPtr -> Ptr a

  -- | Computes the offset required to get from the second to the first argument. We have
  minusPtr :: Ptr a -> Ptr b -> Int

  -- | The constant nullFunPtr contains a distinguished value of FunPtr that is not associated with a valid memory location.
  nullFunPtr :: FunPtr a

  -- | The constant nullPtr contains a distinguished value of Ptr that is not associated with a valid memory location.
  nullPtr :: Ptr a

  -- | Advances the given address by the given offset in bytes.
  plusPtr :: Ptr a -> Int -> Ptr b

  -- | casts a Ptr to an IntPtr
  ptrToIntPtr :: Ptr a -> IntPtr

  -- | casts a Ptr to a WordPtr
  ptrToWordPtr :: Ptr a -> WordPtr

  -- | casts a WordPtr to a Ptr
  wordPtrToPtr :: WordPtr -> Ptr a
