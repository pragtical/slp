-- | Import `Foreign.Marshal.Utils` to use the exported functions from `base`.
module Foreign.Marshal.Utils where

  -- | Copies the given number of bytes from the second area (source) into the first (destination); the copied areas may not overlap
  copyBytes :: Ptr a -> Ptr a -> Int -> IO ()

  -- | Fill a given number of bytes in memory area with a byte value.
  fillBytes :: Ptr a -> Word8 -> Int -> IO ()

  -- | Convert a Haskell Bool to its numeric representation
  fromBool :: Num a => Bool -> a

  -- | Allocate storage and marshal a storable value wrapped into a Maybe
  maybeNew :: (a -> IO (Ptr b)) -> Maybe a -> IO (Ptr b)

  -- | Convert a peek combinator into a one returning Nothing if applied to a nullPtr
  maybePeek :: (Ptr a -> IO b) -> Ptr a -> IO (Maybe b)

  -- | Converts a withXXX combinator into one marshalling a value wrapped into a Maybe, using nullPtr to represent Nothing.
  maybeWith :: (a -> (Ptr b -> IO c) -> IO c) -> Maybe a -> (Ptr b -> IO c) -> IO c

  -- | Copies the given number of bytes from the second area (source) into the first (destination); the copied areas may overlap
  moveBytes :: Ptr a -> Ptr a -> Int -> IO ()

  -- | Allocate a block of memory and marshal a value into it (the combination of malloc and poke). The size of the area allocated is determined by the sizeOf method from the instance of Storable for the appropriate type.
  new :: Storable a => a -> IO (Ptr a)

  -- | Convert a Boolean in numeric representation to a Haskell value
  toBool :: (Eq a, Num a) => a -> Bool

  -- | with val f executes the computation f, passing as argument a pointer to a temporarily allocated block of memory into which val has been marshalled (the combination of alloca and poke).
  with :: Storable a => a -> (Ptr a -> IO b) -> IO b

  -- | Replicates a withXXX combinator over a list of objects, yielding a list of marshalled objects
  withMany :: (a -> (b -> res) -> res) -> [a] -> ([b] -> res) -> res
