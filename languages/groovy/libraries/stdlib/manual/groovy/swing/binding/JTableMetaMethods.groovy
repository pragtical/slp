import groovy.swing.binding.JTableMetaMethods;

/** Use `groovy.swing.binding.JTableMetaMethods` to access these members. */
class JTableMetaMethods {

  /** Enhances the table with synthetic element and selection accessors. */
  static void enhanceMetaClass(Object table);

  /** Returns the logical row object for the supplied table row. */
  static Object getElement(JTable table, int row);

}
