-- | Import `Data.Proxy` to use the exported functions from `base`.
module Data.Proxy where

  -- | asProxyTypeOf is a type-restricted version of const. It is usually used as an infix operator, and its typing forces its first argument (which is usually overloaded) to have the same type as the tag of the second.
  asProxyTypeOf :: a -> proxy a -> a
