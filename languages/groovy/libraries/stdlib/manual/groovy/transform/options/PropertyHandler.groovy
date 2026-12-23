import groovy.transform.options.PropertyHandler;

/** Use `groovy.transform.options.PropertyHandler` to access these members. */
class PropertyHandler {

  /** Creates the property handler configured for the supplied class. If the class carries a PropertyOptions annotation, the propertyHandler attribute is read and the named handler class is instantiated via its public no-argument constructor; otherwise a DefaultPropertyHandler is returned. A compile error is recorded (and null returned) if the handler cannot be loaded, lacks a no-arg constructor, or is not a PropertyHandler subtype. */
  static PropertyHandler createPropertyHandler(AbstractASTTransformation xform, GroovyClassLoader loader, ClassNode cNode);

  /** Create the getter block used when reading the property including any defensive copying. */
  Statement createPropGetter(PropertyNode pNode);

  /** Create the setter block used when setting the property. Can be null for read-only properties. */
  Statement createPropSetter(PropertyNode pNode);

  /** Validates annotation attributes supported by this handler. */
  boolean validateAttributes(AbstractASTTransformation xform, AnnotationNode anno);

  /** Validates the properties selected for processing. */
  boolean validateProperties(AbstractASTTransformation xform, BlockStatement body, ClassNode cNode, List<PropertyNode> props);

}
