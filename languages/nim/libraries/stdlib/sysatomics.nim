import std/sysatomics
## Use `import std/sysatomics` for sysatomics support. The module provides `atomicInc` and `atomicDec`.
module sysatomics

  ## Atomically increments the integer by some `x`. It returns the new value.
  proc atomicInc*(memLoc: var int, x: int = 1): int

  ## Atomically decrements the integer by some `x`. It returns the new value.
  proc atomicDec*(memLoc: var int, x: int = 1): int
