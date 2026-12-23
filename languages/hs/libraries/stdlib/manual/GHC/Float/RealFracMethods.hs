-- | Import `GHC.Float.RealFracMethods` to use the exported functions from `base`.
module GHC.Float.RealFracMethods where

  -- | Apply `GHC.Float.RealFracMethods.ceilingDoubleInt` at type `Double -> Int`.
  ceilingDoubleInt :: Double -> Int

  -- | Apply `GHC.Float.RealFracMethods.ceilingDoubleInteger` at type `Double -> Integer`.
  ceilingDoubleInteger :: Double -> Integer

  -- | Apply `GHC.Float.RealFracMethods.ceilingFloatInt` at type `Float -> Int`.
  ceilingFloatInt :: Float -> Int

  -- | Apply `GHC.Float.RealFracMethods.ceilingFloatInteger` at type `Float -> Integer`.
  ceilingFloatInteger :: Float -> Integer

  -- | Apply `GHC.Float.RealFracMethods.double2Int` at type `Double -> Int`.
  double2Int :: Double -> Int

  -- | Apply `GHC.Float.RealFracMethods.float2Int` at type `Float -> Int`.
  float2Int :: Float -> Int

  -- | Apply `GHC.Float.RealFracMethods.floorDoubleInt` at type `Double -> Int`.
  floorDoubleInt :: Double -> Int

  -- | Apply `GHC.Float.RealFracMethods.floorDoubleInteger` at type `Double -> Integer`.
  floorDoubleInteger :: Double -> Integer

  -- | Apply `GHC.Float.RealFracMethods.floorFloatInt` at type `Float -> Int`.
  floorFloatInt :: Float -> Int

  -- | Apply `GHC.Float.RealFracMethods.floorFloatInteger` at type `Float -> Integer`.
  floorFloatInteger :: Float -> Integer

  -- | Apply `GHC.Float.RealFracMethods.int2Double` at type `Int -> Double`.
  int2Double :: Int -> Double

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-Float-RealFracMethods.html
  int2Float :: Int -> Float

  -- | Apply `GHC.Float.RealFracMethods.properFractionDoubleInt` at type `Double -> (Int, Double)`.
  properFractionDoubleInt :: Double -> (Int, Double)

  -- | Apply `GHC.Float.RealFracMethods.properFractionDoubleInteger` at type `Double -> (Integer, Double)`.
  properFractionDoubleInteger :: Double -> (Integer, Double)

  -- | Apply `GHC.Float.RealFracMethods.properFractionFloatInt` at type `Float -> (Int, Float)`.
  properFractionFloatInt :: Float -> (Int, Float)

  -- | Apply `GHC.Float.RealFracMethods.properFractionFloatInteger` at type `Float -> (Integer, Float)`.
  properFractionFloatInteger :: Float -> (Integer, Float)

  -- | Apply `GHC.Float.RealFracMethods.roundDoubleInt` at type `Double -> Int`.
  roundDoubleInt :: Double -> Int

  -- | Apply `GHC.Float.RealFracMethods.roundDoubleInteger` at type `Double -> Integer`.
  roundDoubleInteger :: Double -> Integer

  -- | Apply `GHC.Float.RealFracMethods.roundFloatInt` at type `Float -> Int`.
  roundFloatInt :: Float -> Int

  -- | Apply `GHC.Float.RealFracMethods.roundFloatInteger` at type `Float -> Integer`.
  roundFloatInteger :: Float -> Integer

  -- | Apply `GHC.Float.RealFracMethods.truncateDoubleInteger` at type `Double -> Integer`.
  truncateDoubleInteger :: Double -> Integer

  -- | Apply `GHC.Float.RealFracMethods.truncateFloatInteger` at type `Float -> Integer`.
  truncateFloatInteger :: Float -> Integer
