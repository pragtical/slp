-- | Import `GHC.InfoProv` to use the exported functions from `base`.
module GHC.InfoProv where

  -- | Apply `GHC.InfoProv.ipeProv` at type `Ptr InfoProvEnt -> Ptr InfoProv`.
  ipeProv :: Ptr InfoProvEnt -> Ptr InfoProv

  -- | Apply `GHC.InfoProv.ipLoc` at type `InfoProv -> String`.
  ipLoc :: InfoProv -> String

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-InfoProv.html
  peekInfoProv :: Ptr InfoProv -> IO InfoProv

  -- | Get information about where a value originated from. This information is stored statically in a binary when -finfo-table-map is enabled. The source positions will be greatly improved by also enabled debug information with -g3. Finally you can enable -fdistinct-constructor-tables to get more precise information about data constructor allocations.
  whereFrom :: a -> IO (Maybe InfoProv)

  -- | Apply `GHC.InfoProv.ipName` at type `InfoProv -> String`.
  ipName :: InfoProv -> String

  -- | Apply `GHC.InfoProv.ipDesc` at type `InfoProv -> ClosureType`.
  ipDesc :: InfoProv -> ClosureType

  -- | Apply `GHC.InfoProv.ipTyDesc` at type `InfoProv -> String`.
  ipTyDesc :: InfoProv -> String

  -- | Apply `GHC.InfoProv.ipLabel` at type `InfoProv -> String`.
  ipLabel :: InfoProv -> String

  -- | Since: base-4.20.0.0
  ipUnitId :: InfoProv -> String

  -- | Apply `GHC.InfoProv.ipMod` at type `InfoProv -> String`.
  ipMod :: InfoProv -> String

  -- | Apply `GHC.InfoProv.ipSrcFile` at type `InfoProv -> String`.
  ipSrcFile :: InfoProv -> String

  -- | Apply `GHC.InfoProv.ipSrcSpan` at type `InfoProv -> String`.
  ipSrcSpan :: InfoProv -> String
