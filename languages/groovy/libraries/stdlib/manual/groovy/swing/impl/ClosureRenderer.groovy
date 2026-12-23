import groovy.swing.impl.ClosureRenderer;

/** Use `groovy.swing.impl.ClosureRenderer` to access these members. */
class ClosureRenderer {

  /** Returns the renderer children exposed to the update closure. */
  List getChildren();

  /** Returns the current column index. */
  int getColumn();

  /** Returns the current list being rendered. */
  JList getList();

  /** Prepares list-rendering state and delegates component creation to render(). */
  Component getListCellRendererComponent(JList list, Object value, int index, boolean isSelected, boolean cellHasFocus);

  /** Returns the current row index. */
  int getRow();

  /** Returns the current table being rendered. */
  JTable getTable();

  /** Prepares table-rendering state and delegates component creation to render(). */
  Component getTableCellRendererComponent(JTable table, Object value, boolean isSelected, boolean hasFocus, int row, int column);

  /** Returns the current tree being rendered. */
  JTree getTree();

  /** Prepares tree-rendering state and delegates component creation to render(). */
  Component getTreeCellRendererComponent(JTree tree, Object value, boolean selected, boolean expanded, boolean leaf, int row, boolean hasFocus);

  /** Returns the update closure invoked during rendering. */
  Closure getUpdate();

  /** Returns the current cell value. */
  Object getValue();

  /** Returns whether the default renderer was used as the base renderer. */
  boolean isDefaultRenderer();

  /** Returns whether the current tree node is expanded. */
  boolean isExpanded();

  /** Returns whether the current cell has focus. */
  boolean isFocused();

  /** Returns whether the current tree node is a leaf. */
  boolean isLeaf();

  /** Returns whether the current cell is selected. */
  boolean isSelected();

  /** Returns whether table rendering uses the table-header renderer. */
  boolean isTableHeader();

  /** Configures whether table rendering should use the table-header renderer. */
  void setTableHeader(boolean tableHeader);

  /** Sets the update closure invoked during rendering. */
  void setUpdate(Closure update);

}
