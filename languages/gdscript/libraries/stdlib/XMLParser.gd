## Provides a low-level interface for creating parsers for XML files.
class XMLParser extends RefCounted:

  ## Returns the number of attributes in the currently parsed element.
  func get_attribute_count() -> int: pass

  ## Returns the name of an attribute of the currently parsed element, specified by the `idx` index.
  func get_attribute_name(idx: int) -> String: pass

  ## Returns the value of an attribute of the currently parsed element, specified by the `idx` index.
  func get_attribute_value(idx: int) -> String: pass

  ## Returns the current line in the parsed file, counting from 0.
  func get_current_line() -> int: pass

  ## Returns the value of an attribute of the currently parsed element, specified by its `name`. This method will raise an error if the element has no such attribute.
  func get_named_attribute_value(name: String) -> String: pass

  ## Returns the value of an attribute of the currently parsed element, specified by its `name`. This method will return an empty string if the element has no such attribute.
  func get_named_attribute_value_safe(name: String) -> String: pass

  ## Returns the contents of a text node. This method will raise an error if the current parsed node is of any other type.
  func get_node_data() -> String: pass

  ## Returns the name of a node. This method will raise an error if the currently parsed node is a text node.
  func get_node_name() -> String: pass

  ## Returns the byte offset of the currently parsed node since the beginning of the file or buffer. This is usually equivalent to the number of characters before the read position.
  func get_node_offset() -> int: pass

  ## Returns the type of the current node. Compare with `NodeType` constants.
  func get_node_type() -> int: pass

  ## Returns `true` if the currently parsed element has an attribute with the `name`.
  func has_attribute(name: String) -> bool: pass

  ## Returns `true` if the currently parsed element is empty, e.g. `<element />`.
  func is_empty() -> bool: pass

  ## Opens an XML `file` for parsing. This method returns an error code.
  func open(file: String) -> int: pass

  ## Opens an XML raw `buffer` for parsing. This method returns an error code.
  func open_buffer(buffer: PackedByteArray) -> int: pass

  ## Parses the next node in the file. This method returns an error code.
  func read() -> int: pass

  ## Moves the buffer cursor to a certain offset (since the beginning) and reads the next node there. This method returns an error code.
  func seek(position: int) -> int: pass

  ## Skips the current section. If the currently parsed node contains more inner nodes, they will be ignored and the cursor will go to the closing of the current element.
  func skip_section() -> void: pass

  ## There's no node (no file or buffer opened).
  const NODE_NONE = 0

  ## An element node type, also known as a tag, e.g. `<title>`.
  const NODE_ELEMENT = 1

  ## An end of element node type, e.g. `</title>`.
  const NODE_ELEMENT_END = 2

  ## A text node type, i.e. text that is not inside an element. This includes whitespace.
  const NODE_TEXT = 3

  ## A comment node type, e.g. `<!--A comment-->`.
  const NODE_COMMENT = 4

  ## A node type for CDATA (Character Data) sections, e.g. `<![CDATA`section`]>`.
  const NODE_CDATA = 5

  ## An unknown node type.
  const NODE_UNKNOWN = 6
