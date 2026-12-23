import "core:odin/tool-format"

// Use `import "core:odin/tool-format"` for tool-format support. The module provides `find_idents`, `marshal_overlay` and `unmarshal_semantics`.
package odin_tool_format

  // The pairs of `uses` or `definitions` for the identifier starting at `offset`. There can be more than one: each instantiation of a generic can refer to something different, and a use of a generic type also records the type it instantiates.
  find_idents :: proc(pairs: []i32, offset: int) -> []Ident
  // Marshal overlay for `odin.tool-format`. Usage: `odin_tool_format.marshal_overlay(overlay, allocator)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/tool-format/tool_format.odin#L22)
  marshal_overlay :: proc(overlay: Overlay, allocator := context.allocator) -> (data: []byte, err: json.Marshal_Error)

  // Decodes either format, as CBOR starts with a map header and JSON never does. Everything is allocated with `allocator`, so an arena suits it.
  unmarshal_semantics :: proc(data: []byte, semantics: ^Semantics, allocator := context.allocator) -> Unmarshal_Error
