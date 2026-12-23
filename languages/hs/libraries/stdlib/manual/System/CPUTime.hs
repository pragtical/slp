-- | Import `System.CPUTime` to use the exported functions from `base`.
module System.CPUTime where

  -- | The cpuTimePrecision constant is the smallest measurable difference in CPU time that the implementation can record, and is given as an integral number of picoseconds.
  cpuTimePrecision :: Integer

  -- | Computation getCPUTime returns the number of picoseconds CPU time used by the current program. The precision of this result is implementation-dependent.
  getCPUTime :: IO Integer
