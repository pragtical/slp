import std/volatile

## This module contains code for generating volatile loads and stores, which are useful in embedded and systems programming.
module volatile

  ## Generates a volatile load of the value stored in the container `src`. Note that this only effects code generation on `C` like backends.
  proc volatileLoad*(src: ptr T): T

  ## Generates a volatile store into the container `dest` of the value `val`. Note that this only effects code generation on `C` like backends.
  proc volatileStore*(dest: ptr T, val: T)
