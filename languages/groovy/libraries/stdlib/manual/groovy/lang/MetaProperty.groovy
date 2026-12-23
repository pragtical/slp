import groovy.lang.MetaProperty;

/** Use `groovy.lang.MetaProperty` to access these members. */
class MetaProperty {

  /** Gets the name for the getter for this property */
  static String getGetterName(String propertyName, Class type);

  /** Returns the access modifiers. */
  int getModifiers();

  /** Returns the name of the property. */
  String getName();

  /** Call `MetaProperty.getProperty(Object object)`. */
  Object getProperty(Object object);

  /** Gets the setter for the getter for this property. */
  static String getSetterName(String propertyName);

  /** Returns the ntypeame of the property. */
  Class getType();

  /** Sets the property on the given object to the new value. */
  void setProperty(Object object, Object newValue);

}
