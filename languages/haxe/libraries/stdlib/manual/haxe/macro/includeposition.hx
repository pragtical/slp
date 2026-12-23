import haxe.macro.Compiler.IncludePosition;

/** Import `haxe.macro.Compiler.IncludePosition` to access its members. */
class IncludePosition {

  /** Prepend the file content to the body of the top-level closure. */
  var Closure: IncludePosition = "closure"

  /** Directly inject the file content at the call site. */
  var Inline: IncludePosition = "inline"

  /** Prepend the file content to the output file. */
  var Top: IncludePosition = "top"

}
