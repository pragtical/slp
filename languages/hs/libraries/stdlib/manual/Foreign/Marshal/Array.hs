-- | Import `Foreign.Marshal.Array` to use the exported functions from `base`.
module Foreign.Marshal.Array where

  -- | Advance a pointer into an array by the given number of elements
  advancePtr :: Storable a => Ptr a -> Int -> Ptr a

  -- | Temporarily allocate space for the given number of elements (like alloca, but for multiple elements).
  allocaArray :: Storable a => Int -> (Ptr a -> IO b) -> IO b

  -- | Like allocaArray, but add an extra position to hold a special termination element.
  allocaArray0 :: Storable a => Int -> (Ptr a -> IO b) -> IO b

  -- | Like mallocArray, but allocated memory is filled with bytes of value zero.
  callocArray :: Storable a => Int -> IO (Ptr a)

  -- | Like callocArray0, but allocated memory is filled with bytes of value zero.
  callocArray0 :: Storable a => Int -> IO (Ptr a)

  -- | Copy the given number of elements from the second array (source) into the first array (destination); the copied areas may not overlap
  copyArray :: Storable a => Ptr a -> Ptr a -> Int -> IO ()

  -- | Return the number of elements in an array, excluding the terminator
  lengthArray0 :: (Storable a, Eq a) => a -> Ptr a -> IO Int

  -- | Allocate storage for the given number of elements of a storable type (like malloc, but for multiple elements).
  mallocArray :: Storable a => Int -> IO (Ptr a)

  -- | Like mallocArray, but add an extra position to hold a special termination element.
  mallocArray0 :: Storable a => Int -> IO (Ptr a)

  -- | Copy the given number of elements from the second array (source) into the first array (destination); the copied areas may overlap
  moveArray :: Storable a => Ptr a -> Ptr a -> Int -> IO ()

  -- | Write a list of storable elements into a newly allocated, consecutive sequence of storable values (like new, but for multiple elements).
  newArray :: Storable a => [a] -> IO (Ptr a)

  -- | Write a list of storable elements into a newly allocated, consecutive sequence of storable values, where the end is fixed by the given end marker
  newArray0 :: Storable a => a -> [a] -> IO (Ptr a)

  -- | Convert an array of given length into a Haskell list. The implementation is tail-recursive and so uses constant stack space.
  peekArray :: Storable a => Int -> Ptr a -> IO [a]

  -- | Convert an array terminated by the given end marker into a Haskell list
  peekArray0 :: (Storable a, Eq a) => a -> Ptr a -> IO [a]

  -- | Write the list elements consecutive into memory
  pokeArray :: Storable a => Ptr a -> [a] -> IO ()

  -- | Write the list elements consecutive into memory and terminate them with the given marker element
  pokeArray0 :: Storable a => a -> Ptr a -> [a] -> IO ()

  -- | Adjust the size of an array
  reallocArray :: Storable a => Ptr a -> Int -> IO (Ptr a)

  -- | Adjust the size of an array including an extra position for the end marker.
  reallocArray0 :: Storable a => Ptr a -> Int -> IO (Ptr a)

  -- | Temporarily store a list of storable values in memory (like with, but for multiple elements).
  withArray :: Storable a => [a] -> (Ptr a -> IO b) -> IO b

  -- | Like withArray, but a terminator indicates where the array ends
  withArray0 :: Storable a => a -> [a] -> (Ptr a -> IO b) -> IO b

  -- | Like withArray, but the action gets the number of values as an additional parameter
  withArrayLen :: Storable a => [a] -> (Int -> Ptr a -> IO b) -> IO b

  -- | Like withArrayLen, but a terminator indicates where the array ends
  withArrayLen0 :: Storable a => a -> [a] -> (Int -> Ptr a -> IO b) -> IO b
