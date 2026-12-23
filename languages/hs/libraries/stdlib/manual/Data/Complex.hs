-- | Import `Data.Complex` to use the exported functions from `base`.
module Data.Complex where

  -- | cis t is a complex value with magnitude 1 and phase t (modulo 2*pi).
  cis :: Floating a => a -> Complex a

  -- | The conjugate of a complex number.
  conjugate :: Num a => Complex a -> Complex a

  -- | Extracts the imaginary part of a complex number.
  imagPart :: Complex a -> a

  -- | The non-negative magnitude of a complex number.
  magnitude :: RealFloat a => Complex a -> a

  -- | Form a complex number from polar components of magnitude and phase.
  mkPolar :: Floating a => a -> a -> Complex a

  -- | The phase of a complex number, in the range (-pi, pi]. If the magnitude is zero, then so is the phase.
  phase :: RealFloat a => Complex a -> a

  -- | The function polar takes a complex number and returns a (magnitude, phase) pair in canonical form: the magnitude is non-negative, and the phase in the range (-pi, pi]; if the magnitude is zero, then so is the phase.
  polar :: RealFloat a => Complex a -> (a, a)

  -- | Extracts the real part of a complex number.
  realPart :: Complex a -> a
