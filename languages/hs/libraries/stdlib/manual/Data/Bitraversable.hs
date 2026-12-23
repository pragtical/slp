-- | Import `Data.Bitraversable` to use the exported functions from `base`.
module Data.Bitraversable where

  -- | A default definition of bifoldMap in terms of the Bitraversable operations.
  bifoldMapDefault :: (Bitraversable t, Monoid m) => (a -> m) -> (b -> m) -> t a b -> m

  -- | bifor is bitraverse with the structure as the first argument. For a version that ignores the results, see bifor_.
  bifor :: (Bitraversable t, Applicative f) => t a b -> (a -> f c) -> (b -> f d) -> f (t c d)

  -- | Alias for bifor.
  biforM :: (Bitraversable t, Applicative f) => t a b -> (a -> f c) -> (b -> f d) -> f (t c d)

  -- | The bimapAccumL function behaves like a combination of bimap and bifoldl; it traverses a structure from left to right, threading a state of type a and using the given actions to compute new elements for the structure.
  bimapAccumL :: Bitraversable t => (a -> b -> (a, c)) -> (a -> d -> (a, e)) -> a -> t b d -> (a, t c e)

  -- | The bimapAccumR function behaves like a combination of bimap and bifoldr; it traverses a structure from right to left, threading a state of type a and using the given actions to compute new elements for the structure.
  bimapAccumR :: Bitraversable t => (a -> b -> (a, c)) -> (a -> d -> (a, e)) -> a -> t b d -> (a, t c e)

  -- | A default definition of bimap in terms of the Bitraversable operations.
  bimapDefault :: Bitraversable t => (a -> b) -> (c -> d) -> t a c -> t b d

  -- | Alias for bitraverse.
  bimapM :: (Bitraversable t, Applicative f) => (a -> f c) -> (b -> f d) -> t a b -> f (t c d)

  -- | Sequences all the actions in a structure, building a new structure with the same shape using the results of the actions. For a version that ignores the results, see bisequence_.
  bisequence :: (Bitraversable t, Applicative f) => t (f a) (f b) -> f (t a b)

  -- | Alias for bisequence.
  bisequenceA :: (Bitraversable t, Applicative f) => t (f a) (f b) -> f (t a b)

  -- | Evaluates the relevant functions at each element in the structure, running the action, and builds a new structure with the same shape, using the results produced from sequencing the actions.
  bitraverse :: Applicative f => (a -> f c) -> (b -> f d) -> t a b -> f (t c d)

  -- | Traverses only over the first argument.
  firstA :: (Bitraversable t, Applicative f) => (a -> f c) -> t a b -> f (t c b)

  -- | Traverses only over the second argument.
  secondA :: (Bitraversable t, Applicative f) => (b -> f c) -> t a b -> f (t a c)
