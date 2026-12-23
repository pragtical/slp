-- | Import `Foreign.C.ConstPtr` to use the exported functions from `base`.
module Foreign.C.ConstPtr where

  -- | Apply `Foreign.C.ConstPtr.unConstPtr` at type `ConstPtr -> Ptr a`.
  unConstPtr :: ConstPtr -> Ptr a
