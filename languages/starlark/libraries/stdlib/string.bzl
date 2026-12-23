string = struct(
  """Text value. Use the library’s comparison and slicing operations when working with substrings."""
  ...

  def split(sep = None, maxsplit = -1):
    """
    Separate text into parts at matching delimiters.
    Returns: list
    """
    ...

  def join(elements):
    """
    Combine the supplied elements using a separator.
    Returns: string
    """
    ...

  def lower():
    """
    Change the case of ASCII letters, preserving the original string.
    Returns: string
    """
    ...

  def upper():
    """
    Change the case of ASCII letters, preserving the original string.
    Returns: string
    """
    ...

  def replace(old, new, count = -1):
    """
    Replace matching occurrences in the text. Save the result to keep the changed string.
    Returns: string
    """
    ...

  def startswith(prefix):
    """
    Check whether the text begins with the given prefix.
    Returns: bool
    """
    ...

  def endswith(suffix):
    """
    Check whether the text ends with the given suffix.
    Returns: bool
    """
    ...

  def strip(chars = None):
    """
    Trim whitespace from both ends of the text.
    Returns: string
    """
    ...
)
