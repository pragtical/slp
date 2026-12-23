import "core:dynlib"


// Cross-platform loading of shared libraries/DLLs and their symbols.
package dynlib

  // Returns an error message for the last failed procedure call.
  last_error :: proc() -> string

  // Loads a dynamic library from the filesystem. The paramater `global_symbols` makes the symbols in the loaded library available to resolve references in subsequently loaded libraries.
  load_library :: proc(path: string, global_symbols := false, allocator := context.temp_allocator) -> (library: Library, did_load: bool)

  // Loads the address of a procedure/variable from a dynamic library.
  symbol_address :: proc(library: Library, symbol: string, allocator := context.temp_allocator) -> (ptr: rawptr, found: bool)

  // Unloads a dynamic library.
  unload_library :: proc(library: Library) -> (did_unload: bool)
