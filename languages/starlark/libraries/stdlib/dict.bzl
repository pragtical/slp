dict = struct(
  """Store values by key. Check membership first when an absent key needs different handling from a stored empty value."""
  ...

  def keys():
    """
    Enumerate dictionary keys or values. Iterate over entries when both halves of each pair are needed.
    Returns: list
    """
    ...

  def values():
    """
    Enumerate dictionary keys or values. Iterate over entries when both halves of each pair are needed.
    Returns: list
    """
    ...

  def items():
    """
    Return the key and value pairs of the dictionary.
    Returns: list
    """
    ...

  def get(key, default = None):
    """
    Retrieve a value by key. Supply a fallback when missing keys are expected.
    Returns: value
    """
    ...

  def update(pairs = [], **kwargs):
    """
    Merge entries into this dictionary, overwriting earlier values for repeated keys.
    Returns: None
    """
    ...

  def pop(key, default):
    """
    Remove the last item. Check for an empty sequence first.
    Returns: value
    """
    ...
)
