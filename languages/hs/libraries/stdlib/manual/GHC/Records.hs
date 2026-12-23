-- | Import `GHC.Records` to use the exported functions from `base`.
module GHC.Records where

  -- | Selector function to extract the field from the record.
  getField :: r -> a
