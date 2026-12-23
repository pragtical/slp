import haxe.macro.CompilationServer.ContextOptions;

/** Import `haxe.macro.CompilationServer.ContextOptions` to access its members. */
class ContextOptions {

  /** Affects only the macro context. */
  var MacroContext: ContextOptions = 1

  /** Affects the normal and macro contexts. */
  var NormalAndMacroContext: ContextOptions = 2

  /** Affects only the normal context. */
  var NormalContext: ContextOptions = 0

}
