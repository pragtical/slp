import groovy.console.ui.ConsoleTextEditor;

/** Use `groovy.console.ui.ConsoleTextEditor` to access these members. */
class ConsoleTextEditor {

  /** Reports whether plain-text clipboard content is currently available. */
  boolean clipBoardAvailable();

  /** Replaces the current syntax highlighter document filter. */
  void enableHighLighter(Class<? extends DocumentFilter> clazz);

  /** Returns the preferred monospaced font family for the editor. */
  String getDefaultFamily();

  /** Returns the action that prints the editor content. */
  Action getPrintAction();

  /** Returns the action that redoes the most recently undone edit. */
  Action getRedoAction();

  /** Returns the wrapped text editor component. */
  TextEditor getTextEditor();

  /** Returns the action that undoes the most recent edit. */
  Action getUndoAction();

  /** Returns the undo manager backing this editor. */
  TextUndoManager getUndoManager();

  /** Re-run the syntax highlighter on the full document so character attributes match the current theme. Undo recording is suppressed so this doesn't pollute the undo/redo stack. Used after undo/redo because UndoableEdits restore attributes captured at edit time, which may no longer match the active theme. */
  void reapplyHighlighting();

  /** Sets the preferred monospaced font family for the editor. */
  void setDefaultFamily(String defaultFamily);

  /** Updates whether the text editor accepts user edits. */
  void setEditable(boolean editable);

  /** Shows or hides the line-number gutter. */
  void setShowLineNumbers(boolean showLineNumbers);

}
