"""
Removed in Python 3.12. A class supporting chat-style (command/response) protocols.
"""

class simple_producer:
  """
  Represents simple producer in `asynchat`. Pass to `asynchat.async_chat.push_with_producer()`.
  """

  def more(self) -> bytes:
    """
    More using `simple_producer`. The result is returned as `bytes`.
    """
    ...

class async_chat:
  """
  This is an abstract class. You must derive from this class, and add the two methods collect_incoming_data() and found_terminator()
  """

  ac_in_buffer_size: int
  """
  Read `value.ac_in_buffer_size` on a `async_chat` instance. The annotated type is `int`.
  """

  ac_out_buffer_size: int
  """
  Read `value.ac_out_buffer_size` on a `async_chat` instance. The annotated type is `int`.
  """

  def collect_incoming_data(self, data: bytes) -> None:
    """
    Called with *data* holding an arbitrary amount of received data. The default method, which must be overridden, raises a `NotImplementedError` exception.
    """
    ...

  def found_terminator(self) -> None:
    """
    Called when the incoming data stream matches the termination condition set by `set_terminator`. The default method, which must be overridden, raises a `NotImplementedError` exception. The buffered input data should be available via an instance attribute.
    """
    ...

  def set_terminator(self, term: bytes | int | None) -> None:
    """
    Set the input delimiter.
    """
    ...

  def get_terminator(self) -> bytes | int | None:
    """
    Returns `self.terminator`.
    """
    ...

  def push(self, data: bytes) -> None:
    """
    Pushes data on to the channel's queue to ensure its transmission. This is all you need to do to have the channel write the data out to the network, although it is possible to use your own producers in more complex schemes to implement encryption and chunking, for example.
    """
    ...

  def push_with_producer(self, producer: simple_producer) -> None:
    """
    Takes a producer object and adds it to the producer queue associated with the channel. When all currently pushed producers have been exhausted the channel will consume this producer's data by calling its `more` method and send the data to the remote endpoint.
    """
    ...

  def close_when_done(self) -> None:
    """
    automatically close this channel once the outgoing queue is empty
    """
    ...

  def initiate_send(self) -> None:
    """
    Initiate send using `async_chat`. Use `asynchat.async_chat.initiate_send` from `asynchat`.
    """
    ...

  def discard_buffers(self) -> None:
    """
    In emergencies this method will discard any data held in the input and/or output buffers and the producer queue.
    """
    ...
