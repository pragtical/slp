import groovy.swing.impl.ClosureCellEditor;

/** Use `groovy.swing.impl.ClosureCellEditor` to access these members. */
class ClosureCellEditor {

  /** Returns the value supplied by the configured editor value closure. */
  @OverrideObject getCellEditorValue();

  /** Prepares the editor context for table editing and returns the editor component. */
  @OverrideComponent getTableCellEditorComponent(JTable table, Object value, boolean isSelected, int row, int column);

  /** Prepares the editor context for tree editing and returns the editor component. */
  Component getTreeCellEditorComponent(JTree tree, Object value, boolean isSelected, boolean expanded, boolean leaf, int row);

  /** Dispatches method invocations to registered callbacks before falling back to the normal meta-class lookup. */
  @OverrideObject invokeMethod(String name, Object args);

  /** Sets the closure used to extract the editor value. */
  void setEditorValue(Closure editorValue);

  /** Sets the closure used to prepare the editor component. */
  void setPrepareEditor(Closure prepareEditor);

}
