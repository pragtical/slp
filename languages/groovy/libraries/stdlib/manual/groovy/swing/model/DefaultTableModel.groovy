import groovy.swing.model.DefaultTableModel;

/** Use `groovy.swing.model.DefaultTableModel` to access these members. */
class DefaultTableModel {

  /** Adds a closure based column to the table */
  DefaultTableColumn addClosureColumn(Object headerValue, Closure readClosure, Closure writeClosure, Class type);

  /** Adds a new column definition to the table */
  void addColumn(DefaultTableColumn column);

  /** Adds a column whose header value is also used as its identifier. */
  DefaultTableColumn addColumn(Object headerValue, ValueModel columnValueModel);

  /** Adds a column definition with an explicit identifier. */
  DefaultTableColumn addColumn(Object headerValue, Object identifier, ValueModel columnValueModel);

  /** Adds a property model column to the table */
  DefaultTableColumn addPropertyColumn(Object headerValue, String property, Class type);

  /** Adds a property model column to the table */
  DefaultTableColumn addPropertyColumn(Object headerValue, String property, Class type, boolean editable);

  /** Returns the declared value type for the supplied column. */
  Class getColumnClass(int columnIndex);

  /** Returns the number of configured columns. */
  int getColumnCount();

  /** Call `DefaultTableModel.getColumnList()`. */
  List getColumnList();

  /** Returns the Swing column model maintained by this table model. */
  TableColumnModel getColumnModel();

  /** Returns the header text for the supplied column. */
  String getColumnName(int columnIndex);

  /** Returns the number of rows currently exposed by the rows model. */
  int getRowCount();

  /** Returns the value model representing the current row object. */
  ValueModel getRowModel();

  /** Returns the model that supplies the backing row collection. */
  ValueModel getRowsModel();

  /** Reads the value for the supplied row and column. */
  Object getValueAt(int rowIndex, int columnIndex);

  /** Indicates whether the supplied cell can be edited through its column model. */
  boolean isCellEditable(int rowIndex, int columnIndex);

  /** Moves a column and then renumbers the model indexes to match the new order. */
  void moveColumn(int columnIndex, int newIndex);

  /** Removes a column and then renumbers the remaining model indexes. */
  void removeColumn(TableColumn column);

  /** Reassigns model indexes to match the current column order. */
  void renumberTableColumns();

  /** Removes a column definition from the table */
  void removeColumn(DefaultTableColumn column);

  /** Writes a value to the supplied row and column when both coordinates are valid. */
  void setValueAt(Object value, int rowIndex, int columnIndex);

}
