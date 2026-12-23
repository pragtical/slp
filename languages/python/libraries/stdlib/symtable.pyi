"""
Interface to the compiler's internal symbol tables
"""

def symtable(code: str, filename: str, compile_type: str, *, module: str | None=None) -> SymbolTable:
  """
  Return the toplevel *SymbolTable* for the source code.
  """
  ...

def symtable(code: str, filename: str, compile_type: str) -> SymbolTable:
  """
  Return the toplevel *SymbolTable* for the source code.
  """
  ...

class SymbolTableType(StrEnum):
  """
  An enumeration indicating the type of a `SymbolTable` object.
  """

  MODULE: str
  """
  Declared as `MODULE = 'module'`. Use the symbolic name because values can differ between platforms or releases.
  """

  FUNCTION: str
  """
  Declared as `FUNCTION = 'function'`. Use the symbolic name because values can differ between platforms or releases.
  """

  CLASS: str
  """
  Declared as `CLASS = 'class'`. Use the symbolic name because values can differ between platforms or releases.
  """

  ANNOTATION: str
  """
  Declared as `ANNOTATION = 'annotation'`. Use the symbolic name because values can differ between platforms or releases.
  """

  TYPE_ALIAS: str
  """
  Declared as `TYPE_ALIAS = 'type alias'`. Use the symbolic name because values can differ between platforms or releases.
  """

  TYPE_PARAMETERS: str
  """
  Declared as `TYPE_PARAMETERS = 'type parameters'`. Use the symbolic name because values can differ between platforms or releases.
  """

  TYPE_VARIABLE: str
  """
  Declared as `TYPE_VARIABLE = 'type variable'`. Use the symbolic name because values can differ between platforms or releases.
  """

class SymbolTable:
  """
  A namespace table for a block.  The constructor is not public.
  """

  def get_type(self) -> SymbolTableType:
    """
    Return the type of the symbol table.
    """
    ...

  def get_type(self) -> str:
    """
    Return the type of the symbol table.
    """
    ...

  def get_id(self) -> int:
    """
    Return an identifier for the table.
    """
    ...

  def get_name(self) -> str:
    """
    Return the table's name.
    """
    ...

  def get_lineno(self) -> int:
    """
    Return the number of the first line in the block for the table.
    """
    ...

  def is_optimized(self) -> bool:
    """
    Return *True* if the locals in the table are optimizable.
    """
    ...

  def is_nested(self) -> bool:
    """
    Return *True* if the block is a nested class or function.
    """
    ...

  def has_children(self) -> bool:
    """
    Return *True* if the block has nested namespaces.
    """
    ...

  def get_identifiers(self) -> dict_keys[str, int]:
    """
    Return a view object containing the names of symbols in the table.
    """
    ...

  def lookup(self, name: str) -> Symbol:
    """
    Lookup a *name* in the table.
    """
    ...

  def get_symbols(self) -> list[Symbol]:
    """
    Return a list of *Symbol* instances for names in the table.
    """
    ...

  def get_children(self) -> list[SymbolTable]:
    """
    Return a list of the nested symbol tables.
    """
    ...

class Function(SymbolTable):
  """
  A namespace for a function or method.  This class inherits from
  """

  def get_parameters(self) -> tuple[str, ...]:
    """
    Return a tuple of parameters to the function.
    """
    ...

  def get_locals(self) -> tuple[str, ...]:
    """
    Return a tuple of locals in the function.
    """
    ...

  def get_globals(self) -> tuple[str, ...]:
    """
    Return a tuple of globals in the function.
    """
    ...

  def get_frees(self) -> tuple[str, ...]:
    """
    Return a tuple of free variables in the function.
    """
    ...

  def get_cells(self) -> tuple[str, ...]:
    """
    Read cells from `Function`.
    """
    ...

  def get_nonlocals(self) -> tuple[str, ...]:
    """
    Return a tuple of nonlocals in the function.
    """
    ...

class Class(SymbolTable):
  """
  A namespace of a class.  This class inherits from `SymbolTable`.
  """

  def get_methods(self) -> tuple[str, ...]:
    """
    Return a tuple of methods declared in the class.
    """
    ...

class Symbol:
  """
  An entry in a `SymbolTable` corresponding to an identifier in the source.  The constructor is not public.
  """

  def is_nonlocal(self) -> bool:
    """
    Return *True* if the symbol is nonlocal.
    """
    ...

  def get_name(self) -> str:
    """
    Return a name of a symbol.
    """
    ...

  def is_referenced(self) -> bool:
    """
    Return *True* if the symbol is used in its block.
    """
    ...

  def is_parameter(self) -> bool:
    """
    Return *True* if the symbol is a parameter.
    """
    ...

  def is_type_parameter(self) -> bool:
    """
    Return *True* if the symbol is a type parameter.
    """
    ...

  def is_global(self) -> bool:
    """
    Return *True* if the symbol is global.
    """
    ...

  def is_declared_global(self) -> bool:
    """
    Return *True* if the symbol is declared global with a global statement.
    """
    ...

  def is_local(self) -> bool:
    """
    Return *True* if the symbol is local.
    """
    ...

  def is_annotated(self) -> bool:
    """
    Return *True* if the symbol is annotated.
    """
    ...

  def is_free(self) -> bool:
    """
    Return *True* if a referenced symbol is not assigned to.
    """
    ...

  def is_free_class(self) -> bool:
    """
    Return *True* if a class-scoped symbol is free from the perspective of a method.
    """
    ...

  def is_imported(self) -> bool:
    """
    Return *True* if the symbol is created from an import statement.
    """
    ...

  def is_assigned(self) -> bool:
    """
    Return *True* if a symbol is assigned to.
    """
    ...

  def is_comp_iter(self) -> bool:
    """
    Return *True* if the symbol is a comprehension iteration variable.
    """
    ...

  def is_comp_cell(self) -> bool:
    """
    Return *True* if the symbol is a cell in an inlined comprehension.
    """
    ...

  def is_cell(self) -> bool:
    """
    Return whether `Symbol` is cell.
    """
    ...

  def is_namespace(self) -> bool:
    """
    Returns *True* if name binding introduces new namespace.
    """
    ...

  def get_namespaces(self) -> Sequence[SymbolTable]:
    """
    Return a list of namespaces bound to this name
    """
    ...

  def get_namespace(self) -> SymbolTable:
    """
    Return the single namespace bound to this name.
    """
    ...

class SymbolTableFactory:
  """
  Represents symbol table factory in `symtable`. Use `new` to work with an instance.
  """

  def new(self, table: Any, filename: str) -> SymbolTable:
    """
    New for `SymbolTableFactory`. For a `SymbolTableFactory` instance, call `obj.new(table, filename)`.
    """
    ...
