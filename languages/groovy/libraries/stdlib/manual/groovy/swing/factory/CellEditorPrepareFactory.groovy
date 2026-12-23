import groovy.swing.factory.CellEditorPrepareFactory;

/** Use `groovy.swing.factory.CellEditorPrepareFactory` to access these members. */
class CellEditorPrepareFactory {

  /** Indicates whether this factory processes child closures itself. */
  boolean isHandlesNodeChildren();

  /** Creates the node handled by this factory. */
  Object newInstance(FactoryBuilderSupport builder, Object name, Object value, Map attributes);

  /** Consumes the child closure for this node. */
  boolean onNodeChildren(FactoryBuilderSupport builder, Object node, Closure childContent);

}
