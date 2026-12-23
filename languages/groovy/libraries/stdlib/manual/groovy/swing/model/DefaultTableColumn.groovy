import groovy.swing.model.DefaultTableColumn;

/** Use `groovy.swing.model.DefaultTableColumn` to access these members. */
class DefaultTableColumn {

  /** Call `DefaultTableColumn.getType()`. */
  Class getType();

  /** Evaluates the value of a cell */
  Object getValue(Object row, int rowIndex, int columnIndex);

  /** Returns the value model used by this column. */
  ValueModel getValueModel();

  /** Writes a cell value through the backing value model. */
  void setValue(Object row, Object value, int rowIndex, int columnIndex);

  /** Returns a debug-friendly description of this column and its backing value model. */
  String toString();

}
