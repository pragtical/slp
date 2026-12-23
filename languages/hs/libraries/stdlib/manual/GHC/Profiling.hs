-- | Import `GHC.Profiling` to use the exported functions from `base`.
module GHC.Profiling where

  -- | Request a heap census on the next context switch. The census can be requested whether or not the heap profiling timer is running.
  requestHeapCensus :: IO ()

  -- | Start heap profiling. This is called normally by the RTS on start-up, but can be disabled using the rts flag --no-automatic-heap-samples.
  startHeapProfTimer :: IO ()

  -- | Start attributing ticks to cost centres. This is called by the RTS on startup but can be disabled using the rts flag --no-automatic-time-samples.
  startProfTimer :: IO ()

  -- | Stop heap profiling.
  stopHeapProfTimer :: IO ()

  -- | Stop attributing ticks to cost centres. Allocations will still be attributed.
  stopProfTimer :: IO ()
