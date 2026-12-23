"""
This module provides access to the garbage collector for reference cycles.
"""

DEBUG_COLLECTABLE: int
"""
Declared as `DEBUG_COLLECTABLE = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

DEBUG_LEAK: int
"""
Declared as `DEBUG_LEAK = 38`. Use the symbolic name because values can differ between platforms or releases.
"""

DEBUG_SAVEALL: int
"""
Declared as `DEBUG_SAVEALL = 32`. Use the symbolic name because values can differ between platforms or releases.
"""

DEBUG_STATS: int
"""
Declared as `DEBUG_STATS = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

DEBUG_UNCOLLECTABLE: int
"""
Declared as `DEBUG_UNCOLLECTABLE = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

callbacks: list[_CallbackType]
"""
A list of callbacks that will be invoked by the garbage collector before and after collection.  The callbacks will be called with two arguments, *phase* and *info*.
"""

garbage: list[Any]
"""
A list of objects which the collector found to be unreachable but could not be freed (uncollectable objects).  Starting with Python 3.4, this list should be empty most of the time, except when using instances of C extension types with a non-`NULL` `tp_del` slot.
"""

def collect(generation: int=2) -> int:
  """
  Run the garbage collector.
  """
  ...

def disable() -> None:
  """
  Disable automatic garbage collection.
  """
  ...

def enable() -> None:
  """
  Enable automatic garbage collection.
  """
  ...

def get_count() -> tuple[int, int, int]:
  """
  Return a three-tuple of the current collection counts.
  """
  ...

def get_debug() -> int:
  """
  Get the garbage collection debugging flags.
  """
  ...

def get_objects(generation: int | None=None) -> list[Any]:
  """
  Return a list of objects tracked by the collector (excluding the list returned).
  """
  ...

def freeze() -> None:
  """
  Freeze all current tracked objects and ignore them for future collections.
  """
  ...

def unfreeze() -> None:
  """
  Unfreeze all objects in the permanent generation.
  """
  ...

def get_freeze_count() -> int:
  """
  Return the number of objects in the permanent generation.
  """
  ...

def get_referents(*objs: Any) -> list[Any]:
  """
  Return the list of objects that are directly referred to by 'objs'.
  """
  ...

def get_referrers(*objs: Any) -> list[Any]:
  """
  Return the list of objects that directly refer to any of 'objs'.
  """
  ...

def get_stats() -> list[dict[str, Any]]:
  """
  Return a list of dictionaries containing per-generation statistics.
  """
  ...

def get_threshold() -> tuple[int, int, int]:
  """
  Return the current collection thresholds.
  """
  ...

def is_tracked(obj: Any, /) -> bool:
  """
  Returns true if the object is tracked by the garbage collector.
  """
  ...

def is_finalized(obj: Any, /) -> bool:
  """
  Returns true if the object has been already finalized by the GC.
  """
  ...

def isenabled() -> bool:
  """
  Returns true if automatic garbage collection is enabled.
  """
  ...

def set_debug(flags: int, /) -> None:
  """
  Set the garbage collection debugging flags.
  """
  ...

def set_threshold(threshold0: int, threshold1: int=0, threshold2: int=0, /) -> None:
  """
  set_threshold(threshold0, [threshold1, [threshold2]]) Set the collection thresholds (the collection frequency).
  """
  ...
