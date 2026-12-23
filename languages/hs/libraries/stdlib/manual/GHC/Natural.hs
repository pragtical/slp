-- | Import `GHC.Natural` to use the exported functions from `base`.
module GHC.Natural where

  -- | Apply `GHC.Natural.andNatural` at type `Natural -> Natural -> Natural`.
  andNatural :: Natural -> Natural -> Natural

  -- | Apply `GHC.Natural.bitNatural` at type `Int# -> Natural`.
  bitNatural :: Int# -> Natural

  -- | Compute greatest common divisor.
  gcdNatural :: Natural -> Natural -> Natural

  -- | Test whether all internal invariants are satisfied by Natural value
  isValidNatural :: Natural -> Bool

  -- | Compute least common multiple.
  lcmNatural :: Natural -> Natural -> Natural

  -- | Natural subtraction. May throw Underflow.
  minusNatural :: Natural -> Natural -> Natural

  -- | Natural subtraction. Returns Nothings for non-positive results.
  minusNaturalMaybe :: Natural -> Natural -> Maybe Natural

  -- | Construct Natural value from list of Words.
  mkNatural :: [Word] -> Natural

  -- | Since: base-4.10.0.0
  naturalFromInteger :: Integer -> Natural

  -- | Since: base-4.12.0.0
  naturalToInteger :: Natural -> Integer

  -- | Apply `GHC.Natural.naturalToWord` at type `Natural -> Word`.
  naturalToWord :: Natural -> Word

  -- | Try downcasting Natural to Word value. Returns Nothing if value doesn't fit in Word.
  naturalToWordMaybe :: Natural -> Maybe Word

  -- | Apply `GHC.Natural.negateNatural` at type `Natural -> Natural`.
  negateNatural :: Natural -> Natural

  -- | Apply `GHC.Natural.orNatural` at type `Natural -> Natural -> Natural`.
  orNatural :: Natural -> Natural -> Natural

  -- | Natural Addition
  plusNatural :: Natural -> Natural -> Natural

  -- | Apply `GHC.Natural.popCountNatural` at type `Natural -> Int`.
  popCountNatural :: Natural -> Int

  -- | "powModNatural b e m" computes base b raised to exponent e modulo m.
  powModNatural :: Natural -> Natural -> Natural -> Natural

  -- | Apply `GHC.Natural.quotNatural` at type `Natural -> Natural -> Natural`.
  quotNatural :: Natural -> Natural -> Natural

  -- | Apply `GHC.Natural.quotRemNatural` at type `Natural -> Natural -> (Natural, Natural)`.
  quotRemNatural :: Natural -> Natural -> (Natural, Natural)

  -- | Apply `GHC.Natural.remNatural` at type `Natural -> Natural -> Natural`.
  remNatural :: Natural -> Natural -> Natural

  -- | Apply `GHC.Natural.shiftLNatural` at type `Natural -> Int -> Natural`.
  shiftLNatural :: Natural -> Int -> Natural

  -- | Apply `GHC.Natural.shiftRNatural` at type `Natural -> Int -> Natural`.
  shiftRNatural :: Natural -> Int -> Natural

  -- | Apply `GHC.Natural.signumNatural` at type `Natural -> Natural`.
  signumNatural :: Natural -> Natural

  -- | Apply `GHC.Natural.testBitNatural` at type `Natural -> Int -> Bool`.
  testBitNatural :: Natural -> Int -> Bool

  -- | Natural multiplication
  timesNatural :: Natural -> Natural -> Natural

  -- | Construct Natural from Word value.
  wordToNatural :: Word -> Natural

  -- | Apply `GHC.Natural.xorNatural` at type `Natural -> Natural -> Natural`.
  xorNatural :: Natural -> Natural -> Natural

  -- | Apply `GHC.Natural.unBigNat` at type `BigNat -> BigNat#`.
  unBigNat :: BigNat -> BigNat#
