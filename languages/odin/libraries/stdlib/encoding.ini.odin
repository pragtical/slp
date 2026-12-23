import "core:encoding/ini"

// Use `import "core:encoding/ini"` for ini support. The module provides `delete_map`, `iterate`, `iterator_from_string` and `load_map_from_path`.
package encoding_ini
  // Delete map for `encoding.ini`. Usage: `encoding_ini.delete_map(m)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/ini/ini.odin#L58)
  delete_map :: proc(m: Map)

  // Returns the next `key` and `value` as written, quotes included, with surrounding whitespace removed. `ok` is false once no pairs are left. `it.section` holds the current section name, trimmed. A quoted key followed by `=` ends at its closing quote, so it may contain `=`. `load_map_from_string` unquotes `"..."` with `strconv.unquote_string` and `'...'` literally, and keeps a key or value it can't unquote as written.
  iterate :: proc(it: ^Iterator) -> (key, value: string, ok: bool)
  // Iterator from string for `encoding.ini`. Usage: `encoding_ini.iterator_from_string(src, options)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/ini/ini.odin#L12)
  iterator_from_string :: proc(src: string, options := DEFAULT_OPTIONS) -> Iterator
  // Load map from path for `encoding.ini`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/ini/ini_os.odin#L6)
  load_map_from_path :: proc(path: string, allocator: runtime.Allocator, options := DEFAULT_OPTIONS) -> (m: Map, err: os.Error)
  // Load map from string for `encoding.ini`. Usage: `encoding_ini.load_map_from_string(src, allocator, options)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/ini/ini.odin#L35)
  load_map_from_string :: proc(src: string, allocator: runtime.Allocator, options := DEFAULT_OPTIONS) -> (m: Map, err: runtime.Allocator_Error)
  // Convert save map to string. The allocator determines the lifetime of the returned storage.
  save_map_to_string :: proc(m: Map, allocator: runtime.Allocator) -> (data: string, err: Error)
  // Write map to the destination. Check the byte count and any reported error before continuing.
  write_map :: proc(w: io.Writer, m: Map) -> (n: int, err: Error)
  // Write pair to the destination. Check the byte count and any reported error before continuing.
  write_pair :: proc(w: io.Writer, key: string, value: $T, n_written: ^int = nil) -> (n: int, err: Error)
  // Write section to the destination. Check the byte count and any reported error before continuing.
  write_section :: proc(w: io.Writer, name: string, n_written: ^int = nil) -> (n: int, err: Error)
