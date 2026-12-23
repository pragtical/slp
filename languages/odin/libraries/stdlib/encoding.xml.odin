import "core:encoding/xml"


// A parser for XML 1.0 (5th edition) documents: [[ spec; https://www.w3.org/TR/xml/ ]]. Documents that declare another `1.x` version are parsed as XML 1.0, as §2.8 allows.
package encoding_xml
  // Advance rune for `encoding.xml`. Updates `t.ch`, `t.line_count` and `t.line_offset`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/xml/tokenizer.odin#L203)
  advance_rune :: proc(t: ^Tokenizer)
  // Check duplicate attributes for `encoding.xml`. Usage: `encoding_xml.check_duplicate_attributes(t, attribs, attr, offset)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/xml/xml_reader.odin#L589)
  check_duplicate_attributes :: proc(t: ^Tokenizer, attribs: Attributes, attr: Attribute, offset: int) -> (err: Error)
  // Default error handler for `encoding.xml`. Usage: `encoding_xml.default_error_handler(pos, msg, args)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/xml/tokenizer.odin#L188)
  default_error_handler :: proc(pos: Pos, msg: string, args: ..any)
  // Release the resources held by this instance. Outstanding references to its internal storage become invalid.
  destroy :: proc(doc: ^Document)
  // Error for `encoding.xml`. Updates `t.error_count`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/xml/tokenizer.odin#L194)
  error :: proc(t: ^Tokenizer, offset: int, msg: string, args: ..any)

  // Find an attribute by key.
  find_attribute_val_by_key :: proc(doc: ^Document, parent_id: Element_ID, key: string) -> (val: string, found: bool)

  // Find parent's nth child with a given ident.
  find_child_by_ident :: proc(doc: ^Document, parent_id: Element_ID, ident: string, nth := 0) -> (res: Element_ID, found: bool)
  // Init for `encoding.xml`. Updates `t.ch`, `t.clean_line_offset` and `t.clean_offset`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/xml/tokenizer.odin#L88)
  init :: proc(t: ^Tokenizer, src: string, path: string, err: Error_Handler = default_error_handler)
  // Test whether the input is letter under the rules of `encoding.xml`.
  is_letter :: proc(r: rune) -> bool
  // Test whether the input is valid identifier rune under the rules of `encoding.xml`.
  is_valid_identifier_rune :: proc(r: rune) -> bool

  // Load an XML file
  load_from_file :: proc(filename: string, options := DEFAULT_OPTIONS, error_handler := default_error_handler, allocator := context.allocator) -> (doc: ^Document, err: Error)
  // New element for `encoding.xml`. When `resize(&doc.elements, element_space) != nil`, returns `0, .Allocation_Failed`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/xml/xml_reader.odin#L951)
  new_element :: proc(doc: ^Document) -> (id: Element_ID, err: Error)
  // Consume attribute from the `encoding.xml` input. Check the parse error before using the result.
  parse_attribute :: proc(doc: ^Document) -> (attr: Attribute, offset: int, err: Error)
  // Consume attributes from the `encoding.xml` input. Check the parse error before using the result.
  parse_attributes :: proc(doc: ^Document, attribs: ^Attributes) -> (err: Error)
  // Consume body from the `encoding.xml` input. Check the parse error before using the result.
  parse_body :: proc(doc: ^Document, element: Element_ID, opts: Options) -> (err: Error)
  // Consume bytes from the `encoding.xml` input. Check the parse error before using the result. The allocator determines the lifetime of the returned storage.
  parse_bytes :: proc(data: []u8, options := DEFAULT_OPTIONS, path := "", error_handler := default_error_handler, allocator := context.allocator) -> (doc: ^Document, err: Error)
  // Consume doctype from the `encoding.xml` input. Check the parse error before using the result.
  parse_doctype :: proc(doc: ^Document) -> (err: Error)
  // Consume prologue from the `encoding.xml` input. Check the parse error before using the result.
  parse_prologue :: proc(doc: ^Document) -> (err: Error)
  // Consume string from the `encoding.xml` input. Check the parse error before using the result. The allocator determines the lifetime of the returned storage.
  parse_string :: proc(data: string, options := DEFAULT_OPTIONS, path := "", error_handler := default_error_handler, allocator := context.allocator) -> (doc: ^Document, err: Error)
  // Peek byte for `encoding.xml`. Usage: `encoding_xml.peek_byte(t, offset)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/xml/tokenizer.odin#L249)
  peek_byte :: proc(t: ^Tokenizer, offset := 0) -> byte

  // Just for debug purposes.
  print :: proc(writer: io.Writer, doc: ^Document) -> (written: int, err: io.Error)
  // Print element for `encoding.xml`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/xml/debug_print.odin#L57)
  print_element :: proc(writer: io.Writer, doc: ^Document, element_id: Element_ID, indent := 0) -> (written: int, err: io.Error)
  // Scan for `encoding.xml`. Usage: `encoding_xml.scan(t, multiline_string)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/xml/tokenizer.odin#L441)
  scan :: proc(t: ^Tokenizer, multiline_string := false) -> Token

  // A comment ends when we see -->, preceded by a character that's not a dash. "For compatibility, the string "--" (double-hyphen) must not occur within comments."
  scan_comment :: proc(t: ^Tokenizer) -> (comment: string, err: Error)
  // Consume identifier from the `encoding.xml` input.
  scan_identifier :: proc(t: ^Tokenizer) -> string
  // Consume string from the `encoding.xml` input. Check the parse error before using the result.
  scan_string :: proc(t: ^Tokenizer, offset: int, close: rune = '<', consume_close := false, multiline := true, stop_at_comments := false) -> (value: string, err: Error)

  // Skip CDATA
  skip_cdata :: proc(t: ^Tokenizer) -> (err: Error)
  // Skip element for `encoding.xml`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/xml/xml_reader.odin#L761)
  skip_element :: proc(t: ^Tokenizer) -> (err: Error)
  // Skip pi for `encoding.xml`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/xml/xml_reader.odin#L810)
  skip_pi :: proc(t: ^Tokenizer) -> (err: Error)
  // Skip whitespace for `encoding.xml`. Usage: `encoding_xml.skip_whitespace(t)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/xml/tokenizer.odin#L271)
  skip_whitespace :: proc(t: ^Tokenizer)
  // Validate options for `encoding.xml`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/xml/xml_reader.odin#L509)
  validate_options :: proc(options: Options) -> (validated: Options, err: Error)
