import groovy.swing.impl.TableLayout;

/** Use `groovy.swing.impl.TableLayout` to access these members. */
class TableLayout {

  /** Adds a new cell to the current grid */
  void addCell(TableLayoutCell cell);

  /** Returns the padding applied around each cell. */
  int getCellpadding();

  /** Creates a new row index for child tr tags */
  int nextRowIndex();

  /** Sets the padding applied around each cell. */
  void setCellpadding(int cellpadding);

}
