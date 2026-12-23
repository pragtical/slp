"""
Redo the builtin repr() (representation) but with limits on most sizes.
"""

def recursive_repr(fillvalue: str='...') -> Callable[[_ReprFunc], _ReprFunc]:
  """
  Decorator to make a repr function return fillvalue for a recursive call
  """
  ...

class Repr:
  """
  Class which provides formatting services useful in implementing functions similar to the built-in `repr`; size limits for  different object types are added to avoid the generation of representations which are excessively long.
  """

  maxlevel: int
  """
  Depth limit on the creation of recursive representations.  The default is `6`.
  """

  maxdict: int
  """
  Limits on the number of entries represented for the named object type.  The default is `4` for `maxdict`, `5` for `maxarray`, and  `6` for the others.
  """

  maxlist: int
  """
  Read `value.maxlist` on a `Repr` instance. The annotated type is `int`.
  """

  maxtuple: int
  """
  Read `value.maxtuple` on a `Repr` instance. The annotated type is `int`.
  """

  maxset: int
  """
  Read `value.maxset` on a `Repr` instance. The annotated type is `int`.
  """

  maxfrozenset: int
  """
  Read `value.maxfrozenset` on a `Repr` instance. The annotated type is `int`.
  """

  maxdeque: int
  """
  Read `value.maxdeque` on a `Repr` instance. The annotated type is `int`.
  """

  maxarray: int
  """
  Read `value.maxarray` on a `Repr` instance. The annotated type is `int`.
  """

  maxlong: int
  """
  Maximum number of characters in the representation for an integer.  Digits are dropped from the middle.  The default is `40`.
  """

  maxstring: int
  """
  Limit on the number of characters in the representation of the string.  Note that the "normal" representation of the string is used as the character source: if escape sequences are needed in the representation, these may be mangled when the representation is shortened.  The default is `30`.
  """

  maxother: int
  """
  This limit is used to control the size of object types for which no specific formatting method is available on the `Repr` object. It is applied in a similar manner as `maxstring`.  The default is `20`.
  """

  fillvalue: str
  """
  This string is displayed for recursive references. It defaults to `...`.
  """

  indent: str | int | None
  """
  Read `value.indent` on a `Repr` instance. Handle `None` before using the value.
  """

  def repr(self, x: Any) -> str:
    """
    The equivalent to the built-in `repr` that uses the formatting imposed by the instance.
    """
    ...

  def repr1(self, x: Any, level: int) -> str:
    """
    Recursive implementation used by `.repr`.  This uses the type of *obj* to determine which formatting method to call, passing it *obj* and *level*.  The type-specific methods should call `repr1` to perform recursive formatting, with `level - 1` for the value of *level* in the recursive  call.
    """
    ...

  def repr_tuple(self, x: tuple[Any, ...], level: int) -> str:
    """
    Returns `self._repr_iterable(x, level, '(', ')', self.maxtuple, ',')`.
    """
    ...

  def repr_list(self, x: list[Any], level: int) -> str:
    """
    Returns `self._repr_iterable(x, level, '[', ']', self.maxlist)`.
    """
    ...

  def repr_array(self, x: array[Any], level: int) -> str:
    """
    Format array values for display while respecting the representation’s maximum depth and length.
    """
    ...

  def repr_set(self, x: set[Any], level: int) -> str:
    """
    Format set values for display while respecting the representation’s maximum depth and length.
    """
    ...

  def repr_frozenset(self, x: frozenset[Any], level: int) -> str:
    """
    Format frozenset values for display while respecting the representation’s maximum depth and length.
    """
    ...

  def repr_deque(self, x: deque[Any], level: int) -> str:
    """
    Returns `self._repr_iterable(x, level, 'deque([', '])', self.maxdeque)`.
    """
    ...

  def repr_dict(self, x: dict[Any, Any], level: int) -> str:
    """
    Format dict values for display while respecting the representation’s maximum depth and length.
    """
    ...

  def repr_str(self, x: str, level: int) -> str:
    """
    Format str values for display while respecting the representation’s maximum depth and length.
    """
    ...

  def repr_int(self, x: int, level: int) -> str:
    """
    Format int values for display while respecting the representation’s maximum depth and length.
    """
    ...

  def repr_instance(self, x: Any, level: int) -> str:
    """
    Format instance values for display while respecting the representation’s maximum depth and length.
    """
    ...

aRepr: Repr
"""
This is an instance of `Repr` which is used to provide the
"""

def repr(x: object) -> str:
  """
  This is the `Repr.repr` method of `aRepr`.  It returns a string similar to that returned by the built-in function of the same name, but with limits on most sizes.
  """
  ...
