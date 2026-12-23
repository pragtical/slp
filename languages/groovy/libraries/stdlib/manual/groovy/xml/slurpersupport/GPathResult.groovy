import groovy.xml.slurpersupport.GPathResult;

/** Use `groovy.xml.slurpersupport.GPathResult` to access these members. */
class GPathResult {

  /** Provides an Iterator over all the nodes of this GPathResult using a breadth-first traversal. */
  Iterator breadthFirst();

  /** Returns an iterator over the child nodes of this GPathResult. */
  Iterator childNodes();

  /** Returns the children of this GPathResult as a GPathResult object. */
  GPathResult children();

  /** Adds the specified map of prefix to namespace mappings to this GPathResult. Already existing prefixes are overwritten. */
  GPathResult declareNamespace(Map newNamespaceMapping);

  /** Provides an Iterator over all the nodes of this GPathResult using a depth-first traversal. */
  Iterator depthFirst();

  /** Indicates whether some other object is "equal to" this one. */
  boolean equals(Object obj);

  /** Returns the first child of this GPathResult matching the condition(s) specified in the passed closure. */
  GPathResult find(Closure closure);

  /** Returns the children of this GPathResult matching the condition(s) specified in the passed closure. */
  GPathResult findAll(Closure closure);

  /** Supports the range subscript operator for a GPathResult. */
  Object getAt(IntRange range);

  /** Supports the subscript operator for a GPathResult. */
  Object getAt(int index);

  /** Creates a Closure representing the body of this GPathResult. */
  Closure getBody();

  /** Returns the specified Property of this GPathResult. */
  Object getProperty(String property);

  /** Returns a hash code value for the object. This method is supported for the benefit of hash tables such as those provided by HashMap. */
  int hashCode();

  /** Returns true if the GPathResult is empty, i.e. if, and only if, size() is 0. */
  boolean isEmpty();

  /** Returns an iterator over elements of type T. */
  Iterator iterator();

  /** Overloads the left shift operator to provide an easy way to lazily append Objects to this GPathResult. */
  Object leftShift(Object newValue);

  /** Creates a list of objects representing this GPathResult. */
  List list();

  /** Returns the namespace mapped to the specified prefix. */
  String lookupNamespace(String prefix);

  /** Returns the name of this GPathResult. */
  String name();

  /** Returns the raw node iterator backing this lazy result. */
  Iterator nodeIterator();

  /** Returns as GPathResult with the parent nodes of the current GPathResult */
  GPathResult parent();

  /** Returns the parents of this GPathResult as a GPathResult. Warning: The subclasses of this package do not implement this method yet. */
  GPathResult parents();

  /** Delegates to plus(Object) while preserving XmlSlurper replacement semantics for closures. */
  Object plus(Closure newValue);

  /** Lazily adds the specified Object to this GPathResult. */
  Object plus(Object newValue);

  /** Returns the parent of this GPathResult. If this GPathResult has no parent the GPathResult itself is returned. This is no navigation in the XML tree. It is backtracking on the GPath expression chain. It is the behavior of parent() prior to 2.2.0. Backtracking on '..' actually goes down one level in the tree again. find() and findAll() are popped along with the level they have been applied to. */
  GPathResult pop();

  /** A helper method to allow GPathResults to work with subscript operators */
  void putAt(int index, Object newValue);

  /** Replaces the MetaClass of this GPathResult. */
  void setMetaClass(MetaClass metaClass);

  /** Replaces the specified property of this GPathResult with a new value. */
  void setProperty(String property, Object newValue);

  /** Returns the size of this GPathResult. */
  int size();

  /** Returns the text of this GPathResult as a String. */
  String text();

  /** Converts the text of this GPathResult to a BigDecimal object. */
  BigDecimal toBigDecimal();

  /** Converts the text of this GPathResult to a BigInteger object. */
  BigInteger toBigInteger();

  /** Converts the text of this GPathResult to a Boolean object. */
  Boolean toBoolean();

  /** Converts the text of this GPathResult to a Double object. */
  Double toDouble();

  /** Converts the text of this GPathResult to a Float object. */
  Float toFloat();

  /** Converts the text of this GPathResult to an Integer object. */
  Integer toInteger();

  /** Converts the text of this GPathResult to a Long object. */
  Long toLong();

  /** Returns the text of this GPathResult. */
  String toString();

  /** Converts the text of this GPathResult to a URI object. */
  URI toURI();

  /** Converts the text of this GPathResult to a URL object. */
  URL toURL();

}
