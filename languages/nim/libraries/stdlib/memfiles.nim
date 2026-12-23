import std/memfiles

## :Authors: Zahary Karadjov, Andreas Rumpf
module memfiles

  ## unmaps the memory region `(p, <p+size)` of the mapped file `f`. All changes are written back to the file system, if `f` was opened with write access.
  proc unmapMem*(f: var MemFile, p: pointer, size: int)

  ## Flushes `f`'s buffer for the number of attempts equal to `attempts`. If were errors an exception `OSError` will be raised.
  proc flush*(f: var MemFile; attempts: Natural = 3)

  ## closes the memory mapped file `f`. All changes are written back to the file system, if `f` was opened with write access.
  proc close*(f: var MemFile)

  ## Iterates over \[optional `eat`] `delim`-delimited slices in MemFile `mfile`.
  iterator memSlices*(mfile: MemFile, delim = '\l', eat = '\r'): MemSlice

  ## Return each line in a file as a Nim string, like `lines(File) <syncio.html#lines.i,File>`_. `delim`, `eat`, and delimiting logic is exactly as for `memSlices <#memSlices.i,MemFile,char,char>`_, but Nim strings are returned.
  iterator lines*(mfile: MemFile, delim = '\l', eat = '\r'): string
