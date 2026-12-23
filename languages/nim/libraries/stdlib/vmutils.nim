import std/vmutils

## Experimental API, subject to change.
module vmutils
  ## Enable or disable tracing of instructions executed by the compile-time virtual machine.
  proc vmTrace*(on: bool)
