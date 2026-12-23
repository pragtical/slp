-- | Import `Data.Dynamic` to use the exported functions from `base`.
module Data.Dynamic where

  -- | Apply `Data.Dynamic.dynApp` at type `Dynamic -> Dynamic -> Dynamic`.
  dynApp :: Dynamic -> Dynamic -> Dynamic

  -- | Apply `Data.Dynamic.dynApply` at type `Dynamic -> Dynamic -> Maybe Dynamic`.
  dynApply :: Dynamic -> Dynamic -> Maybe Dynamic

  -- | Apply `Data.Dynamic.dynTypeRep` at type `Dynamic -> SomeTypeRep`.
  dynTypeRep :: Dynamic -> SomeTypeRep

  -- | Converts a Dynamic object back into an ordinary Haskell value of the correct type. See also fromDynamic.
  fromDyn :: Typeable a => Dynamic -> a -> a

  -- | Converts a Dynamic object back into an ordinary Haskell value of the correct type. See also fromDyn.
  fromDynamic :: Typeable a => Dynamic -> Maybe a

  -- | Converts an arbitrary value into an object of type Dynamic.
  toDyn :: Typeable a => a -> Dynamic
