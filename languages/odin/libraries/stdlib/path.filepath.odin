import "core:path/filepath"

// Use `import "core:path/filepath"` for filepath support. The module provides `is_UNC` and `rel`.
package filepath
  // Test whether the input is unc under the rules of `path.filepath`. Returns `len(volume_name(path)) > 2`.
  is_UNC :: proc(path: string) -> bool

  // Returns a relative path that is lexically equivalent to the `target_path` when joined with the `base_path` with an OS specific separator.
  rel :: proc(base_path, target_path: string, allocator := context.allocator) -> (string, Relative_Error)
