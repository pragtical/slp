-- | Import `Foreign.Marshal.Unsafe` to use the exported functions from `base`.
module Foreign.Marshal.Unsafe where

  -- | Sometimes an external entity is a pure function, except that it passes arguments and/or results via pointers. The function unsafeLocalState permits the packaging of such entities as pure functions.
  unsafeLocalState :: IO a -> a
