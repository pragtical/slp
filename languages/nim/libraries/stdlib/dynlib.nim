import std/dynlib

## This module implements the ability to access symbols from shared libraries. On POSIX this uses the `dlsym` mechanism, on Windows `LoadLibrary`.
module dynlib

  ## Loads a library from `path`. Returns nil if the library could not be loaded.
  proc loadLib*(path: string, globalSymbols = false): LibHandle

  ## Gets the handle from the current executable. Returns nil if the library could not be loaded.
  proc loadLib*(): LibHandle

  ## Unloads the library `lib`.
  proc unloadLib*(lib: LibHandle)

  ## Raises a `LibraryError` exception.
  proc raiseInvalidLibrary*(name: cstring)

  ## Retrieves the address of a procedure/variable from `lib`. Returns nil if the symbol could not be found.
  proc symAddr*(lib: LibHandle, name: cstring): pointer

  ## Retrieves the address of a procedure/variable from `lib`. Raises `LibraryError` if the symbol could not be found.
  proc checkedSymAddr*(lib: LibHandle, name: cstring): pointer

  ## Given a library name pattern `s`, write possible library names to `dest`.
  proc libCandidates*(s: string, dest: var seq[string])

  ## Loads a library with name matching `pattern`, similar to what the `dynlib` pragma does. Returns nil if the library could not be loaded.
  proc loadLibPattern*(pattern: string, globalSymbols = false): LibHandle
