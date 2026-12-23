import groovy.console.ui.AstNodeToScriptAdapter;

/** Use `groovy.console.ui.AstNodeToScriptAdapter` to access these members. */
class AstNodeToScriptAdapter {

  /** This method takes source code, compiles it, then reverses it back to source. */
  String compileToScript(String script, int compilePhase, ClassLoader classLoader, boolean showScriptFreeForm, boolean showScriptClass, CompilerConfiguration config);

  /** Run this class as a script to compile a groovy file and print out the resulting source. */
  static void main(String[] args);

}
