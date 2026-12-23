"""
Registration facilities for DOM. This module should not be used directly. Instead, the functions getDOMImplementation and registerDOMImplementation should be imported from xml.dom.
"""

well_known_implementations: dict[str, str]
"""
Access `xml.dom.domreg.well_known_implementations` as a `dict[str, str]` value after importing `xml.dom.domreg`.
"""

registered: dict[str, Callable[[], DOMImplementation]]
"""
Access `xml.dom.domreg.registered` as a `dict[str, Callable[[], DOMImplementation]]` value after importing `xml.dom.domreg`.
"""

def registerDOMImplementation(name: str, factory: Callable[[], DOMImplementation]) -> None:
  """
  Register the factory function with the name. The factory function should return an object which implements the DOMImplementation interface. The factory function can either return the same object, or a new one (e.g. if that implementation supports some customization).
  """
  ...

def getDOMImplementation(name: str | None=None, features: str | Iterable[tuple[str, str | None]]=()) -> DOMImplementation:
  """
  Return a suitable DOM implementation. The name is either well-known, the module name of a DOM implementation, or None. If it is not None, imports the corresponding module and returns DOMImplementation object if the import succeeds.
  """
  ...
