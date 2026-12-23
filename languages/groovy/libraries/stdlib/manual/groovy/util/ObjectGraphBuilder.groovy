import groovy.util.ObjectGraphBuilder;

/** Use `groovy.util.ObjectGraphBuilder` to access these members. */
class ObjectGraphBuilder {

  /** &copy; 2003-2022 The Apache Software FoundationLicensed under the Apache license. https://docs.groovy-lang.org/6.0.1/html/gapi/groovy/util/ObjectGraphBuilder.ChildPropertySetter.html */
  void setChild(Object parent, Object child, String parentName, String propertyName);

  /** &copy; 2003-2022 The Apache Software FoundationLicensed under the Apache license. https://docs.groovy-lang.org/6.0.1/html/gapi/groovy/util/ObjectGraphBuilder.ClassNameResolver.html */
  String resolveClassname(String classname);

  /** * Returns the name of the property that will identify the node. * * */
  String getIdentifierFor(String nodeName);

  /** * Create a new instance of Class klass. * * */
  Object newInstance(Class klass, Map attributes);

  /** * Returns the name of the property that references another node. * * */
  String getReferenceFor(String nodeName);

  /** Handles the common English regular plurals with the following rules. */
  String resolveChildRelationName(String parentName, Object parent, String childName, Object child);

  /** Follow the most conventional pattern, returns the parentName unchanged. */
  String resolveParentRelationName(String parentName, Object parent, String childName, Object child);

  /** Returns the current name of the 'bean' node. */
  String getBeanFactoryName();

  /** Returns the current ChildPropertySetter. */
  ObjectGraphBuilder.ChildPropertySetter getChildPropertySetter();

  /** Returns the classLoader used to load a node's class. */
  ClassLoader getClassLoader();

  /** Returns the current ClassNameResolver. */
  ObjectGraphBuilder.ClassNameResolver getClassNameResolver();

  /** Returns the current NewInstanceResolver. */
  ObjectGraphBuilder.NewInstanceResolver getNewInstanceResolver();

  /** Returns the current RelationNameResolver. */
  ObjectGraphBuilder.RelationNameResolver getRelationNameResolver();

  /** Returns true if references can be resolved lazily */
  boolean isLazyReferencesAllowed();

  /** Sets the name for the 'bean' node. */
  void setBeanFactoryName(String beanFactoryName);

  /** Sets the current ChildPropertySetter. It will assign DefaultChildPropertySetter if null. It accepts a ChildPropertySetter instance or a Closure. */
  void setChildPropertySetter(Object childPropertySetter);

  /** Sets the classLoader used to load a node's class. */
  void setClassLoader(ClassLoader classLoader);

  /** Sets the current ClassNameResolver. It will assign DefaultClassNameResolver if null. It accepts a ClassNameResolver instance, a String, a Closure or a Map. */
  void setClassNameResolver(Object classNameResolver);

  /** Sets the current IdentifierResolver. It will assign DefaultIdentifierResolver if null. It accepts a IdentifierResolver instance, a String or a Closure. */
  void setIdentifierResolver(Object identifierResolver);

  /** Sets whether references can be resolved lazily or not. */
  void setLazyReferencesAllowed(boolean lazyReferencesAllowed);

  /** Sets the current NewInstanceResolver. It will assign DefaultNewInstanceResolver if null. It accepts a NewInstanceResolver instance or a Closure. */
  void setNewInstanceResolver(Object newInstanceResolver);

  /** Sets the current ReferenceResolver. It will assign DefaultReferenceResolver if null. It accepts a ReferenceResolver instance, a String or a Closure. */
  void setReferenceResolver(Object referenceResolver);

  /** Sets the current RelationNameResolver. It will assign DefaultRelationNameResolver if null. */
  void setRelationNameResolver(ObjectGraphBuilder.RelationNameResolver relationNameResolver);

}
