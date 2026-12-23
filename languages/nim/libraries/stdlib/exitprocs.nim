import std/exitprocs

## This module allows adding hooks to program exit.
module exitprocs

  ## Adds/registers a quit procedure. Each call to `addExitProc` registers another quit procedure. They are executed on a last-in, first-out basis.
  proc addExitProc*(cl: proc () {.closure.})

  ## overload for `noconv` procs.
  proc addExitProc*(cl: proc() {.noconv.})
