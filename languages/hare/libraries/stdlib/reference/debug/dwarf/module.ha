use debug::dwarf;

// Import `debug::dwarf` to use these exported functions.
export namespace dwarf {

  // Loads an abbreviation table from the .debug_abbrev section, loading the table
  // at the provided offset from the start of the ELF section.
  //
  // Pass the result to `abbrev_table_finish` to free resources associated with
  // the table when you're done with it.
  export fn load_abbrevs(image: *image::image, offs: u64) (abbrev_table | void | errors::invalid | nomem);

  // Frees resources associated with an `abbrev_table`.
  export fn abbrev_table_finish(table: *abbrev_table) void;

  // Retrieves an abbreviation from an `abbrev_table` by its abbreviation code.
  export fn get_abbrev(table: *abbrev_table, code: u64) const nullable *abbrev;

  // Determines the file path, line number, and column number of a given address
  // in the program image. Returns void if unknown. The return value is statically
  // allocated.
  export fn addr_to_line(image: *image::image, addr: uintptr) ((const str, uint, uint) | void | io::error | nomem);

  // Returns the debug_info offset for the DIE that corresponds to this address,
  // if known, or void if unknown.
  export fn arange_lookup(image: *image::image, addr: uintptr) (u64 | void | errors::invalid);

  // Reads the debug info from a DWARF image. Returns a `debug_info_reader`,
  // call `debug_info_next` to retrieve the next DIE.
  //
  // Pass the return value to `debug_info_finish` after you're done with it.
  export fn read_debug_info(image: *image::image, offs: u64) (debug_info_reader | void | io::error | nomem);

  // Returns the next debug info `entry` (DIE) from a `debug_info_reader`.
  // Pass the return value to `entry_finish` when done.
  export fn debug_info_next(di: *debug_info_reader) (entry | io::EOF | nomem);

  // Frees resources associated with a `debug_info_reader`.
  export fn debug_info_finish(di: *debug_info_reader) void;

  // Frees resources associated with an `entry`.
  export fn entry_finish(ent: *entry) void;

  // Initializes a new line number state machine to run the line number program at
  // the specified offset in .debug_line.
  //
  // Use `line_step` to step the state machine, and pass the result to
  // `line_program_finish` to free resources associated with the state machine
  // when done using it.
  export fn exec_line_program(image: *image::image, offs: u64) (line_program | void | io::error | nomem);

  // Frees resources associated with a `line_program`.
  export fn line_program_finish(prog: *line_program) void;

  // Runs the line number state machine until the next COPY instruction.
  export fn line_next(prog: *line_program) (line_state | io::EOF | io::error | nomem);

  // Step the line number state machine. Returns the current line_state on a copy
  // or end-of-sequence instruction, `io::EOF` at the end of the file, or void
  // otherwise.
  export fn line_step(prog: *line_program) (line_state | void | io::EOF | io::error | nomem);

  // Loads a DWARF string table from .debug_str.
  export fn load_strings(image: *image::image) (string_table | void | io::error);

  // Returns a string from the string table.
  export fn get_strp(table: *string_table, offs: u64) const str;

}
