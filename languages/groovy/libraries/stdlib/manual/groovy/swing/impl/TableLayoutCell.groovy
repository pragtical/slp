import groovy.swing.impl.TableLayoutCell;

/** Use `groovy.swing.impl.TableLayoutCell` to access these members. */
class TableLayoutCell {

  /** Adds the component rendered by this table cell and registers the cell with its parent row. */
  void addComponent(Component component);

  /** Returns the number of columns spanned by this cell. */
  int getColspan();

  /** Returns the component currently rendered by this cell. */
  Component getComponent();

  /** Call `TableLayoutCell.getConstraints()`. */
  GridBagConstraints getConstraints();

  /** Returns the number of rows spanned by this cell. */
  int getRowspan();

  /** Returns the colfill. */
  boolean isColfill();

  /** Returns the rowfill. */
  boolean isRowfill();

  /** Sets the horizontal alignment to a case insensitive value of {LEFT, CENTER, RIGHT} */
  void setAlign(String align);

  /** Sets whether or not this column should allow its component to stretch to fill the space available */
  void setColfill(boolean colfill);

  /** Sets the number of columns that this cell should span. The default value is 1 */
  void setColspan(int colspan);

  /** Sets whether or not this row should allow its component to stretch to fill the space available */
  void setRowfill(boolean rowfill);

  /** Sets the number of rows that this cell should span. The default value is 1 */
  void setRowspan(int rowspan);

  /** Sets the vertical alignment to a case insensitive value of {TOP, MIDDLE, BOTTOM} */
  void setValign(String valign);

}
