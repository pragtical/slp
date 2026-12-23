import groovy.console.ui.ButtonOrTextEditor;

/** Use `groovy.console.ui.ButtonOrTextEditor` to access these members. */
class ButtonOrTextEditor {

  /** Returns the current editor component. */
  @OverrideObject getCellEditorValue();

  /** Returns an editor component that matches the current cell value. */
  @OverrideComponent getTableCellEditorComponent(JTable table, Object value, boolean isSelected, int row, int column);

}
