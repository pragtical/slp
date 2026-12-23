"""
Event loop using a selector and related classes.
"""

class BaseSelectorEventLoop:
  """
  Selector event loop.
  """

  async def sock_recv(self, sock: socket, n: int) -> bytes:
    """Receive data from the socket."""
    ...
