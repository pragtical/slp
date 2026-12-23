import std/ioselectors_kqueue
## Use `import std/ioselectors_kqueue` for ioselectors kqueue support. The module provides `newSelector`, `close`, `newSelectEvent` and `trigger`.
module ioselectors_kqueue
  ## Create a selector for monitoring file descriptors and events. Close the selector after unregistering its handles.
  proc newSelector*(): owned(Selector[T])
  ## Release the selector’s operating system resources once monitoring has finished.
  proc close*(s: Selector[T])
  ## Create a user event that can wake a blocked selector. Register it before calling `trigger`.
  proc newSelectEvent*(): SelectEvent
  ## Signal a user event to wake a selector waiting on it.
  proc trigger*(ev: SelectEvent)
  ## Release the selector’s operating system resources once monitoring has finished.
  proc close*(ev: SelectEvent)
  ## Associate an event and user data with the selector so that it can wake the wait loop.
  proc registerEvent*(s: Selector[T], ev: SelectEvent, data: T)
  ## Watch filesystem events for the specified descriptor and associate the supplied data with readiness notifications.
  proc registerVnode*(s: Selector[T], fd: cint, events: set[Event], data: T)
  ## Stop monitoring this descriptor or event. Subsequent waits no longer report its readiness.
  proc unregister*(s: Selector[T], fd: int|SocketHandle)
  ## Stop monitoring this descriptor or event. Subsequent waits no longer report its readiness.
  proc unregister*(s: Selector[T], ev: SelectEvent)
  ## Wait for registered events and return the handles that became ready. Supply a timeout to bound the wait.
  proc select*(s: Selector[T], timeout: int): seq[ReadyKey]
  ## Test whether the collection contains no entries. This is independent of allocated capacity.
  template isEmpty*(s: Selector[T]): bool
  ## Test whether the supplied value occurs in the input.
  proc contains*(s: Selector[T], fd: SocketHandle|int): bool
  ## Retrieve the user data associated with this registered descriptor.
  proc getData*(s: Selector[T], fd: SocketHandle|int): var T
  ## Replace the user data associated with a registered descriptor.
  proc setData*(s: Selector[T], fd: SocketHandle|int, data: T): bool
  ## Return the descriptor backing the selector for integration with other event loops.
  proc getFd*(s: Selector[T]): int
