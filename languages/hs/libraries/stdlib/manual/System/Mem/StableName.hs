-- | Import `System.Mem.StableName` to use the exported functions from `base`.
module System.Mem.StableName where

  -- | Equality on StableName that does not require that the types of the arguments match.
  eqStableName :: StableName a -> StableName b -> Bool

  -- | Convert a StableName to an Int. The Int returned is not necessarily unique; several StableNames may map to the same Int (in practice however, the chances of this are small, so the result of hashStableName makes a good hash key).
  hashStableName :: StableName a -> Int

  -- | Makes a StableName for an arbitrary object. The object passed as the first argument is not evaluated by makeStableName.
  makeStableName :: a -> IO (StableName a)
