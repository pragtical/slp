import groovy.console.ui.AstBrowser;

/** Use `groovy.console.ui.AstBrowser` to access these members. */
class AstBrowser {

  /** Displays the browser about dialog. */
  void aboutAction(EventObject evt);

  /** Rebuilds the AST tree for the selected compile phase. */
  void compile(Object jTree, String script, int compilePhase);

  /** Copies the current tooltip value to the system clipboard. */
  void copyAction(Object table, MouseEvent me, EventObject evt);

  /** Rebuilds the decompiled source view for the selected compile phase. */
  void decompile(Object phaseId, Object source);

  /** Resets the auxiliary source views to their default placeholder text. */
  void initAuxViews();

  /** Increases the font size used by the browser views. */
  void largerFont(EventObject evt);

  /** Opens the selected value in the object browser. */
  void launch(Object table, Object valueCol, Object pathClosure);

  /** Action handler that delegates to launch(Object, Object, Object). */
  void launchAction(Object table, Object valueCol, Object pathClosure, EventObject evt);

  /** Launches the AST browser for the supplied script file. */
  static void main(Object args);

  /** Creates the table mouse listener used for copy and browse actions. */
  Object mouseListener(int valueCol, Closure pathClosure);

  /** Opens the browser for the supplied script producer. */
  void run(Closure script);

  /** Opens the browser for the supplied script producer. */
  void run(Closure script, String name);

  /** Toggles display of generated closure and lambda classes. */
  void showClosureClasses(EventObject evt);

  /** Toggles display of the generated script class. */
  void showScriptClass(EventObject evt);

  /** Toggles display of the free-form script body. */
  void showScriptFreeForm(EventObject evt);

  /** Toggles visibility of the tree pane. */
  void showTreeView(EventObject evt);

  /** Decreases the font size used by the browser views. */
  void smallerFont(EventObject evt);

}
