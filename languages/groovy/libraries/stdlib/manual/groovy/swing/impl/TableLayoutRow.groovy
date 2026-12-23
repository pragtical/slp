import groovy.swing.impl.TableLayoutRow;

/** Use `groovy.swing.impl.TableLayoutRow` to access these members. */
class TableLayoutRow {

  /** Adds a new cell to this row */
  void addCell(TableLayoutCell tag);

  /** Materializes the row into the parent layout by assigning row coordinates to each cell. */
  void addComponentsForRow();

  /** &copy; 2003-2022 The Apache Software FoundationLicensed under the Apache license. https://docs.groovy-lang.org/6.0.1/html/gapi/groovy/swing/impl/TableLayoutRow.html */
  int getRowIndex();

}
