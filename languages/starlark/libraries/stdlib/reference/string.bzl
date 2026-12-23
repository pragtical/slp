string = struct(
  """Built-in operations on Starlark `string` values."""
  ...

  def capitalize():
    """
    `S.capitalize()` returns a copy of string S, where the first character (if any) is converted to uppercase; all other characters are converted to lowercase.
    `"hello, world!".capitalize()`
    """
    ...

  def count(sub, start, end):
    """
    `S.count(sub[, start[, end]])` returns the number of occurrences of `sub` within the string S, or, if the optional substring indices `start` and `end` are provided, within the designated substring of S. They are interpreted according to Starlark's [indexing conventions](#indexing).
    `"hello, world!".count("o")`
    """
    ...

  def elems():
    """
    `S.elems()` returns an opaque iterable value containing successive 1-element substrings of S. Its type is `"string.elems"`, and its string representation is of the form `"...".elems()`.
    `"Hello, 123".elems()`
    """
    ...

  def find(sub, start, end):
    """
    `S.find(sub[, start[, end]])` returns the index of the first occurrence of the substring `sub` within S.
    `"bonbon".find("on")`
    """
    ...

  def format(*args, **kwargs):
    """
    `S.format(*args, **kwargs)` returns a version of the format string S in which bracketed portions `{...}` are replaced by arguments from `args` and `kwargs`.
    `"a{x}b{y}c{}".format(1, x=2, y=3)`
    """
    ...

  def index(sub, start, end):
    """
    `S.index(sub[, start[, end]])` returns the index of the first occurrence of the substring `sub` within S, like `S.find`, except that if the substring is not found, the operation fails.
    `"bonbon".index("on")`
    """
    ...

  def isalnum():
    """
    `S.isalnum()` reports whether the string S is non-empty and consists only Unicode letters and digits.
    `"base64".isalnum()`
    """
    ...

  def isalpha():
    """
    `S.isalpha()` reports whether the string S is non-empty and consists only of Unicode letters.
    `"ABC".isalpha()`
    """
    ...

  def isdigit():
    """
    `S.isdigit()` reports whether the string S is non-empty and consists only of Unicode digits.
    `"123".isdigit()`
    """
    ...

  def islower():
    """
    `S.islower()` reports whether the string S contains at least one cased Unicode letter, and all such letters are lowercase.
    `"hello, world".islower()`
    """
    ...

  def isspace():
    """
    `S.isspace()` reports whether the string S is non-empty and consists only of Unicode spaces.
    `"    ".isspace()`
    """
    ...

  def istitle():
    """
    `S.istitle()` reports whether the string S contains at least one cased Unicode letter, and all such letters that begin a word are in title case.
    `"Hello, World!".istitle()`
    """
    ...

  def isupper():
    """
    `S.isupper()` reports whether the string S contains at least one cased Unicode letter, and all such letters are uppercase.
    `"HAL-9000".isupper()`
    """
    ...

  def lstrip(cutset=None):
    """
    `S.lstrip([cutset])` returns a copy of the string S with leading whitespace removed.
    `"\n hello  ".lstrip()`
    """
    ...

  def partition(x):
    """
    `S.partition(x)` splits string S into three parts and returns them as a tuple: the portion before the first occurrence of string `x`, `x` itself, and the portion following it. If S does not contain `x`, `partition` returns `(S, "", "")`.
    `"one/two/three".partition("/")`
    """
    ...

  def removeprefix(x):
    """
    `S.removeprefix(x)` removes the prefix `x` from the string S at most once, and returns the rest of the string. If the prefix string is not found then it returns the original string.
    `"banana".removeprefix("ban")`
    """
    ...

  def removesuffix(x):
    """
    `S.removesuffix(x)` removes the suffix `x` from the string S at most once, and returns the rest of the string. If the suffix string is not found then it returns the original string.
    `"banana".removesuffix("ana")`
    """
    ...

  def rfind(sub, start, end):
    """
    `S.rfind(sub[, start[, end]])` returns the index of the substring `sub` within S, like `S.find`, except that `rfind` returns the index of the substring's _last_ occurrence.
    `"bonbon".rfind("on")`
    """
    ...

  def rindex(sub, start, end):
    """
    `S.rindex(sub[, start[, end]])` returns the index of the substring `sub` within S, like `S.index`, except that `rindex` returns the index of the substring's _last_ occurrence.
    `"bonbon".rindex("on")`
    """
    ...

  def rpartition(x):
    """
    `S.rpartition(x)` is like `partition`, but splits `S` at the last occurrence of `x`.
    `"one/two/three".rpartition("/")`
    """
    ...

  def rsplit(sep=None, maxsplit=-1):
    """
    `S.rsplit([sep[, maxsplit]])` splits a string into substrings like `S.split`, except that when a maximum number of splits is specified, `rsplit` chooses the rightmost splits.
    `"banana".rsplit("n")`
    """
    ...

  def rstrip(cutset=None):
    """
    `S.rstrip([cutset])` returns a copy of the string S with trailing whitespace removed.
    `"  hello\r ".rstrip()`
    """
    ...

  def splitlines(keepends=False):
    """
    `S.splitlines([keepends])` returns a list whose elements are the successive lines of S, that is, the strings formed by splitting S at line terminators (currently assumed to be `\n`, `\r` and `\r\n`, regardless of platform).
    `"A\nB\rC\r\nD".splitlines()`
    """
    ...

  def title():
    """
    `S.title()` returns a copy of the string S with letters converted to titlecase.
    `"hElLo, WoRlD!".title()`
    """
    ...

)
