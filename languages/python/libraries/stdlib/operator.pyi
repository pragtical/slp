"""
Operator interface.
"""

class attrgetter:
  """
  Return a callable object that fetches the given attribute(s) from its operand. After f = attrgetter('name'), the call f(r) returns r.name. After g = attrgetter('name', 'date'), the call g(r) returns (r.name, r.date). After h = attrgetter('name.first', 'name.last'), the call h(r) returns (r.name.first, r.name.last).
  """

class itemgetter:
  """
  Return a callable object that fetches the given item(s) from its operand. After f = itemgetter(2), the call f(r) returns r[2]. After g = itemgetter(2, 5, 3), the call g(r) returns (r[2], r[5], r[3])
  """

class methodcaller:
  """
  Return a callable object that calls the given method on its operand. After f = methodcaller('name'), the call f(r) returns r.name(). After g = methodcaller('name', 'date', foo=1), the call g(r) returns r.name('date', foo=1).
  """

def abs(a: SupportsAbs[_T], /) -> _T:
  """
  Return the absolute value of *obj*.
  """
  ...

def add(a: SupportsAdd[_T_contra, _T_co], b: _T_contra, /) -> _T_co:
  """
  Return `a + b`, for *a* and *b* numbers.
  """
  ...

def add(a: _T_contra, b: SupportsRAdd[_T_contra, _T_co], /) -> _T_co:
  """
  Return `a + b`, for *a* and *b* numbers.
  """
  ...

def and_(a, b, /) -> Any:
  """
  Return `a & b`.
  """
  ...

def concat(a: Sequence[_T], b: Sequence[_T], /) -> Sequence[_T]:
  """
  Return `a + b` for *a* and *b* sequences.
  """
  ...

def contains(a: Container[object], b: object, /) -> bool:
  """
  Return the outcome of the test `b in a`. Note the reversed operands.
  """
  ...

def countOf(a: Iterable[object], b: object, /) -> int:
  """
  Return the number of occurrences of *b* in *a*.
  """
  ...

def delitem(a: MutableSequence[Any], b: int, /) -> None:
  """
  Remove the value of *a* at index *b*.
  """
  ...

def delitem(a: MutableSequence[Any], b: slice[int | None], /) -> None:
  """
  Remove the value of *a* at index *b*.
  """
  ...

def delitem(a: MutableMapping[_K, Any], b: _K, /) -> None:
  """
  Remove the value of *a* at index *b*.
  """
  ...

def eq(a: object, b: object, /) -> Any:
  """
  Call `operator.eq(a, b)`. The annotated result is `Any`.
  """
  ...

def floordiv(a, b, /) -> Any:
  """
  Return `a // b`.
  """
  ...

def ge(a: _SupportsComparison, b: _SupportsComparison, /) -> Any:
  """
  Call `operator.ge(a, b)`. The annotated result is `Any`.
  """
  ...

def getitem(a: Sequence[_T], b: slice[int | None], /) -> Sequence[_T]:
  """
  Return the value of *a* at index *b*.
  """
  ...

def getitem(a: SupportsGetItem[_K, _V], b: _K, /) -> _V:
  """
  Return the value of *a* at index *b*.
  """
  ...

def gt(a: _SupportsComparison, b: _SupportsComparison, /) -> Any:
  """
  Call `operator.gt(a, b)`. The annotated result is `Any`.
  """
  ...

def iadd(a, b, /) -> Any:
  """
  `a = iadd(a, b)` is equivalent to `a += b`.
  """
  ...

def iand(a, b, /) -> Any:
  """
  `a = iand(a, b)` is equivalent to `a &= b`.
  """
  ...

def iconcat(a, b, /) -> Any:
  """
  `a = iconcat(a, b)` is equivalent to `a += b` for *a* and *b* sequences.
  """
  ...

def ifloordiv(a, b, /) -> Any:
  """
  `a = ifloordiv(a, b)` is equivalent to `a //= b`.
  """
  ...

def ilshift(a, b, /) -> Any:
  """
  `a = ilshift(a, b)` is equivalent to `a <<= b`.
  """
  ...

def imatmul(a, b, /) -> Any:
  """
  `a = imatmul(a, b)` is equivalent to `a @= b`.
  """
  ...

def imod(a, b, /) -> Any:
  """
  `a = imod(a, b)` is equivalent to `a %= b`.
  """
  ...

def imul(a, b, /) -> Any:
  """
  `a = imul(a, b)` is equivalent to `a *= b`.
  """
  ...

def index(a: SupportsIndex, /) -> int:
  """
  Return *a* converted to an integer.  Equivalent to `a.__index__()`.
  """
  ...

def indexOf(a: Iterable[_T], b: _T, /) -> int:
  """
  Return the index of the first of occurrence of *b* in *a*.
  """
  ...

def inv(a: _SupportsInversion[_T_co], /) -> _T_co:
  """
  Call `operator.inv(a)`. The annotated result is `_T_co`.
  """
  ...

def invert(a: _SupportsInversion[_T_co], /) -> _T_co:
  """
  Call `operator.invert(a)`. The annotated result is `_T_co`.
  """
  ...

def ior(a, b, /) -> Any:
  """
  `a = ior(a, b)` is equivalent to `a |= b`.
  """
  ...

def ipow(a, b, /) -> Any:
  """
  `a = ipow(a, b)` is equivalent to `a **= b`.
  """
  ...

def irshift(a, b, /) -> Any:
  """
  `a = irshift(a, b)` is equivalent to `a >>= b`.
  """
  ...

def is_(a: object, b: object, /) -> bool:
  """
  Return `a is b`.  Tests object identity.
  """
  ...

def is_not(a: object, b: object, /) -> bool:
  """
  Return `a is not b`.  Tests object identity.
  """
  ...

def isub(a, b, /) -> Any:
  """
  `a = isub(a, b)` is equivalent to `a -= b`.
  """
  ...

def itruediv(a, b, /) -> Any:
  """
  `a = itruediv(a, b)` is equivalent to `a /= b`.
  """
  ...

def ixor(a, b, /) -> Any:
  """
  `a = ixor(a, b)` is equivalent to `a ^= b`.
  """
  ...

def le(a: _SupportsComparison, b: _SupportsComparison, /) -> Any:
  """
  Call `operator.le(a, b)`. The annotated result is `Any`.
  """
  ...

def length_hint(obj: object, default: int=0, /) -> int:
  """
  Return an estimated length for the object *obj*. First try to return its actual length, then an estimate using `object.__length_hint__`, and finally return the default value.
  """
  ...

def lshift(a, b, /) -> Any:
  """
  Return `a << b`.
  """
  ...

def lt(a: _SupportsComparison, b: _SupportsComparison, /) -> Any:
  """
  Call `operator.lt(a, b)`. The annotated result is `Any`.
  """
  ...

def matmul(a, b, /) -> Any:
  """
  Return `a @ b`.
  """
  ...

def mod(a: SupportsMod[_T_contra, _T_co], b: _T_contra, /) -> _T_co:
  """
  Return `a % b`.
  """
  ...

def mod(a: _T_contra, b: SupportsRMod[_T_contra, _T_co], /) -> _T_co:
  """
  Return `a % b`.
  """
  ...

def mul(a: SupportsMul[_T_contra, _T_co], b: _T_contra, /) -> _T_co:
  """
  Return `a * b`.
  """
  ...

def mul(a: _T_contra, b: SupportsRMul[_T_contra, _T_co], /) -> _T_co:
  """
  Return `a * b`.
  """
  ...

def ne(a: object, b: object, /) -> Any:
  """
  Call `operator.ne(a, b)`. The annotated result is `Any`.
  """
  ...

def neg(a: _SupportsNeg[_T_co], /) -> _T_co:
  """
  Return *obj* negated (`-obj`).
  """
  ...

def not_(a: object, /) -> bool:
  """
  Return the outcome of `not` *obj*.  (Note that there is no
  """
  ...

def or_(a, b, /) -> Any:
  """
  Return `a | b`.
  """
  ...

def pos(a: _SupportsPos[_T_co], /) -> _T_co:
  """
  Call `operator.pos(a)`. The annotated result is `_T_co`.
  """
  ...

def pow(a, b, /) -> Any:
  """
  Return `a ** b`.
  """
  ...

def rshift(a, b, /) -> Any:
  """
  Return `a >> b`.
  """
  ...

def setitem(a: MutableSequence[_T], b: int, c: _T, /) -> None:
  """
  Set the value of *a* at index *b* to *c*.
  """
  ...

def setitem(a: MutableSequence[_T], b: slice[int | None], c: Sequence[_T], /) -> None:
  """
  Set the value of *a* at index *b* to *c*.
  """
  ...

def setitem(a: MutableMapping[_K, _V], b: _K, c: _V, /) -> None:
  """
  Set the value of *a* at index *b* to *c*.
  """
  ...

def sub(a: SupportsSub[_T_contra, _T_co], b: _T_contra, /) -> _T_co:
  """
  Return `a - b`.
  """
  ...

def sub(a: _T_contra, b: SupportsRSub[_T_contra, _T_co], /) -> _T_co:
  """
  Return `a - b`.
  """
  ...

def truediv(a, b, /) -> Any:
  """
  Return `a / b` where 2/3 is .66 rather than 0.  This is also known as "true" division.
  """
  ...

def truth(a: object, /) -> bool:
  """
  Return `True` if *obj* is true, and `False` otherwise.  This is equivalent to using the `bool` constructor.
  """
  ...

def xor(a, b, /) -> Any:
  """
  Return `a ^ b`.
  """
  ...

def call(obj: Callable[_P, _R], /, *args: _P.args, **kwargs: _P.kwargs) -> _R:
  """
  Return `obj(*args, **kwargs)`.
  """
  ...

def is_none(a: object, /) -> TypeIs[None]:
  """
  Return `a is None`.  Tests object identity.
  """
  ...

def is_not_none(a: _T | None, /) -> TypeIs[_T]:
  """
  Return `a is not None`.  Tests object identity.
  """
  ...
