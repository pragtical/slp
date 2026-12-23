"""
Heap queue algorithm (a.k.a. priority queue).
"""

def merge(*iterables: Iterable[_S], key: Callable[[_S], SupportsRichComparison], reverse: bool=False) -> Generator[_S]:
  """
  Merge multiple sorted inputs into a single sorted output.
  """
  ...

def merge(*iterables: Iterable[_T], key: None=None, reverse: bool=False) -> Generator[_T]:
  """
  Merge multiple sorted inputs into a single sorted output.
  """
  ...

def nlargest(n: int, iterable: Iterable[_S], key: Callable[[_S], SupportsRichComparison]) -> list[_S]:
  """
  Find the n largest elements in a dataset.
  """
  ...

def nlargest(n: int, iterable: Iterable[_T], key: None=None) -> list[_T]:
  """
  Find the n largest elements in a dataset.
  """
  ...

def nsmallest(n: int, iterable: Iterable[_S], key: Callable[[_S], SupportsRichComparison]) -> list[_S]:
  """
  Find the n smallest elements in a dataset.
  """
  ...

def nsmallest(n: int, iterable: Iterable[_T], key: None=None) -> list[_T]:
  """
  Find the n smallest elements in a dataset.
  """
  ...

def heapify(heap: list[_T], /) -> None:
  """
  Transform list *x* into a min-heap, in-place, in linear time.
  """
  ...

def heappop(heap: list[_T], /) -> _T:
  """
  Pop and return the smallest item from the *heap*, maintaining the min-heap invariant.  If the heap is empty, `IndexError` is raised.  To access the smallest item without popping it, use `heap[0]`.
  """
  ...

def heappush(heap: list[_T], item: _T, /) -> None:
  """
  Push the value *item* onto the *heap*, maintaining the min-heap invariant.
  """
  ...

def heappushpop(heap: list[_T], item: _T, /) -> _T:
  """
  Push *item* on the heap, then pop and return the smallest item from the *heap*.  The combined action runs more efficiently than `heappush` followed by a separate call to `heappop`.
  """
  ...

def heapreplace(heap: list[_T], item: _T, /) -> _T:
  """
  Pop and return the smallest item from the *heap*, and also push the new *item*. The heap size doesn't change. If the heap is empty, `IndexError` is raised.
  """
  ...

def heapify_max(heap: list[_T], /) -> None:
  """
  Transform list *x* into a max-heap, in-place, in linear time.
  """
  ...

def heappop_max(heap: list[_T], /) -> _T:
  """
  Pop and return the largest item from the max-heap *heap*, maintaining the max-heap invariant.  If the max-heap is empty, `IndexError` is raised. To access the largest item without popping it, use `maxheap[0]`.
  """
  ...

def heappush_max(heap: list[_T], item: _T, /) -> None:
  """
  Push the value *item* onto the max-heap *heap*, maintaining the max-heap invariant.
  """
  ...

def heappushpop_max(heap: list[_T], item: _T, /) -> _T:
  """
  Push *item* on the max-heap *heap*, then pop and return the largest item from *heap*. The combined action runs more efficiently than `heappush_max` followed by a separate call to `heappop_max`.
  """
  ...

def heapreplace_max(heap: list[_T], item: _T, /) -> _T:
  """
  Pop and return the largest item from the max-heap *heap* and also push the new *item*. The max-heap size doesn't change. If the max-heap is empty,
  """
  ...
