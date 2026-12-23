def len(x):
  """
  Return the number of elements. The final valid zero-based index of a nonempty sequence is one less than its length.
  Returns: int
  """
  ...

def str(x):
  """
  Convert the object into display text.
  Returns: string
  """
  ...

def repr(x):
  """
  Return the quoted representation used in debugging output.
  Returns: string
  """
  ...

def type(x):
  """
  Return the type name as a string for use in diagnostics.
  Returns: string
  """
  ...

def fail(msg, attr = None):
  """
  Abort evaluation with a diagnostic describing the invalid input.
  Returns: None
  """
  ...

def print(*args, sep = " "):
  """
  Write the supplied values to the output stream. Use a formatter to control numeric precision or alignment.
  Returns: None
  """
  ...

def range(start, stop, step = 1):
  """
  Generate a sequence of integers from the requested bounds.
  Returns: range
  """
  ...

def enumerate(list, start = 0):
  """
  Yield index and value pairs in input order.
  Returns: list
  """
  ...

def sorted(iterable, key = None, reverse = False):
  """
  Build an ordered list. Supply a key function to compare derived values.
  Returns: list
  """
  ...

def zip(*args):
  """
  Group corresponding elements into tuples. Stop at the shortest input.
  Returns: list
  """
  ...

def all(iterable):
  """
  Test a predicate across the collection, stopping as soon as the answer is known.
  Returns: bool
  """
  ...

def any(iterable):
  """
  Test a predicate across the collection, stopping as soon as the answer is known.
  Returns: bool
  """
  ...

def dict(pairs = [], **kwargs):
  """
  Store values by key. Check membership first when an absent key needs different handling from a stored empty value.
  Returns: dict
  """
  ...

def list(iterable = []):
  """
  Ordered sequence of values. Check for an empty list before taking its first element.
  Returns: list
  """
  ...

def tuple(iterable = []):
  """
  Collect an iterable into an immutable sequence.
  Returns: tuple
  """
  ...

def int(x, base = 10):
  """
  Convert the supplied value to an integer. Check malformed input before using the result.
  Returns: int
  """
  ...

def bool(x = False):
  """
  Convert a value using its truth value in a condition. Empty collections and zero are false.
  Returns: bool
  """
  ...

def getattr(x, name, default):
  """
  Read an attribute by name. Supply a default to handle missing attributes.
  Returns: object
  """
  ...

def hasattr(x, name):
  """
  Check whether the value provides a named attribute.
  Returns: bool
  """
  ...

def dir(x):
  """
  Return the names of available attributes. Use `getattr` to read one by name.
  Returns: list
  """
  ...

def hash(value):
  """
  Compute the hash of a string for use in deterministic calculations.
  Returns: int
  """
  ...

def max(*args):
  """
  Select the largest of the supplied values.
  Returns: value
  """
  ...

def min(*args):
  """
  Select the smallest of the supplied values.
  Returns: value
  """
  ...

def reversed(sequence):
  """
  Build a list in reverse iteration order.
  Returns: list
  """
  ...
