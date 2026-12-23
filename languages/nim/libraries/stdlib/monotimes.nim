import std/monotimes

## The `std/monotimes` module implements monotonic timestamps. A monotonic timestamp represents the time that has passed since some system defined point in time. The monotonic timestamps are guaranteed not to decrease, meaning that that the following is guaranteed to work:
module monotimes

  ## Returns the current `MonoTime` timestamp.
  proc getMonoTime*(): MonoTime

  ## Returns the raw ticks value from a `MonoTime`. This value always uses nanosecond time resolution.
  proc ticks*(t: MonoTime): int64

  ## Returns the highest representable `MonoTime`.
  proc high*(typ: typedesc[MonoTime]): MonoTime

  ## Returns the lowest representable `MonoTime`.
  proc low*(typ: typedesc[MonoTime]): MonoTime
