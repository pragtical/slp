import "core:text/table"


// Plain-text/markdown/HTML/custom rendering of tables.
package text_table
  // Aligned header of values for `text.table`. Updates `tbl.has_header_row`, `tbl.nr_cols` and `tbl.nr_rows`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/table/table.odin#L172)
  aligned_header_of_values :: proc(tbl: ^Table, alignment: Cell_Alignment, values: ..any, loc := #caller_location)
  // Aligned row of values for `text.table`. Updates `tbl.nr_cols` and `tbl.nr_rows`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/table/table.odin#L226)
  aligned_row_of_values :: proc(tbl: ^Table, alignment: Cell_Alignment, values: ..any, loc := #caller_location)
  // Returns `len(str)`.
  ascii_width_proc :: proc(str: string) -> int
  // Build for `text.table`. Updates `tbl.tblw`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/table/table.odin#L284)
  build :: proc(tbl: ^Table, width_proc: Width_Proc)
  // Caption for `text.table`. Updates `tbl.caption`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/table/table.odin#L98)
  caption :: proc(tbl: ^Table, value: string)
  // Release the resources held by this instance. Outstanding references to its internal storage become invalid.
  destroy :: proc(tbl: ^Table)
  // Returns `header_row(tbl)+1 if tbl.has_header_row else 0`.
  first_row :: proc(tbl: ^Table) -> int
  // Format for `text.table`. Usage: `text_table.format(tbl, _fmt, args)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/table/table.odin#L148)
  format :: proc(tbl: ^Table, _fmt: string, args: ..any) -> string
  // Read cell for `text_table`.
  get_cell :: proc(tbl: ^Table, row, col: int, loc := #caller_location) -> ^Cell
  // Header of aligned values for `text.table`. Updates `tbl.has_header_row`, `tbl.nr_cols` and `tbl.nr_rows`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/table/table.odin#L190)
  header_of_aligned_values :: proc(tbl: ^Table, aligned_values: []Aligned_Value, loc := #caller_location)
  // Header of values for `text.table`. Updates `tbl.has_header_row`, `tbl.nr_cols` and `tbl.nr_rows`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/table/table.odin#L154)
  header_of_values :: proc(tbl: ^Table, values: ..any, loc := #caller_location)
  // Returns `0 if tbl.has_header_row else -1`.
  header_row :: proc(tbl: ^Table) -> int
  // Init with allocator for `text.table`. Updates `tbl.cells`, `tbl.colw` and `tbl.format_allocator`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/table/table.odin#L78)
  init_with_allocator :: proc(tbl: ^Table, format_allocator := context.temp_allocator, table_allocator := context.allocator) -> ^Table
  // Returns `init_with_allocator(tbl, mem.arena_allocator(format_arena), table_allocator)`.
  init_with_mem_arena :: proc(tbl: ^Table, format_arena: ^mem.Arena, table_allocator := context.allocator) -> ^Table
  // Returns `init_with_allocator(tbl, virtual.arena_allocator(format_arena), table_allocator)`.
  init_with_virtual_arena :: proc(tbl: ^Table, format_arena: ^virtual.Arena, table_allocator := context.allocator) -> ^Table
  // Returns `tbl.nr_rows - 1`.
  last_row :: proc(tbl: ^Table) -> int
  // Padding for `text.table`. Updates `tbl.lpad` and `tbl.rpad`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/table/table.odin#L102)
  padding :: proc(tbl: ^Table, lpad, rpad: int)
  // Row of aligned values for `text.table`. Updates `tbl.nr_cols` and `tbl.nr_rows`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/table/table.odin#L243)
  row_of_aligned_values :: proc(tbl: ^Table, aligned_values: []Aligned_Value, loc := #caller_location)
  // Row of values for `text.table`. Updates `tbl.nr_cols` and `tbl.nr_rows`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/table/table.odin#L209)
  row_of_values :: proc(tbl: ^Table, values: ..any, loc := #caller_location)
  // Set cell alignment for `text_table`.
  set_cell_alignment :: proc(tbl: ^Table, row, col: int, alignment: Cell_Alignment, loc := #caller_location)
  // Set cell value for `text_table`.
  set_cell_value :: proc(tbl: ^Table, row, col: int, value: any, loc := #caller_location)
  // Set cell value and alignment for `text_table`.
  set_cell_value_and_alignment :: proc(tbl: ^Table, row, col: int, value: any, alignment: Cell_Alignment, loc := #caller_location)
  // Returns `os.to_stream(os.stdout)`.
  stdio_writer :: proc() -> io.Writer
  // Returns `strings.to_writer(b)`.
  strings_builder_writer :: proc(b: ^strings.Builder) -> io.Writer
  // Unicode width proc for `text.table`. Usage: `text_table.unicode_width_proc(str)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/table/table.odin#L71)
  unicode_width_proc :: proc(str: string) -> (width: int)
  // Write byte repeat to the destination.
  write_byte_repeat :: proc(w: io.Writer, n: int, b: byte)
  // Write decorated table to the destination.
  write_decorated_table :: proc(w: io.Writer, tbl: ^Table, decorations: Decorations, width_proc: Width_Proc = unicode_width_proc)
  // Write HTML table to the destination.
  write_html_table :: proc(w: io.Writer, tbl: ^Table)

  // Renders table according to GitHub Flavored Markdown (GFM) specification
  write_markdown_table :: proc(w: io.Writer, tbl: ^Table, width_proc: Width_Proc = unicode_width_proc)
  // Write plain table to the destination.
  write_plain_table :: proc(w: io.Writer, tbl: ^Table, width_proc: Width_Proc = unicode_width_proc)
  // Write table cell to the destination.
  write_table_cell :: proc(w: io.Writer, tbl: ^Table, row, col: int)
  // Write text align to the destination.
  write_text_align :: proc(w: io.Writer, text: string, alignment: Cell_Alignment, lpad, rpad, space: int)
