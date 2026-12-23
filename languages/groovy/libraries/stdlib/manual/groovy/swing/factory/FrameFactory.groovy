import groovy.swing.factory.FrameFactory;

/** Use `groovy.swing.factory.FrameFactory` to access these members. */
class FrameFactory {

  /** Creates the node handled by this factory. */
  Object newInstance(FactoryBuilderSupport builder, Object name, Object value, Map attributes);

  /** Attaches a child node to its parent. */
  void setChild(FactoryBuilderSupport build, Object parent, Object child);

}
