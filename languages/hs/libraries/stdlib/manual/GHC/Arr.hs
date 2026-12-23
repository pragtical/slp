-- | Import `GHC.Arr` to use the exported functions from `base`.
module GHC.Arr where

  -- | accum f takes an array and an association list and accumulates pairs from the list into the array with the accumulating function f. Thus accumArray can be defined using accum:
  accum :: Ix i => (e -> a -> e) -> Array i e -> [(i, a)] -> Array i e

  -- | The accumArray function deals with repeated indices in the association list using an accumulating function which combines the values of associations with the same index.
  accumArray :: Ix i => (e -> a -> e) -> e -> (i, i) -> [(i, a)] -> Array i e

  -- | Apply `GHC.Arr.adjust` at type `(e -> a -> e) -> MutableArray# s e -> (Int, a) -> STRep s b -> STRep s b`.
  adjust :: (e -> a -> e) -> MutableArray# s e -> (Int, a) -> STRep s b -> STRep s b

  -- | Apply `GHC.Arr.amap` at type `(a -> b) -> Array i a -> Array i b`.
  amap :: (a -> b) -> Array i a -> Array i b

  -- | Construct an array with the specified bounds and containing values for given indices within these bounds.
  array :: Ix i => (i, i) -> [(i, e)] -> Array i e

  -- | Apply `GHC.Arr.arrEleBottom` at type `a`.
  arrEleBottom :: a

  -- | The list of associations of an array in index order.
  assocs :: Ix i => Array i e -> [(i, e)]

  -- | Used to throw exceptions in array bounds-checking functions.
  badSafeIndex :: Int -> Int -> Int

  -- | The bounds with which an array was constructed.
  bounds :: Array i e -> (i, i)

  -- | Apply `GHC.Arr.boundsSTArray` at type `STArray s i e -> (i, i)`.
  boundsSTArray :: STArray s i e -> (i, i)

  -- | Apply `GHC.Arr.cmpArray` at type `(Ix i, Ord e) => Array i e -> Array i e -> Ordering`.
  cmpArray :: (Ix i, Ord e) => Array i e -> Array i e -> Ordering

  -- | Apply `GHC.Arr.cmpIntArray` at type `Ord e => Array Int e -> Array Int e -> Ordering`.
  cmpIntArray :: Ord e => Array Int e -> Array Int e -> Ordering

  -- | Apply `GHC.Arr.done` at type `i -> i -> Int -> MutableArray# s e -> STRep s (Array i e)`.
  done :: i -> i -> Int -> MutableArray# s e -> STRep s (Array i e)

  -- | The list of elements of an array in index order.
  elems :: Array i e -> [e]

  -- | Apply `GHC.Arr.eqArray` at type `(Ix i, Eq e) => Array i e -> Array i e -> Bool`.
  eqArray :: (Ix i, Eq e) => Array i e -> Array i e -> Bool

  -- | Apply `GHC.Arr.fill` at type `MutableArray# s e -> (Int, e) -> STRep s a -> STRep s a`.
  fill :: MutableArray# s e -> (Int, e) -> STRep s a -> STRep s a

  -- | A left fold over the elements with no starting value
  foldl1Elems :: (a -> a -> a) -> Array i a -> a

  -- | A left fold over the elements
  foldlElems :: (b -> a -> b) -> b -> Array i a -> b

  -- | A strict left fold over the elements
  foldlElems' :: (b -> a -> b) -> b -> Array i a -> b

  -- | A right fold over the elements with no starting value
  foldr1Elems :: (a -> a -> a) -> Array i a -> a

  -- | A right fold over the elements
  foldrElems :: (a -> b -> b) -> b -> Array i a -> b

  -- | A strict right fold over the elements
  foldrElems' :: (a -> b -> b) -> b -> Array i a -> b

  -- | Apply `GHC.Arr.freezeSTArray` at type `STArray s i e -> ST s (Array i e)`.
  freezeSTArray :: STArray s i e -> ST s (Array i e)

  -- | The position of a subscript in the subrange.
  index :: (a, a) -> a -> Int

  -- | The list of indices of an array in ascending order.
  indices :: Ix i => Array i e -> [i]

  -- | Returns True the given subscript lies in the range defined the bounding pair.
  inRange :: (a, a) -> a -> Bool

  -- | ixmap allows for transformations on array indices. It may be thought of as providing function composition on the right with the mapping that the original array embodies.
  ixmap :: (Ix i, Ix j) => (i, i) -> (i -> j) -> Array j e -> Array i e

  -- | Apply `GHC.Arr.lessSafeIndex` at type `Ix i => (i, i) -> Int -> i -> Int`.
  lessSafeIndex :: Ix i => (i, i) -> Int -> i -> Int

  -- | Construct an array from a pair of bounds and a list of values in index order.
  listArray :: Ix i => (i, i) -> [e] -> Array i e

  -- | Apply `GHC.Arr.negRange` at type `Int`.
  negRange :: Int

  -- | Apply `GHC.Arr.newSTArray` at type `Ix i => (i, i) -> e -> ST s (STArray s i e)`.
  newSTArray :: Ix i => (i, i) -> e -> ST s (STArray s i e)

  -- | The number of elements in the array.
  numElements :: Array i e -> Int

  -- | Apply `GHC.Arr.numElementsSTArray` at type `STArray s i e -> Int`.
  numElementsSTArray :: STArray s i e -> Int

  -- | The list of values in the subrange defined by a bounding pair.
  range :: (a, a) -> [a]

  -- | The size of the subrange defined by a bounding pair.
  rangeSize :: (a, a) -> Int

  -- | Apply `GHC.Arr.readSTArray` at type `Ix i => STArray s i e -> i -> ST s e`.
  readSTArray :: Ix i => STArray s i e -> i -> ST s e

  -- | Apply `GHC.Arr.safeIndex` at type `Ix i => (i, i) -> Int -> i -> Int`.
  safeIndex :: Ix i => (i, i) -> Int -> i -> Int

  -- | Apply `GHC.Arr.safeRangeSize` at type `Ix i => (i, i) -> Int`.
  safeRangeSize :: Ix i => (i, i) -> Int

  -- | Apply `GHC.Arr.thawSTArray` at type `Array i e -> ST s (STArray s i e)`.
  thawSTArray :: Array i e -> ST s (STArray s i e)

  -- | Apply `GHC.Arr.unsafeAccum` at type `(e -> a -> e) -> Array i e -> [(Int, a)] -> Array i e`.
  unsafeAccum :: (e -> a -> e) -> Array i e -> [(Int, a)] -> Array i e

  -- | Apply `GHC.Arr.unsafeAccumArray` at type `Ix i => (e -> a -> e) -> e -> (i, i) -> [(Int, a)] -> Array i e`.
  unsafeAccumArray :: Ix i => (e -> a -> e) -> e -> (i, i) -> [(Int, a)] -> Array i e

  -- | Apply `GHC.Arr.unsafeAccumArray'` at type `(e -> a -> e) -> e -> (i, i) -> Int -> [(Int, a)] -> Array i e`.
  unsafeAccumArray' :: (e -> a -> e) -> e -> (i, i) -> Int -> [(Int, a)] -> Array i e

  -- | Apply `GHC.Arr.unsafeArray` at type `Ix i => (i, i) -> [(Int, e)] -> Array i e`.
  unsafeArray :: Ix i => (i, i) -> [(Int, e)] -> Array i e

  -- | Apply `GHC.Arr.unsafeArray'` at type `(i, i) -> Int -> [(Int, e)] -> Array i e`.
  unsafeArray' :: (i, i) -> Int -> [(Int, e)] -> Array i e

  -- | Apply `GHC.Arr.unsafeAt` at type `Array i e -> Int -> e`.
  unsafeAt :: Array i e -> Int -> e

  -- | Apply `GHC.Arr.unsafeFreezeSTArray` at type `STArray s i e -> ST s (Array i e)`.
  unsafeFreezeSTArray :: STArray s i e -> ST s (Array i e)

  -- | Like index, but without checking that the value is in range.
  unsafeIndex :: (a, a) -> a -> Int

  -- | like rangeSize, but without checking that the upper bound is in range.
  unsafeRangeSize :: (a, a) -> Int

  -- | Apply `GHC.Arr.unsafeReadSTArray` at type `STArray s i e -> Int -> ST s e`.
  unsafeReadSTArray :: STArray s i e -> Int -> ST s e

  -- | Apply `GHC.Arr.unsafeReplace` at type `Array i e -> [(Int, e)] -> Array i e`.
  unsafeReplace :: Array i e -> [(Int, e)] -> Array i e

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-Arr.html
  unsafeThawSTArray :: Array i e -> ST s (STArray s i e)

  -- | Apply `GHC.Arr.unsafeWriteSTArray` at type `STArray s i e -> Int -> e -> ST s ()`.
  unsafeWriteSTArray :: STArray s i e -> Int -> e -> ST s ()

  -- | Apply `GHC.Arr.writeSTArray` at type `Ix i => STArray s i e -> i -> e -> ST s ()`.
  writeSTArray :: Ix i => STArray s i e -> i -> e -> ST s ()
