-- | Import `Foreign.StablePtr` to use the exported functions from `base`.
module Foreign.StablePtr where

  -- | The inverse of castStablePtrToPtr, i.e., we have the identity
  castPtrToStablePtr :: Ptr () -> StablePtr a

  -- | Coerce a stable pointer to an address. No guarantees are made about the resulting value, except that the original stable pointer can be recovered by castPtrToStablePtr. In particular, the address might not refer to an accessible memory location and any attempt to pass it to the member functions of the class Storable leads to undefined behaviour.
  castStablePtrToPtr :: StablePtr a -> Ptr ()

  -- | Obtain the Haskell value referenced by a stable pointer, i.e., the same value that was passed to the corresponding call to newStablePtr. If the argument to deRefStablePtr has already been freed using freeStablePtr, the behaviour of deRefStablePtr is undefined.
  deRefStablePtr :: StablePtr a -> IO a

  -- | Dissolve the association between the stable pointer and the Haskell value. Afterwards, if the stable pointer is passed to deRefStablePtr or freeStablePtr, the behaviour is undefined. However, the stable pointer may still be passed to castStablePtrToPtr, but the Ptr () value returned by castStablePtrToPtr, in this case, is undefined (in particular, it may be nullPtr). Nevertheless, the call to castStablePtrToPtr is guaranteed not to diverge.
  freeStablePtr :: StablePtr a -> IO ()

  -- | Create a stable pointer referring to the given Haskell value.
  newStablePtr :: a -> IO (StablePtr a)
