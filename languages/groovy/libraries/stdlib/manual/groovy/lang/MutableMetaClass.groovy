import groovy.lang.MutableMetaClass;

/** Use `groovy.lang.MutableMetaClass` to access these members. */
class MutableMetaClass {

  /** Adds a new MetaBeanProperty to the MetaClass. This is only possible as long as initialise was not called. */
  void addMetaBeanProperty(MetaBeanProperty metaBeanProperty);

  /** Adds a new MetaMethod to the MetaClass. This is only possible as long as initialise was not called. */
  void addMetaMethod(MetaMethod metaMethod);

  /** adds a new instance method to this MetaClass. Instance methods are able to overwrite the original methods of the class. Calling this method should not be done after initialise was called. */
  void addNewInstanceMethod(Method method);

  /** adds a new static method to this MetaClass. This is only possible as long as initialise was not called. */
  void addNewStaticMethod(Method method);

  /** Return whether the MetaClass has been modified or not */
  boolean isModified();

}
