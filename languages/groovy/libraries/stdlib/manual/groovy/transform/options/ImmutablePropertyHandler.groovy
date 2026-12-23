import groovy.transform.options.ImmutablePropertyHandler;

/** Use `groovy.transform.options.ImmutablePropertyHandler` to access these members. */
class ImmutablePropertyHandler {

  /** * Create the getter block used when reading the property including any defensive copying. * * */
  Statement createPropGetter(PropertyNode pNode);

  /** * Create the setter block used when setting the property. Can be null for read-only properties. * * */
  Statement createPropSetter(PropertyNode pNode);

  /** * Validates annotation attributes supported by this handler. * * */
  boolean validateAttributes(AbstractASTTransformation xform, AnnotationNode anno);

  /** * Validates the properties selected for processing. * * */
  boolean validateProperties(AbstractASTTransformation xform, BlockStatement body, ClassNode cNode, List<PropertyNode> props);

}
