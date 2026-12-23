import groovy.lang.PropertyValue;

/** Use `groovy.lang.PropertyValue` to access these members. */
class PropertyValue {

  /** Returns the property name. */
  String getName();

  /** Returns the property type. */
  Class getType();

  /** Returns the current property value. */
  Object getValue();

  /** Sets the property value. */
  void setValue(Object value);

}
