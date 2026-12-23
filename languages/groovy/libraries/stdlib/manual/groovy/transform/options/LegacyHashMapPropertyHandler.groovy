import groovy.transform.options.LegacyHashMapPropertyHandler;

/** Use `groovy.transform.options.LegacyHashMapPropertyHandler` to access these members. */
class LegacyHashMapPropertyHandler {

  /** * * Validates annotation attributes supported by this handler. * * */
  boolean validateAttributes(AbstractASTTransformation xform, AnnotationNode anno);

  /** * * Validates the properties selected for processing. * * */
  boolean validateProperties(AbstractASTTransformation xform, BlockStatement body, ClassNode cNode, List<PropertyNode> props);

}
