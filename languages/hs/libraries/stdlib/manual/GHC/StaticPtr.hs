-- | Import `GHC.StaticPtr` to use the exported functions from `base`.
module GHC.StaticPtr where

  -- | Dereferences a static pointer.
  deRefStaticPtr :: StaticPtr a -> a

  -- | Since: base-4.9.0.0
  fromStaticPtr :: Typeable a => StaticPtr a -> p a

  -- | The StaticKey that can be used to look up the given StaticPtr.
  staticKey :: StaticPtr a -> StaticKey

  -- | StaticPtrInfo of the given StaticPtr.
  staticPtrInfo :: StaticPtr a -> StaticPtrInfo

  -- | A list of all known keys.
  staticPtrKeys :: IO [StaticKey]

  -- | Looks up a StaticPtr by its StaticKey.
  unsafeLookupStaticPtr :: StaticKey -> IO (Maybe (StaticPtr a))

  -- | Package key of the package where the static pointer is defined
  spInfoUnitId :: StaticPtrInfo -> String

  -- | Name of the module where the static pointer is defined
  spInfoModuleName :: StaticPtrInfo -> String

  -- | Source location of the definition of the static pointer as a (Line, Column) pair.
  spInfoSrcLoc :: StaticPtrInfo -> (Int, Int)
