"""
A generally useful event scheduler class.
"""

class Event(NamedTuple):
  """
  Extends `NamedTuple` for event. Pass to `sched.scheduler.cancel()`.
  """

  time: float
  """
  Read `value.time` on a `Event` instance. The annotated type is `float`.
  """

  priority: Any
  """
  Read `value.priority` on a `Event` instance. The annotated type is `Any`.
  """

  sequence: int
  """
  Read `value.sequence` on a `Event` instance. The annotated type is `int`.
  """

  action: _ActionCallback
  """
  Read `value.action` on a `Event` instance. The annotated type is `_ActionCallback`.
  """

  argument: tuple[Any, ...]
  """
  Read `value.argument` on a `Event` instance. The annotated type is `tuple[Any, ...]`.
  """

  kwargs: dict[str, Any]
  """
  Read `value.kwargs` on a `Event` instance. The annotated type is `dict[str, Any]`.
  """

class scheduler:
  """
  The `scheduler` class defines a generic interface to scheduling events. It needs two functions to actually deal with the "outside world" --- *timefunc* should be callable without arguments, and return  a number (the "time", in any units whatsoever).  The *delayfunc* function should be callable with one argument, compatible with the output of *timefunc*, and should delay that many time units.
  """

  timefunc: Callable[[], float]
  """
  Read `value.timefunc` on a `scheduler` instance. The annotated type is `Callable[[], float]`.
  """

  delayfunc: Callable[[float], object]
  """
  Read `value.delayfunc` on a `scheduler` instance. The annotated type is `Callable[[float], object]`.
  """

  def enterabs(self, time: float, priority: Any, action: _ActionCallback, argument: tuple[Any, ...]=(), kwargs: dict[str, Any]=...) -> Event:
    """
    Enter a new event in the queue at an absolute time.
    """
    ...

  def enter(self, delay: float, priority: Any, action: _ActionCallback, argument: tuple[Any, ...]=(), kwargs: dict[str, Any]=...) -> Event:
    """
    A variant that specifies the time as a relative time.
    """
    ...

  def run(self, blocking: bool=True) -> float | None:
    """
    Execute events until the queue is empty. If blocking is False executes the scheduled events due to expire soonest (if any) and then return the deadline of the next scheduled call in the scheduler.
    """
    ...

  def cancel(self, event: Event) -> None:
    """
    Remove an event from the queue.
    """
    ...

  def empty(self) -> bool:
    """
    Check whether the queue is empty.
    """
    ...

  queue: list[Event]
  """
  Read-only attribute returning a list of upcoming events in the order they will be run.  Each event is shown as a `named tuple` with the following fields:  time, priority, action, argument, kwargs.
  """
