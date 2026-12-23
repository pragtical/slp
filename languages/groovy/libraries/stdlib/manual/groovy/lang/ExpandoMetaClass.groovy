import groovy.lang.ExpandoMetaClass;

/** Use `groovy.lang.ExpandoMetaClass` to access these members. */
class ExpandoMetaClass {

  /** Call `ExpandoMetaClass.addMixinClass(MixinInMetaClass mixin)`. */
  boolean addMixinClass(MixinInMetaClass mixin);

  /** Returns the mixed-in view of an object for the requested mixin type. */
  Object castToMixedType(Object obj, Class type);

  /** Executes the expando definition DSL against this meta class. */
  ExpandoMetaClass define(@ClosureParams(value=SimpleType.class, options="java.lang.Object")@DelegatesTo(value=DefiningClosure.class, strategy=Closure.DELEGATE_ONLY)Closure closure);

  /** Call to disable the global use of ExpandoMetaClass */
  static void disableGlobally();

  /** Call to enable global use of ExpandoMetaClass within the registry. This has the advantage that inheritance will function correctly and metaclass modifications will also apply to existing objects, but has a higher memory usage on the JVM than normal Groovy */
  static void enableGlobally();

  /** Appends a constructor definition using the << DSL operator. */
  Object leftShift(Closure c);

  /** * Retrieves a property value. * * */
  Object getProperty(String property);

  /** Returns the expando member name currently being configured. */
  String getPropertyName();

  /** Indicates whether this helper is defining static members. */
  boolean isStatic();

  /** Appends a new expando method definition using the << DSL operator. */
  Object leftShift(Object arg);

  /** * Sets the given property to the new value. * * */
  void setProperty(String property, Object newValue);

  /** * Searches for a matching mixin method. * * */
  MetaMethod findMixinMethod(String methodName, Class[] arguments);

  /** Returns a list of expando MetaMethod instances added to this ExpandoMetaClass */
  List<MetaMethod> getExpandoMethods();

  /** Returns a list of MetaBeanProperty instances added to this ExpandoMetaClass */
  Collection<MetaProperty> getExpandoProperties();

  /** Returns the subclass-scoped expando methods registered on this meta class. */
  Collection getExpandoSubclassMethods();

  /** Call `ExpandoMetaClass.getJavaClass()`. */
  Class getJavaClass();

  /** * Returns the metaclass for a given class. * * */
  MetaClass getMetaClass();

  /** Looks up an existing MetaProperty by name */
  MetaProperty getMetaProperty(String name);

  /** Overrides the behavior of parent getMethods() method to make MetaClass aware of added Expando methods */
  List<MetaMethod> getMethods();

  /** * Returns the available properties for this type. * * */
  List<MetaProperty> getProperties();

  /** Overrides default implementation just in case getProperty method has been overridden by ExpandoMetaClass */
  Object getProperty(Class sender, Object object, String name, boolean useSuper, boolean fromInsideClass);

  /** Overrides default implementation just in case getProperty method has been overridden by ExpandoMetaClass */
  Object getProperty(Object object, String name);

  /** Returns a property name equivalent for the given setter name or null if it is not a getter */
  String getPropertyForSetter(String setterName);

  /** Whether this metaclass has a custom invokeMethod registration. */
  boolean hasCustomInvokeMethod();

  /** * indicates is the metaclass method invocation for static methods is done * through a custom invoker object. * * */
  boolean hasCustomStaticInvokeMethod();

  /** Checks whether a MetaMethod for the given name and arguments exists */
  boolean hasMetaMethod(String name, Class[] args);

  /** Returns true if the MetaClass has the given property */
  boolean hasMetaProperty(String name);

  /** * Complete the initialisation process. After this method * is called no methods should be added to the metaclass. * Invocation of methods or access to fields/properties is * forbidden unless this method is called. This method * should contain any initialisation code, taking a longer * time to complete. An example is the creation of the * Reflector. It is suggested to synchronize this * method. */
  void initialize();

  /** * Invokes a constructor for the given arguments. The MetaClass will attempt to pick the best argument which * matches the types of the objects passed within the arguments array * * */
  Object invokeConstructor(Object[] arguments);

  /** Overrides default implementation just in case invokeMethod has been overridden by ExpandoMetaClass */
  Object invokeMethod(Class sender, Object object, String methodName, Object[] originalArguments, boolean isCallToSuper, boolean fromInsideClass);

  /** * Invokes the given method. * * */
  Object invokeMethod(String name, Object args);

  /** Overrides default implementation just in case a static invoke method has been set on ExpandoMetaClass */
  Object invokeStaticMethod(Object object, String methodName, Object[] arguments);

  /** * Returns whether this MetaClassImpl has been modified. Since MetaClassImpl * is not designed for modification this method always returns false * * */
  boolean isModified();

  /** Determines whether the supplied method signature represents a Groovy bean setter. */
  boolean isSetter(String name, CachedClass[] args);

  /** Checks whether a property name is available for the expando DSL. */
  static boolean isValidExpandoProperty(String property);

  /** Called from ExpandoMetaClassCreationHandle in the registry if it exists to set up inheritance handling */
  void refreshInheritedMethods(Set modifiedSuperExpandos);

  /** Registers a new bean property. */
  void registerBeanProperty(String property, Object newValue);

  /** Registers a new instance method. */
  void registerInstanceMethod(MetaMethod metaMethod);

  /** Registers a new instance method. */
  void registerInstanceMethod(String name, Closure closure);

  /** Registers a subclass-scoped meta method. */
  void registerSubclassInstanceMethod(MetaMethod metaMethod);

  /** Registers an instance method contribution that only applies to the supplied subclass. */
  void registerSubclassInstanceMethod(String name, Class klazz, Closure closure);

  /** * This is a helper method which is used only by indy. It is for internal use. * * */
  MetaMethod retrieveConstructor(Object[] args);

  /** * Allows the MetaClass to be replaced with a derived implementation. * * */
  void setMetaClass(MetaClass metaClass);

  /** &copy; 2003-2022 The Apache Software FoundationLicensed under the Apache license. https://docs.groovy-lang.org/6.0.1/html/gapi/groovy/lang/ExpandoMetaClass.html */
  void setProperty(Class sender, Object object, String name, Object newValue, boolean useSuper, boolean fromInsideClass);

}
