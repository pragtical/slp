-- | Import `System.Mem` to use the exported functions from `base`.
module System.Mem where

  -- | Disable allocation limit processing for the current thread.
  disableAllocationLimit :: IO ()

  -- | Enables the allocation counter to be treated as a limit for the current thread. 
  enableAllocationLimit :: IO ()

  -- | Return the current value of the allocation counter for the current thread.
  getAllocationCounter :: IO Int64

  -- | Triggers an immediate major garbage collection, ensuring that collection finishes before returning.
  performBlockingMajorGC :: IO ()

  -- | Triggers an immediate major garbage collection.
  performGC :: IO ()

  -- | Triggers an immediate major garbage collection.
  performMajorGC :: IO ()

  -- | Triggers an immediate minor garbage collection.
  performMinorGC :: IO ()

  -- | Every thread has an allocation counter that tracks how much memory has been allocated by the thread. The counter is initialized to zero, and setAllocationCounter sets the current value. The allocation counter counts *down*, so in the absence of a call to setAllocationCounter its value is the negation of the number of bytes of memory allocated by the thread.
  setAllocationCounter :: Int64 -> IO ()
