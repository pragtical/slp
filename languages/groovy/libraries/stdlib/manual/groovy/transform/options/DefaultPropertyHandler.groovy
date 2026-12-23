import groovy.transform.options.DefaultPropertyHandler;

/** Use `groovy.transform.options.DefaultPropertyHandler` to access these members. */
class DefaultPropertyHandler {

  /** * Validates annotation attributes supported by this handler. * * */
  boolean validateAttributes(AbstractASTTransformation xform, AnnotationNode anno);

  /** * Validates the properties selected for processing. * * */
  boolean validateProperties(AbstractASTTransformation xform, BlockStatement body, ClassNode cNode, List<PropertyNode> props);

}
