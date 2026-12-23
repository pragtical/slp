import groovy.console.ui.Console;

/** Use `groovy.console.ui.Console` to access these members. */
class Console {

  /** Adds a directory to the shell classpath. */
  void addClasspathDir(EventObject evt);

  /** Adds jar files to the shell classpath. */
  void addClasspathJar(EventObject evt);

  /** Adds a history record and trims the list to the configured maximum size. */
  void addToHistory(Object record);

  /** Appends an embedded component to the output pane. */
  void appendOutput(Component component, AttributeSet style);

  /** Appends a window description to the output pane. */
  void appendOutput(Window window, AttributeSet style);

  /** Appends an object's string form to the output pane. */
  void appendOutput(Object object, AttributeSet style);

  /** Appends plain text to the output pane. */
  void appendOutput(String text, AttributeSet style);

  /** Appends an embedded icon to the output pane. */
  void appendOutput(Icon icon, AttributeSet style);

  /** Appends text and preserves compact line spacing in the output pane. */
  void appendOutputLines(Object text, Object style);

  /** Appends text to the output pane, forcing a preceding line break. */
  void appendOutputNl(Object text, Object style);

  /** Appends a stack trace, hyperlinking script line references when possible. */
  void appendStacktrace(Object text);

  /** Applies a toolbar icon size and refreshes the toolbar. */
  void applyIconSize(int size);

  /** Prompts to interrupt the running script before exiting. */
  Object askToInterruptScript();

  /** Prompts to save unsaved changes before an operation proceeds. */
  boolean askToSaveFile();

  /** Toggles whether output is cleared before each run or compile. */
  void autoClearOutput(EventObject evt);

  /** Emits the platform default warning beep. */
  void beep();

  /** Refreshes the shell bindings that expose the last result and result history. */
  void bindResults();

  /** Toggles whether stderr is captured by all console windows. */
  static void captureStdErr(EventObject evt);

  /** Toggles whether stdout is captured by all console windows. */
  static void captureStdOut(EventObject evt);

  /** Updates cached selection bounds and the row/column display. */
  void caretUpdate(CaretEvent e);

  /** Clears the shell binding and starts a fresh script context. */
  void clearContext(EventObject evt);

  /** Clears all text from the output pane. */
  void clearOutput(EventObject evt);

  /** Closes the optional output log writer. */
  void closeOutputPrintWriter();

  /** Comments or uncomments the current line selection. */
  void comment(EventObject evt);

  /** Compiles the current editor contents as Java source. */
  void compileAsJava(EventObject evt);

  /** Reports successful compilation without execution. */
  Object compileFinishNormal();

  /** Compiles the current editor contents without running them. */
  void compileScript(EventObject evt, Console.SourceType st);

  /** No-op component listener implementation. */
  void componentHidden(ComponentEvent e);

  /** No-op component listener implementation. */
  void componentMoved(ComponentEvent e);

  /** Persists component dimensions when the editor or frame is resized. */
  void componentResized(ComponentEvent e);

  /** No-op component listener implementation. */
  void componentShown(ComponentEvent e);

  /** Copies the current selection from the focused text component. */
  void copy(EventObject evt);

  /** Opens the configured output log file in append mode. */
  void createOutputPrintWriter(File outputFile);

  /** Cuts the current editor selection. */
  void cut(EventObject evt);

  /** Advances to the next available theme mode. */
  void cycleTheme(EventObject evt);

  /** Switches the console to the bundled dark theme. */
  void darkTheme(EventObject evt);

  /** Toggles whether output is shown in a detached window. */
  void detachedOutput(EventObject evt);

  /** Interrupts the currently running script thread, if any. */
  void doInterrupt(EventObject evt);

  /** Call `Console.dot(CaretEvent e)`. */
  @CompileStaticint dot(CaretEvent e);

  /** Closes this console after offering to interrupt and save. */
  boolean exit(EventObject evt);

  /** Handles desktop quit requests by delegating to exit. */
  void exitDesktop(EventObject evt, Object quitResponse);

  /** Resets the editor to a new unsaved script. */
  void fileNewFile(EventObject evt);

  /** Opens another console window seeded with the current binding variables. */
  void fileNewWindow(EventObject evt);

  /** Prompts for a script file and loads it into the editor. */
  void fileOpen(EventObject evt);

  /** Saves the current script, prompting for a file when needed. */
  boolean fileSave(EventObject evt);

  /** Saves the current script under a newly selected file name. */
  boolean fileSaveAs(EventObject evt);

  /** Shows the find dialog. */
  void find(EventObject evt);

  /** Repeats the previous find operation in the forward direction. */
  void findNext(EventObject evt);

  /** Repeats the previous find operation in the reverse direction. */
  void findPrevious(EventObject evt);

  /** Reports a compilation or execution failure in the output pane. */
  Object finishException(Throwable t, boolean executing);

  /** Reports successful execution and publishes the resulting value. */
  Object finishNormal(Object result, Long elapsedTime);

  /** Tracks the last focused text component for copy and select-all actions. */
  void focusGained(FocusEvent e);

  /** No-op focus listener implementation. */
  void focusLost(FocusEvent e);

  /** Toggles whether full stack traces are reported for failures. */
  void fullStackTraces(EventObject evt);

  /** Returns the identifier used by output interceptors for this console. */
  int getConsoleId();

  /** Returns the current toolbar icon size. */
  int getCurrentIconSize();

  /** Returns the most recent non-null result from execution history. */
  Object getLastResult();

  /** Returns the icon used for AST and object browser tree nodes. */
  static Icon getNodeIcon();

  /** Clears and then hides the detached output window. */
  void hideAndClearOutputWindow(EventObject evt);

  /** Hides the detached output window when detached mode is enabled. */
  void hideOutputWindow(EventObject evt);

  /** Moves forward in command history. */
  void historyNext(EventObject evt);

  /** Moves backward in command history. */
  void historyPrev(EventObject evt);

  /** Moves the editor caret to the source position on an activated output link. The position is the link element's attribute. The href is not interpreted: mouse and keyboard activation both supply the character element, while a raw href cannot carry a column and still be a legal URL. */
  void hyperlinkUpdate(HyperlinkEvent e);

  /** Inserts text into a document and optionally mirrors it to the output log file. */
  void insertString(Document doc, int offset, String text, AttributeSet attributeSet, boolean outputToFile);

  /** Opens the AST browser for the current editor contents. */
  void inspectAst(EventObject evt);

  /** Opens the CST viewer for the current editor contents. */
  void inspectCst(EventObject evt);

  /** Opens the object browser for the last non-null result. */
  void inspectLast(EventObject evt);

  /** Opens the lexer token inspector for the current editor contents. */
  void inspectTokens(EventObject evt);

  /** Opens the object browser for the current shell variables. */
  void inspectVariables(EventObject evt);

  /** Starts interceptors that route standard output and error into the console. */
  void installInterceptor();

  /** Invokes a text action against the active source component when present. */
  void invokeTextAction(Object evt, Object closure, Object area);

  /** Returns whether toolbar icons follow the editor font size. */
  boolean isScaleIconsWithFont();

  /** Switches toolbar icons to the large preset. */
  void largeIcons(EventObject evt);

  /** Increases the editor font size. */
  void largerFont(EventObject evt);

  /** Switches the console to the bundled light theme. */
  void lightTheme(EventObject evt);

  /** Displays the current shell classpath in a dialog. */
  void listClasspath(EventObject evt);

  /** Loads the configured output size limit, honoring the system property override. */
  int loadMaxOutputChars();

  /** Loads the supplied script file into the editor. */
  void loadScriptFile(File file);

  /** Toggles whether the console reruns unchanged scripts after a delay. */
  void loopMode(EventObject evt);

  /** Launches the console application from the command line. */
  static void main(Object args);

  /** Call `Console.mark(CaretEvent e)`. */
  @CompileStaticint mark(CaretEvent e);

  /** Recreates the Groovy shell for a new script context. */
  void newScript(ClassLoader parent, Binding binding);

  /** Switches toolbar icons to the normal preset. */
  void normalIcons(EventObject evt);

  /** Routes captured stderr to the owning console or every console window. */
  static boolean notifySystemErr(int consoleId, String str);

  /** Routes captured stdout to the owning console or every console window. */
  static boolean notifySystemOut(int consoleId, String str);

  /** Toggles the input/output split orientation. */
  void orientationVertical(EventObject evt);

  /** HTMLEditorKit scales FontSize values up by ~4/3 (pt→px at 96/72); compensate so the output pane visually matches the input pane. */
  static int outputFontSizeFor(int inputFontSize);

  /** Pastes clipboard text into the input editor. */
  void paste(EventObject evt);

  /** Shows the console preferences dialog. */
  void preferences(EventObject evt);

  /** Prints the input editor contents. */
  void print(EventObject evt);

  /** Reapplies the current theme and retints console components. */
  void reapplyTheme();

  /** Redoes the most recently undone edit in the input editor. */
  void redo(EventObject evt);

  /** Reloads theme definitions and reapplies the active theme. */
  void reloadThemes();

  /** Shows the replace dialog. */
  void replace(EventObject evt);

  /** Builds and shows the console UI using default delegates. */
  void run();

  /** Builds and shows the console UI using the supplied Swing delegates. */
  void run(Map defaults);

  /** Compiles and runs the current editor contents as Java source. */
  void runJava(EventObject evt);

  /** Compiles and runs the current editor contents. */
  void runScript(EventObject evt, Console.SourceType st);

  /** Compiles and runs the current selection as Java source. */
  void runSelectedJava(EventObject evt);

  /** Compiles and runs only the current editor selection. */
  void runSelectedScript(EventObject evt, Console.SourceType st);

  /** Toggles whether scripts are saved before they run. */
  void saveOnRun(EventObject evt);

  /** Toggles whether toolbar icons track the editor font size. */
  void scaleIconsWithFont(EventObject evt);

  /** Selects all text in the focused text component. */
  void selectAll(EventObject evt);

  /** Expands the selection from word to line to surrounding block. */
  void selectBlock(EventObject evt);

  /** Opens a file chooser and returns the selected script file. */
  Object selectFilename(Object name);

  /** Marks the editor dirty state and refreshes save affordances. */
  void setDirty(boolean newDirty);

  /** Updates output mirroring preferences and recreates the log writer if needed. */
  void setOutputPreferences(boolean useOutputFile, File outputFile);

  /** Updates the cached caret row and column display. */
  void setRowNumAndColNum();

  /** Persists whether toolbar icons track the editor font size. */
  void setScaleIconsWithFont(boolean enabled);

  /** Prompts for space-separated script arguments used by future runs. */
  void setScriptArgs(EventObject evt);

  /** Adds a variable to the shell binding. */
  void setVariable(String name, Object value);

  /** Shows the about dialog for the console. */
  void showAbout(EventObject evt);

  /** Shows the standard script-compiling status message. */
  void showCompilingMessage();

  /** Shows the standard script-executing status message. */
  void showExecutingMessage();

  /** Updates the status bar with the supplied message. */
  void showMessage(String message);

  /** Shows the detached output window when detached mode is enabled. */
  void showOutputWindow(EventObject evt);

  /** Toggles whether executed source text is echoed to the output pane. */
  void showScriptInOutput(EventObject evt);

  /** Toggles toolbar visibility and persists the selection. */
  void showToolbar(EventObject evt);

  /** Decreases the editor font size. */
  void smallerFont(EventObject evt);

  /** Switches toolbar icons to the small preset. */
  void smallIcons(EventObject evt);

  /** Switches between smart and regex-based syntax highlighters. */
  void smartHighlighter(EventObject evt);

  /** Switches the console to follow the operating system theme. */
  void systemTheme(EventObject evt);

  /** Toggles the @ThreadInterrupt transform for future scripts. */
  void threadInterruption(EventObject evt);

  /** Undoes the most recent edit in the input editor. */
  void undo(EventObject evt);

  /** Updates the main window title to reflect the current script and dirty state. */
  void updateTitle();

  /** Toggles whether results are transformed before display. */
  void visualizeScriptResults(EventObject evt);

}
