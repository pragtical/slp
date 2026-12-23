"""
Functional tools for creating and using iterators.
"""

class count:
  """
  Return a count object whose .__next__() method returns consecutive values.
  """

class cycle:
  """
  Return elements from the iterable until it is exhausted. Then repeat the sequence indefinitely.
  """

class repeat:
  """
  Make an iterator that returns *object* over and over again. Runs indefinitely unless the *times* argument is specified.
  """

class accumulate:
  """
  Return series of accumulated sums (or other binary function results).
  """

class chain:
  """
  Return a chain object whose .__next__() method returns elements from the first iterable until it is exhausted, then elements from the next iterable, until all of the iterables are exhausted.
  """

  def from_iterable(self, iterable: Iterable[Iterable[_S]], /) -> chain[_S]:
    """
    Alternative chain() constructor taking a single iterable argument that evaluates lazily.
    """
    ...

class compress:
  """
  Return data elements corresponding to true selector elements.
  """

class dropwhile:
  """
  Drop items from the iterable while predicate(item) is true.
  """

class filterfalse:
  """
  Return those items of iterable for which function(item) is false.
  """

class groupby:
  """
  make an iterator that returns consecutive keys and groups from the iterable
  """

class islice:
  """
  Return an iterator whose next() method returns selected values from an iterable. If start is specified, will skip all preceding elements; otherwise, start defaults to zero. Step defaults to one. If specified as another value, step determines how many values are skipped between successive calls. Works like a slice() on a list but returns an iterator.
  """

class starmap:
  """
  Return an iterator whose values are returned from the function evaluated with an argument tuple taken from the given sequence.
  """

class takewhile:
  """
  Return successive entries from an iterable as long as the predicate evaluates to true for each entry.
  """

def tee(iterable: Iterable[_T], n: int=2, /) -> tuple[Iterator[_T], ...]:
  """
  Returns a tuple of n independent iterators.
  """
  ...

class zip_longest:
  """
  Return a zip_longest object whose .__next__() method returns a tuple where the i-th element comes from the i-th iterable argument. The .__next__() method continues until the longest iterable in the argument sequence is exhausted and then it raises StopIteration. When the shorter iterables are exhausted, the fillvalue is substituted in their place. The fillvalue defaults to None or can be specified by a keyword argument.
  """

class product:
  """
  Cartesian product of input iterables. Equivalent to nested for-loops.
  """

class permutations:
  """
  Return successive r-length permutations of elements in the iterable.
  """

class combinations:
  """
  Return successive r-length combinations of elements in the iterable.
  """

class combinations_with_replacement:
  """
  Return successive r-length combinations of elements in the iterable allowing individual elements to have successive repeats.
  """

class pairwise:
  """
  Return an iterator of overlapping pairs taken from the input iterator.
  """

class batched:
  """
  Batch data into tuples of length n. The last batch may be shorter than n.
  """
