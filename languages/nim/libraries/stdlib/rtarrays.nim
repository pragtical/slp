import std/rtarrays

## Module that implements a fixed length array whose size is determined at runtime. Note: This is not ready for other people to use!
module rtarrays
  ## Allocate a runtime-sized array of the requested element type and length.
  proc initRtArray*(len: Natural): RtArray[T]
  ## Return an unchecked pointer to the backing elements. Keep the array alive and stay within its length when indexing.
  proc getRawData*(x: var RtArray[T]): ptr UncheckedArray[T]
