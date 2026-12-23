import groovy.inspect.Inspector;

/** Use `groovy.inspect.Inspector` to access these members. */
class Inspector {

  /** Get the Class Properties of the object under inspection. */
  String[] getClassProps();

  /** Get info about instance and class Methods that are dynamically added through Groovy. */
  Object[] getMetaMethods();

  /** Get info about instance and class Methods that are dynamically added through Groovy. */
  Tuple2[] getMetaMethodsWithInfo();

  /** Get info about usual Java instance and class Methods as well as Constructors. */
  Object[] getMethods();

  /** Get info about usual Java instance and class Methods as well as Constructors. */
  Tuple2[] getMethodsWithInfo();

  /** Gets the object being inspected. */
  Object getObject();

  /** Gets properties together with their values and formatted metadata. */
  Object[] getPropertiesWithInfo();

  /** Get info about Properties (Java and Groovy alike). */
  Object[] getPropertyInfo();

  /** Get info about usual Java public fields incl. constants. */
  Object[] getPublicFields();

  /** Indicates whether the inspected type implements GroovyObject. */
  boolean isGroovy();

  /** Compares its two arguments for order. Returns a negative integer, zero, or a positive integer as the first argument is less than, equal to, or greater than the second. */
  int compare(Object a, Object b);

  /** Prints member information to System.out. */
  static void print(Object[] memberInfo);

  /** Returns the class name without its package prefix. */
  static String shortName(Class clazz);

  /** Sorts member information using the default comparator. */
  static Collection sort(List<Object> memberInfo);

  /** Sorts member information using the supplied comparator. */
  static Collection sort(List<Object> memberInfo, Comparator<Object> comparator);

}
