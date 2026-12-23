import "core:path/slashpath"

// Use `import "core:path/slashpath"` for slashpath support. The module provides `base`, `clean`, `dir` and `ext`.
package slashpath

  // base returns the last element of path Trailing slashes are removed If the path is empty, it returns ".". If the path is all slashes, it returns "/"
  base :: proc(path: string, new := false, allocator := context.allocator) -> (last_element: string)

  // clean returns the shortest path name equivalent to path through lexical analysis only It applies the following rules iterative until done:
  clean :: proc(path: string, allocator := context.allocator) -> string

  // dir returns all but the last element of path, typically the path's directory. After dropping the final element using it, the path is cleaned and trailing slashes are removed If the path is empty, it returns "." If the path consists entirely of slashes followed by non-slash bytes, it returns a single slash In any other case, the returned path does not end in a slash
  dir :: proc(path: string, allocator := context.allocator) -> string

  // ext returns the file name extension used by "path". The extension is the suffix beginning at the dot character in the last slash separated element of "path". The path is empty if there is no dot character.
  ext :: proc(path: string, new := false, allocator := context.allocator) -> string

  // is_abs checks whether the path is absolute
  is_abs :: proc(path: string) -> bool

  // is_separator checks whether the byte is a valid separator character
  is_separator :: proc(c: byte) -> bool

  // join joins numerous path elements into a single path
  join :: proc(elems: []string, allocator := context.allocator) -> string

  // match states whether "name" matches the shell pattern Pattern syntax is: pattern: {term} term: '*' matches any sequence of non-/ characters '?' matches any single non-/ character '[' ['^'] { character-range } ']' character classification (cannot be empty) c matches character c (c != '*', '?', '\\', '[') '\\' c matches character c
  match :: proc(pattern, name: string) -> (matched: bool, err: Match_Error)

  // name returns the file without the base and without the extension
  name :: proc(path: string, new := false, allocator := context.allocator) -> (name: string)

  // split splits path immediately following the last slash, separating it into a directory and file name component. If there is no slash in path, it returns an empty dir and file set to path The returned values have the property that path = dir+file
  split :: proc(path: string) -> (dir, file: string)

  // split_elements splits the path elements into slices of the original path string
  split_elements :: proc(path: string, allocator := context.allocator) -> []string
