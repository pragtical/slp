-- | Import `Data.Version` to use the exported functions from `base`.
module Data.Version where

  -- | Construct tag-less Version
  makeVersion :: [Int] -> Version

  -- | A parser for versions in the format produced by showVersion.
  parseVersion :: ReadP Version

  -- | Provides one possible concrete representation for Version. For a version with versionBranch = [1,2,3] and versionTags = ["tag1","tag2"], the output will be 1.2.3-tag1-tag2.
  showVersion :: Version -> String

  -- | The numeric branch for this version. This reflects the fact that most software versions are tree-structured; there is a main trunk which is tagged with versions at various points (1,2,3...), and the first branch off the trunk after version 3 is 3.1, the second branch off the trunk after version 3 is 3.2, and so on. The tree can be branched arbitrarily, just by adding more digits.
  versionBranch :: Version -> [Int]

  -- | Deprecated: See GHC ticket #2496
  versionTags :: Version -> [String]
