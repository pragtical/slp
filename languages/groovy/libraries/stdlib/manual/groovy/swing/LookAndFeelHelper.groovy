import groovy.swing.LookAndFeelHelper;

/** Use `groovy.swing.LookAndFeelHelper` to access these members. */
class LookAndFeelHelper {

  /** Registers an alias for a look and feel implementation class. */
  String addLookAndFeelAlias(String alias, String className);

  /** Registers a handler for a custom look and feel attribute. */
  String addLookAndFeelAttributeHandler(String className, String attr, Closure handler);

  /** Finds the first available Aqua look and feel implementation. */
  static String getAquaLAFName();

  /** Returns the shared helper instance. */
  static LookAndFeelHelper getInstance();

  /** Finds the first available Nimbus look and feel implementation. */
  static String getNimbusLAFName();

  /** Finds the first available Substance look and feel implementation. */
  static String getSubstanceLAFName();

  /** Indicates that look and feel helper nodes are always leaf nodes. */
  boolean isLeaf();

  /** Creates or updates the current look and feel from the supplied value and attributes. */
  LookAndFeel lookAndFeel(Object value, Map attributes, Closure initClosure);

}
