import groovy.console.ui.ScriptToTreeNodeAdapter;

/** Use `groovy.console.ui.ScriptToTreeNodeAdapter` to access these members. */
class ScriptToTreeNodeAdapter {

  /** Performs the conversion from script to TreeNode. */
  Object compile(String script, int compilePhase);

  /** Extends the method node property table by adding custom properties. */
  void extendMethodNodePropertyTable(List<List<?>> table, MethodNode node);

  /** Creates a tree node for the supplied AST node. */
  Object make(Object node);

  /** Creates a tree node for a method node with its descriptor metadata. */
  Object make(MethodNode node);

  /** &copy; 2003-2022 The Apache Software FoundationLicensed under the Apache license. https://docs.groovy-lang.org/6.0.1/html/gapi/groovy/console/ui/ScriptToTreeNodeAdapter.html */
  @CompileStaticString toString(Object o);

}
