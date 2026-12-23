"""
Import `asyncio.base_subprocess` for base subprocess support. Its public interface includes `BaseSubprocessTransport`, `WriteSubprocessPipeProto` and `ReadSubprocessPipeProto`.
"""

class BaseSubprocessTransport:
  """
  Represents base subprocess transport in `asyncio.base_subprocess`. Use `get_pid`, `get_pipe_transport` and `send_signal` to work with an instance.
  """

  def get_pid(self) -> int | None:
    """
    Get subprocess id.
    """
    ...

  def get_pipe_transport(self, fd: int) -> _File:
    """
    Get transport for pipe with number fd.
    """
    ...

  def send_signal(self, signal: int) -> None:
    """
    Send signal to subprocess.
    """
    ...

class WriteSubprocessPipeProto:
  """
  Represents write subprocess pipe proto in `asyncio.base_subprocess`. Refer to it as `asyncio.base_subprocess.WriteSubprocessPipeProto` in annotations and type checks.
  """

class ReadSubprocessPipeProto(WriteSubprocessPipeProto):
  """
  Interface for stream protocol.
  """
