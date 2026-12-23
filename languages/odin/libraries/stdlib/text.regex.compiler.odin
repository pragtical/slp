import "core:text/regex/compiler"


// A bytecode compiler for the virtual machine included alongside it.
package regex_compiler
  // Classes are exact for `text.regex.compiler`. When `q == w`, returns `true`. Requires `q != nil`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/regex/compiler/compiler.odin#L69)
  classes_are_exact :: proc(q, w: ^Rune_Class_Data) -> bool
  // Compile for `text.regex.compiler`. Updates `c.class_data` and `c.flags`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/regex/compiler/compiler.odin#L382)
  compile :: proc(tree: Node, flags: common.Flags) -> (code: Program, class_data: [dynamic]Rune_Class_Data, err: Error)
  // Generate code for `text.regex.compiler`. Usage: `regex_compiler.generate_code(c, node)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/regex/compiler/compiler.odin#L161)
  generate_code :: proc(c: ^Compiler, node: Node) -> (code: Program)
  // Read jump targets for `regex_compiler`.
  get_jump_targets :: proc(code: []Opcode) -> (jump_targets: map[int]int)
  // Map all classes for `text.regex.compiler`. Usage: `regex_compiler.map_all_classes(tree, collection)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/regex/compiler/compiler.odin#L96)
  map_all_classes :: proc(tree: Node, collection: ^[dynamic]Rune_Class_Data)
  // Sum the diagonal entries of the matrix.
  trace :: proc(w: io.Writer, code: []Opcode)
