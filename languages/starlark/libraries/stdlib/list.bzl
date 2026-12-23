list = struct(
  """Ordered sequence of values. Check for an empty list before taking its first element."""
  ...

  def append(item):
    """
    Append a value to the end of the sequence.
    Returns: None
    """
    ...

  def extend(iterable):
    """
    Append all elements from the supplied iterable in traversal order.
    Returns: None
    """
    ...

  def insert(index, item):
    """
    Insert at the given position and shift subsequent elements to make room.
    Returns: None
    """
    ...

  def pop(index = -1):
    """
    Remove the last item. Check for an empty sequence first.
    Returns: value
    """
    ...

  def remove(item):
    """
    Remove the first matching item. Missing values cause an evaluation error.
    Returns: None
    """
    ...

  def clear():
    """
    Discard all elements while retaining the collection itself.
    Returns: None
    """
    ...

  def index(item):
    """
    Search for a matching element. Check membership first if absence is expected.
    Returns: int
    """
    ...
)
