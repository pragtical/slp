"""
Event loop using a proactor and related classes.
"""

class BaseProactorEventLoop:
  """
  Abstract event loop.
  """

  async def sock_recv(self, sock: socket, n: int) -> bytes:
    """Receive up to *nbytes* from *sock*.  Asynchronous version of"""
    ...
