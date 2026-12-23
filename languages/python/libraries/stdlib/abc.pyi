"""
Abstract Base Classes (ABCs) according to PEP 3119.
"""

class ABCMeta(type):
  """
  Metaclass for defining Abstract Base Classes (ABCs).
  """

  def register(self, subclass: type[_T]) -> type[_T]:
    """
    Register *subclass* as a "virtual subclass" of this ABC. For example.
    """
    ...

def abstractmethod(funcobj: _FuncT) -> _FuncT:
  """
  A decorator indicating abstract methods.
  """
  ...

class abstractclassmethod:
  """
  A decorator indicating abstract classmethods.
  """

class abstractstaticmethod:
  """
  A decorator indicating abstract staticmethods.
  """

class abstractproperty(property):
  """
  A decorator indicating abstract properties.
  """

class ABC:
  """
  Helper class that provides a standard way to create an ABC using inheritance.
  """

def get_cache_token() -> object:
  """
  Returns the current abstract base class cache token.
  """
  ...

def update_abstractmethods(cls: type[_T]) -> type[_T]:
  """
  Recalculate the set of abstract methods of an abstract class.
  """
  ...
