"""
Import `xxlimited` for xxlimited support. Its public interface includes `Str`, `Xxo`, `foo` and `new`.
"""

class Str(str):
  """
  Extends `str` for string. Refer to it as `xxlimited.Str` in annotations and type checks.
  """

class Xxo:
  """
  Represents xxo in `xxlimited`. Returned by `xxlimited.new()`.
  """

  def demo(self) -> None:
    """
    Demo using `Xxo`. Use `xxlimited.Xxo.demo` from `xxlimited`.
    """
    ...

  x_exports: int
  """
  Read `value.x_exports` on a `Xxo` instance. The annotated type is `int`.
  """

def foo(i: int, j: int, /) -> Any:
  """
  Foo using `xxlimited`. Use `xxlimited.foo` from `xxlimited`.
  """
  ...

def new() -> Xxo:
  """
  New using `xxlimited`. The result is returned as `Xxo`.
  """
  ...

class Error(Exception):
  """
  Reports error conditions in `xxlimited`. Catch it as `Exception` to handle related failures together.
  """
