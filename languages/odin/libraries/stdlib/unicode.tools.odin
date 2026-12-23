import "core:unicode/tools"

// Use `import "core:unicode/tools"` for tools support. The module provides `Error_Handler`, `is_html5_set`, `main` and `named_xml_entity_to_rune`.
package xml_tools

  // Silent error handler for the parser.
  Error_Handler :: proc(pos: xml.Pos, fmt: string, args: ..any)
  // Test whether the input is html5 set under the rules of `unicode.tools`.
  is_html5_set :: proc(set: string) -> bool
  // Entry point for the `unicode.tools` example. Run the package directly to exercise the sample.
  main :: proc()

  // Input: entity_name - a string, like "copy" that describes a user-encoded Unicode entity as used in XML.
  named_xml_entity_to_rune :: proc(name: string) -> (decoded: [2]rune, rune_count: int, ok: bool)
  // Write encoding entitities table to the destination.
  write_encoding_entitities_table :: proc(entities: []Entity, shortest_name, longest_name: string, min_name_length, max_name_length: int)
  // Write name switch to the destination.
  write_name_switch :: proc(w: io.Writer, proc_name: string, names: []string)
  // Write rune literal to the destination.
  write_rune_literal :: proc(w: io.Writer, r: rune)
  // Write unicode category tables to the destination.
  write_unicode_category_tables :: proc(characters: []Character)
