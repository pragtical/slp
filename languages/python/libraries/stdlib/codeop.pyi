"""
Utilities to compile possibly incomplete Python source code.
"""

def compile_command(source: str, filename: str='<input>', symbol: str='single', flags: int=0) -> CodeType | None:
  """
  Compile a command and determine whether it is incomplete.
  """
  ...

def compile_command(source: str, filename: str='<input>', symbol: str='single') -> CodeType | None:
  """
  Compile a command and determine whether it is incomplete.
  """
  ...

class Compile:
  """
  Instances of this class behave much like the built-in compile function, but if one is used to compile text containing a future statement, it "remembers" and compiles all subsequent program texts with the statement in force.
  """

  flags: int
  """
  Read `value.flags` on a `Compile` instance. The annotated type is `int`.
  """

class CommandCompiler:
  """
  Instances of this class have __call__ methods identical in signature to compile_command; the difference is that if the instance compiles program text containing a __future__ statement, the instance 'remembers' and compiles all subsequent program texts with the statement in force.
  """

  compiler: Compile
  """
  Read `value.compiler` on a `CommandCompiler` instance. The annotated type is `Compile`.
  """
