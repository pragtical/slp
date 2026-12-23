"""
Array bisection algorithms for binary searching.
"""

bisect: bisect_right
"""
Declared as `bisect = bisect_right`.
"""

insort: insort_right
"""
Declared as `insort = insort_right`.
"""

def bisect_left(a: SupportsLenAndGetItem[SupportsRichComparisonT], x: SupportsRichComparisonT, lo: int=0, hi: int | None=None, *, key: None=None) -> int:
  """
  Locate the insertion point for *x* in *a* to maintain sorted order. The parameters *lo* and *hi* may be used to specify a subset of the list which should be considered; by default the entire list is used.  If *x* is already present in *a*, the insertion point will be before (to the left of) any existing entries.  The return value is suitable for use as the first parameter to `list.insert()` assuming that *a* is already sorted.
  """
  ...

def bisect_left(a: SupportsGetItem[int, SupportsRichComparisonT], x: SupportsRichComparisonT, lo: int, hi: int, *, key: None=None) -> int:
  """
  Locate the insertion point for *x* in *a* to maintain sorted order. The parameters *lo* and *hi* may be used to specify a subset of the list which should be considered; by default the entire list is used.  If *x* is already present in *a*, the insertion point will be before (to the left of) any existing entries.  The return value is suitable for use as the first parameter to `list.insert()` assuming that *a* is already sorted.
  """
  ...

def bisect_left(a: SupportsGetItem[int, SupportsRichComparisonT], x: SupportsRichComparisonT, lo: int=0, *, hi: int, key: None=None) -> int:
  """
  Locate the insertion point for *x* in *a* to maintain sorted order. The parameters *lo* and *hi* may be used to specify a subset of the list which should be considered; by default the entire list is used.  If *x* is already present in *a*, the insertion point will be before (to the left of) any existing entries.  The return value is suitable for use as the first parameter to `list.insert()` assuming that *a* is already sorted.
  """
  ...

def bisect_left(a: SupportsLenAndGetItem[_T], x: SupportsRichComparisonT, lo: int=0, hi: int | None=None, *, key: Callable[[_T], SupportsRichComparisonT]) -> int:
  """
  Locate the insertion point for *x* in *a* to maintain sorted order. The parameters *lo* and *hi* may be used to specify a subset of the list which should be considered; by default the entire list is used.  If *x* is already present in *a*, the insertion point will be before (to the left of) any existing entries.  The return value is suitable for use as the first parameter to `list.insert()` assuming that *a* is already sorted.
  """
  ...

def bisect_left(a: SupportsGetItem[int, _T], x: SupportsRichComparisonT, lo: int, hi: int, *, key: Callable[[_T], SupportsRichComparisonT]) -> int:
  """
  Locate the insertion point for *x* in *a* to maintain sorted order. The parameters *lo* and *hi* may be used to specify a subset of the list which should be considered; by default the entire list is used.  If *x* is already present in *a*, the insertion point will be before (to the left of) any existing entries.  The return value is suitable for use as the first parameter to `list.insert()` assuming that *a* is already sorted.
  """
  ...

def bisect_left(a: SupportsGetItem[int, _T], x: SupportsRichComparisonT, lo: int=0, *, hi: int, key: Callable[[_T], SupportsRichComparisonT]) -> int:
  """
  Locate the insertion point for *x* in *a* to maintain sorted order. The parameters *lo* and *hi* may be used to specify a subset of the list which should be considered; by default the entire list is used.  If *x* is already present in *a*, the insertion point will be before (to the left of) any existing entries.  The return value is suitable for use as the first parameter to `list.insert()` assuming that *a* is already sorted.
  """
  ...

def bisect_right(a: SupportsLenAndGetItem[SupportsRichComparisonT], x: SupportsRichComparisonT, lo: int=0, hi: int | None=None, *, key: None=None) -> int:
  """
  Similar to `bisect.bisect_left`, but returns an insertion point which comes after (to the right of) any existing entries of *x* in *a*.
  """
  ...

def bisect_right(a: SupportsGetItem[int, SupportsRichComparisonT], x: SupportsRichComparisonT, lo: int, hi: int, *, key: None=None) -> int:
  """
  Similar to `bisect.bisect_left`, but returns an insertion point which comes after (to the right of) any existing entries of *x* in *a*.
  """
  ...

def bisect_right(a: SupportsGetItem[int, SupportsRichComparisonT], x: SupportsRichComparisonT, lo: int=0, *, hi: int, key: None=None) -> int:
  """
  Similar to `bisect.bisect_left`, but returns an insertion point which comes after (to the right of) any existing entries of *x* in *a*.
  """
  ...

def bisect_right(a: SupportsLenAndGetItem[_T], x: SupportsRichComparisonT, lo: int=0, hi: int | None=None, *, key: Callable[[_T], SupportsRichComparisonT]) -> int:
  """
  Similar to `bisect.bisect_left`, but returns an insertion point which comes after (to the right of) any existing entries of *x* in *a*.
  """
  ...

def bisect_right(a: SupportsGetItem[int, _T], x: SupportsRichComparisonT, lo: int, hi: int, *, key: Callable[[_T], SupportsRichComparisonT]) -> int:
  """
  Similar to `bisect.bisect_left`, but returns an insertion point which comes after (to the right of) any existing entries of *x* in *a*.
  """
  ...

def bisect_right(a: SupportsGetItem[int, _T], x: SupportsRichComparisonT, lo: int=0, *, hi: int, key: Callable[[_T], SupportsRichComparisonT]) -> int:
  """
  Similar to `bisect.bisect_left`, but returns an insertion point which comes after (to the right of) any existing entries of *x* in *a*.
  """
  ...

def insort_left(a: MutableSequence[SupportsRichComparisonT], x: SupportsRichComparisonT, lo: int=0, hi: int | None=None, *, key: None=None) -> None:
  """
  Insert *x* in *a* in sorted order.
  """
  ...

def insort_left(a: MutableSequence[_T], x: _T, lo: int=0, hi: int | None=None, *, key: Callable[[_T], SupportsRichComparisonT]) -> None:
  """
  Insert *x* in *a* in sorted order.
  """
  ...

def insort_right(a: MutableSequence[SupportsRichComparisonT], x: SupportsRichComparisonT, lo: int=0, hi: int | None=None, *, key: None=None) -> None:
  """
  Similar to `bisect.insort_left`, but inserting *x* in *a* after any existing entries of *x*.
  """
  ...

def insort_right(a: MutableSequence[_T], x: _T, lo: int=0, hi: int | None=None, *, key: Callable[[_T], SupportsRichComparisonT]) -> None:
  """
  Similar to `bisect.insort_left`, but inserting *x* in *a* after any existing entries of *x*.
  """
  ...
