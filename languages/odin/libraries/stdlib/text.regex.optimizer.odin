import "core:text/regex/optimizer"


// An optimizer for the regular expression AST.
package regex_optimizer
  // Returns `i.lower < j.lower`.
  class_range_sorter :: proc(i, j: Rune_Class_Range) -> bool
  // Optimize for `text.regex.optimizer`. Usage: `regex_optimizer.optimize(tree, flags)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/regex/optimizer/optimizer.odin#L503)
  optimize :: proc(tree: Node, flags: common.Flags) -> (result: Node, changes: int)
  // Optimize subtree for `text.regex.optimizer`. Usage: `regex_optimizer.optimize_subtree(tree, flags)`.
  optimize_subtree :: proc(tree: Node, flags: common.Flags) -> (result: Node, changes: int)
