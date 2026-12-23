import groovy.lang.MetaMethod;

/** Use `groovy.lang.MetaMethod` to access these members. */
class MetaMethod {

  /** Checks that the given parameters are valid to call this method. */
  @Deprecatedpublic void checkParameters(Class[] arguments);

  /** Creates and returns a copy of this object. The precise meaning of "copy" may depend on the class of the object. The general intent is that, for any object x, the expression: */
  Object clone();

  /** Invokes the method this object represents. */
  Object doMethodInvoke(Object object, Object[] arguments);

  /** Gets the class where this method is declared. */
  CachedClass getDeclaringClass();

  /** Returns a descriptor of this method based on the return type and parameters of this method. */
  String getDescriptor();

  /** Returns the modifiers of this method. */
  int getModifiers();

  /** Returns the method name used by Groovy's MOP bridge methods. */
  String getMopName();

  /** Returns the name of this method. */
  String getName();

  /** Returns the return type for this method. */
  Class getReturnType();

  /** Returns the signature of this method. */
  String getSignature();

  /** Invokes this method. */
  Object invoke(Object object, Object[] arguments);

  /** Returns whether this method is abstract. */
  boolean isAbstract();

  /** Returns whether this object is cacheable. */
  boolean isCacheable();

  /** Returns whether this method is interface-default. */
  boolean isDefault();

  /** Returns true if this metamethod represents the same method as the argument. */
  boolean isMethod(MetaMethod method);

  /** Determines if the given method has the same name, parameters, return type and modifiers but may be defined on another type. */
  final boolean isSame(MetaMethod method);

  /** Called when an exception occurs while invoking this method. */
  final RuntimeException processDoMethodInvokeException(Exception e, Object object, Object[] arguments);

  /** Returns a string representation of the object. */
  String toString();

}
