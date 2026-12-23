"""
Functionality to operate with graph-like structures.
"""

class TopologicalSorter:
  """
  Provides functionality to topologically sort a graph of hashable nodes
  """

  def add(self, node: _T, *predecessors: _T) -> None:
    """
    Add a new node and its predecessors to the graph.
    """
    ...

  def prepare(self) -> None:
    """
    Mark the graph as finished and check for cycles in the graph.
    """
    ...

  def is_active(self) -> bool:
    """
    Return ``True`` if more progress can be made and ``False`` otherwise.
    """
    ...

  def done(self, *nodes: _T) -> None:
    """
    Marks a set of nodes returned by "get_ready" as processed.
    """
    ...

  def get_ready(self) -> tuple[_T, ...]:
    """
    Return a tuple of all the nodes that are ready.
    """
    ...

  def static_order(self) -> Iterable[_T]:
    """
    Returns an iterable of nodes in a topological order.
    """
    ...

class CycleError(ValueError):
  """
  Subclass of ValueError raised by TopologicalSorter.prepare if cycles exist in the working graph.
  """
