import groovy.swing.table.TableMap;

/** Use `groovy.swing.table.TableMap` to access these members. */
class TableMap {

  /** Returns the delegate column class for the supplied index. */
  Class getColumnClass(int aColumn);

  /** Returns the current column count from the wrapped model. */
  int getColumnCount();

  /** Returns the delegate column name for the supplied index. */
  String getColumnName(int aColumn);

  /** Returns the wrapped table model. */
  TableModel getModel();

  /** Returns the current row count from the wrapped model. */
  int getRowCount();

  /** Returns the value from the wrapped model at the supplied coordinates. */
  Object getValueAt(int aRow, int aColumn);

  /** Indicates whether the delegate model allows editing for the supplied cell. */
  boolean isCellEditable(int row, int column);

  /** Replaces the wrapped table model and starts listening for its change events. */
  void setModel(TableModel model);

  /** Writes a value through to the wrapped model. */
  void setValueAt(Object aValue, int aRow, int aColumn);

  /** Forwards model change notifications to this table model's listeners. */
  void tableChanged(TableModelEvent e);

}
