import groovy.console.ui.text.TextUndoManager;

/** Use `groovy.console.ui.text.TextUndoManager` to access these members. */
class TextUndoManager {

  /** Registers a listener for undo/redo state changes. */
  void addPropertyChangeListener(PropertyChangeListener pcl);

  /** Sends die to each subedit, in the reverse of the order that they were added. */
  void die();

  /** Empties the undo manager sending each edit a die message in the process. */
  void discardAllEdits();

  /** Indicates whether the document differs from the last reset point. */
  boolean hasChanged();

  /** Redoes the appropriate edits. If end has been invoked this calls through to the superclass. Otherwise this invokes redo on all edits between the index of the next edit and the next significant edit, updating the index of the next edit appropriately. */
  void redo();

  /** Removes a listener for undo/redo state changes. */
  void removePropertyChangeListener(PropertyChangeListener pcl);

  /** Marks the current undo position as the unmodified state. */
  void reset();

  /** Toggle recording of undoable edits. Used to suppress capture of programmatic style changes (e.g. a theme switch re-parsing the document) that shouldn't be reachable via user-initiated Undo. */
  void setRecording(boolean recording);

  /** Undoes the appropriate edits. If end has been invoked this calls through to the superclass, otherwise this invokes undo on all edits between the index of the next edit and the last significant edit, updating the index of the next edit appropriately. */
  void undo();

  /** An UndoableEditListener method. This invokes addEdit with e.getEdit(). */
  void undoableEditHappened(UndoableEditEvent uee);

}
