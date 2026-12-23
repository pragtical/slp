import "core:odin/doc-format"

// Use `import "core:odin/doc-format"` for doc-format support. The module provides `from_array`, `from_string` and `read_from_bytes`.
package odin_doc_format
  // Construct `[]T` from array.
  from_array :: proc(base: ^Header_Base, a: $A/Array($T)) -> []T
  // Construct `string` from string. Returns `string(from_array(base, s))`.
  from_string :: proc(base: ^Header_Base, s: String) -> string
  // Read from bytes from the input. Check for end of input or a read error before consuming the result.
  read_from_bytes :: proc(data: []byte) -> (h: ^Header, err: Reader_Error)
