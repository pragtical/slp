import groovy.swing.table.TableSorter;

/** Use `groovy.swing.table.TableSorter` to access these members. */
class TableSorter {

  /** Installs a header listener that resorts the table when a column header is clicked. */
  void addMouseListenerToHeaderInTable(JTable table);

  /** Verifies that the cached index mapping still matches the delegate model. */
  void checkModel();

  /** Compares two source rows using the active sort columns. */
  int compare(int row1, int row2);

  /** Compares two source rows using the values from the supplied column. */
  int compareRowsByColumn(int row1, int row2, int column);

  /** Returns the value from the source row mapped to the supplied view row. */
  Object getValueAt(int aRow, int aColumn);

  /** Sorts the row mapping using a simple quadratic algorithm. */
  void n2sort();

  /** Rebuilds the row index mapping to match the current delegate row count. */
  void reallocateIndexes();

  /** Replaces the wrapped model and rebuilds the cached row index mapping. */
  void setModel(TableModel model);

  /** Writes a value to the source row mapped from the supplied view row. */
  void setValueAt(Object aValue, int aRow, int aColumn);

  /** Performs a stable merge sort over the cached row mapping. */
  void shuttlesort(int[] from, int[] to, int low, int high);

  /** Sorts the cached row mapping using the currently configured sort columns. */
  void sort(Object sender);

  /** Sorts the table by the supplied model column in ascending order. */
  void sortByColumn(int column);

  /** Sorts the table by the supplied model column and direction. */
  void sortByColumn(int column, boolean ascending);

  /** Swaps two entries in the cached row mapping. */
  void swap(int i, int j);

  /** Rebuilds the cached row mapping after any delegate table-model change. */
  void tableChanged(TableModelEvent e);

}
