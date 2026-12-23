import groovy.swing.factory.BindFactory;

/** Use `groovy.swing.factory.BindFactory` to access these members. */
class BindFactory {

  /** Resolves deferred binding attributes against the current node. */
  Object bindingAttributeDelegate(FactoryBuilderSupport builder, Object node, Object attributes);

  /** Resolves a synthetic trigger binding for the supplied property binding when one is available. */
  TriggerBinding getTriggerBinding(PropertyBinding psb);

  /** Indicates whether this factory processes child closures itself. */
  boolean isHandlesNodeChildren();

  /** Indicates whether nodes created by this factory accept children. */
  boolean isLeaf();

  /** Accepted Properties... group? source ((sourceProperty) | (sourceEvent sourceValue)) (target targetProperty)? (? use default javabeans property if targetProperty is not present?) */
  Object newInstance(FactoryBuilderSupport builder, Object name, Object value, Map attributes);

  /** Handles custom node attributes before default bean processing. */
  boolean onHandleNodeAttributes(FactoryBuilderSupport builder, Object node, Map attributes);

  /** Consumes the child closure for this node. */
  boolean onNodeChildren(FactoryBuilderSupport builder, Object node, Closure childContent);

  /** Finalizes a node after its children have been processed. */
  void onNodeCompleted(FactoryBuilderSupport builder, Object parent, Object node);

}
