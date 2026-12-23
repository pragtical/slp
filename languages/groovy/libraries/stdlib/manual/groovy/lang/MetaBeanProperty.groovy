import groovy.lang.MetaBeanProperty;

/** Use `groovy.lang.MetaBeanProperty` to access these members. */
class MetaBeanProperty {

  /** Gets the field of this property. */
  CachedField getField();

  /** Gets the getter method of this property. */
  MetaMethod getGetter();

  /** Gets the visibility modifiers of the property as defined by the getter, setter and field. */
  int getModifiers();

  /** Gets the property of the given object. */
  Object getProperty(Object object);

  /** Gets the setter method of this property. */
  MetaMethod getSetter();

  /** Sets the field of this property. */
  void setField(CachedField field);

  /** Sets the property on the given object to the new value. */
  void setProperty(Object object, Object newValue);

}
