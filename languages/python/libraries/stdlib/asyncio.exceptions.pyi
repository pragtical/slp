"""
asyncio exceptions.
"""

class CancelledError(BaseException):
  """
  The Future or Task was cancelled.
  """

class TimeoutError(Exception):
  """
  Signals that the allotted time elapsed before the asynchronous operation finished.
  """

class InvalidStateError(Exception):
  """
  The operation is not allowed in this state.
  """

class SendfileNotAvailableError(RuntimeError):
  """
  Sendfile syscall is not available.
  """

class IncompleteReadError(EOFError):
  """
  - partial: read bytes string before the end of stream was reached - expected: total number of expected bytes (or None if unknown)
  """

  expected: int | None
  """
  The total number (`int`) of expected bytes.
  """

  partial: bytes
  """
  A string of `bytes` read before the end of stream was reached.
  """

class LimitOverrunError(Exception):
  """
  Reached the buffer limit while looking for a separator.
  """

  consumed: int
  """
  The total number of to be consumed bytes.
  """

class BrokenBarrierError(RuntimeError):
  """
  Barrier is broken by barrier.abort() call.
  """
