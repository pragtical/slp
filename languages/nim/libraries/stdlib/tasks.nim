import std/tasks

## This module provides basic primitives for creating parallel programs. A `Task` should be only owned by a single Thread, it cannot be shared by threads.
module tasks

  ## Invokes the `task`.
  proc invoke*(task: Task; res: pointer = nil)

  ## Converts the call and its arguments to `Task`.
  macro toTask*(e: typed{nkCall | nkInfix | nkPrefix | nkPostfix | nkCommand | nkCallStrLit}): Task
