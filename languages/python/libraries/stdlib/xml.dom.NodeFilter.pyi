"""
This is the DOM2 NodeFilter interface. It contains only constants.
"""

class NodeFilter:
  """
  This is the DOM2 NodeFilter interface. It contains only constants.
  """

  FILTER_ACCEPT: int
  """
  Declared as `FILTER_ACCEPT = 1`. Use the symbolic name because values can differ between platforms or releases.
  """

  FILTER_REJECT: int
  """
  Declared as `FILTER_REJECT = 2`. Use the symbolic name because values can differ between platforms or releases.
  """

  FILTER_SKIP: int
  """
  Declared as `FILTER_SKIP = 3`. Use the symbolic name because values can differ between platforms or releases.
  """

  SHOW_ALL: Any
  """
  Declared as `SHOW_ALL = 0xFFFFFFFF`. Use the symbolic name because values can differ between platforms or releases.
  """

  SHOW_ELEMENT: Any
  """
  Declared as `SHOW_ELEMENT = 0x00000001`. Use the symbolic name because values can differ between platforms or releases.
  """

  SHOW_ATTRIBUTE: Any
  """
  Declared as `SHOW_ATTRIBUTE = 0x00000002`. Use the symbolic name because values can differ between platforms or releases.
  """

  SHOW_TEXT: Any
  """
  Declared as `SHOW_TEXT = 0x00000004`. Use the symbolic name because values can differ between platforms or releases.
  """

  SHOW_CDATA_SECTION: Any
  """
  Declared as `SHOW_CDATA_SECTION = 0x00000008`. Use the symbolic name because values can differ between platforms or releases.
  """

  SHOW_ENTITY_REFERENCE: Any
  """
  Declared as `SHOW_ENTITY_REFERENCE = 0x00000010`. Use the symbolic name because values can differ between platforms or releases.
  """

  SHOW_ENTITY: Any
  """
  Declared as `SHOW_ENTITY = 0x00000020`. Use the symbolic name because values can differ between platforms or releases.
  """

  SHOW_PROCESSING_INSTRUCTION: Any
  """
  Declared as `SHOW_PROCESSING_INSTRUCTION = 0x00000040`. Use the symbolic name because values can differ between platforms or releases.
  """

  SHOW_COMMENT: Any
  """
  Declared as `SHOW_COMMENT = 0x00000080`. Use the symbolic name because values can differ between platforms or releases.
  """

  SHOW_DOCUMENT: Any
  """
  Declared as `SHOW_DOCUMENT = 0x00000100`. Use the symbolic name because values can differ between platforms or releases.
  """

  SHOW_DOCUMENT_TYPE: Any
  """
  Declared as `SHOW_DOCUMENT_TYPE = 0x00000200`. Use the symbolic name because values can differ between platforms or releases.
  """

  SHOW_DOCUMENT_FRAGMENT: Any
  """
  Declared as `SHOW_DOCUMENT_FRAGMENT = 0x00000400`. Use the symbolic name because values can differ between platforms or releases.
  """

  SHOW_NOTATION: Any
  """
  Declared as `SHOW_NOTATION = 0x00000800`. Use the symbolic name because values can differ between platforms or releases.
  """

  def acceptNode(self, node: Node) -> int:
    """
    Accept node for `NodeFilter`. For a `NodeFilter` instance, call `obj.acceptNode(node)`.
    """
    ...
