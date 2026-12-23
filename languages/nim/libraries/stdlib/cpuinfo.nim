import std/cpuinfo

## This module implements a proc to determine the number of CPUs / cores.
module cpuinfo

  ## Returns the number of the processors/cores the machine has. Returns 0 if it cannot be detected.
  proc countProcessors*(): int
