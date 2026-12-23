import groovy.lang.Closure;

/** Use `groovy.lang.Closure` to access these members. */
class Closure {

  /** Alias for rightShift(Closure) */
  <W> public Closure<W> andThen(Closure<W> other);

  /** Call andThen(Closure) on this. */
  Closure<V> andThenSelf();

  /** Call andThen(Closure) on this exactly times times. */
  Closure<V> andThenSelf(int times);

  /** Call `Closure.asWritable()`. */
  Closure asWritable();

  /** Invokes the closure with no arguments, returning any value if applicable. */
  V call();

  /** Invokes the closure with given argument(s), returning any value if applicable. */
  V call(Object arguments);

  /** Creates and returns a copy of this object. The precise meaning of "copy" may depend on the class of the object. The general intent is that, for any object x, the expression: */
  Object clone();

  /** Alias for leftShift(Closure) */
  Closure<V> compose(Closure other);

  /** Call compose(Closure) on this. */
  Closure<V> composeSelf();

  /** Call compose(Closure) on this exactly times times. */
  Closure<V> composeSelf(int times);

  /** Support for Closure currying. */
  Closure<V> curry(Object arguments);

  /** Returns a copy of this closure where the "owner", "delegate" and "thisObject" fields are null, allowing proper serialization when one of them is not serializable. */
  Closure<V> dehydrate();

  /** Call `Closure.getDelegate()`. */
  Object getDelegate();

  /** Call `Closure.getDirective()`. */
  int getDirective();

  /** Call `Closure.getMaximumNumberOfParameters()`. */
  int getMaximumNumberOfParameters();

  /** Call `Closure.getOwner()`. */
  Object getOwner();

  /** Call `Closure.getParameterTypes()`. */
  Class<?>[] getParameterTypes();

  /** * Retrieves a property value. * * */
  Object getProperty(String property);

  /** Gets the strategy which the closure uses to resolve methods and properties */
  int getResolveStrategy();

  /** Returns the lexical this object for this closure. */
  Object getThisObject();

  /** Evaluates this closure for Groovy switch/case matching. */
  boolean isCase(Object switchValue);

  /** Support for Closure reverse composition. */
  Closure<V> leftShift(Closure other);

  /** Alias for calling a Closure for non-closure arguments. */
  V leftShift(Object arg);

  /** Creates a caching variant of the closure.  */
  Closure<V> memoize();

  /** Creates a caching variant of the closure with automatic cache size adjustment and lower limit on the cache size.  */
  Closure<V> memoizeAtLeast(int protectedCacheSize);

  /** Creates a caching variant of the closure with upper limit on the cache size.  */
  Closure<V> memoizeAtMost(int maxCacheSize);

  /** Creates a caching variant of the closure with automatic cache size adjustment and lower and upper limits on the cache size.  */
  Closure<V> memoizeBetween(int protectedCacheSize, int maxCacheSize);

  /** Support for Closure currying at a given index. Parameters are supplied from index position "n". Typical usage: */
  Closure<V> ncurry(int n, Object arguments);

  /** Support for Closure "right" currying. Parameters are supplied on the right rather than left as per the normal curry() method. Typical usage: */
  Closure<V> rcurry(Object arguments);

  /** Returns a copy of this closure for which the delegate, owner and thisObject are replaced with the supplied parameters. Use this when you want to rehydrate a closure which has been made serializable thanks to the dehydrate() method. */
  Closure<V> rehydrate(Object delegate, Object owner, Object thisObject);

  /** Support for Closure forward composition. */
  <W> public Closure<W> rightShift(Closure<W> other);

  /** When an object implementing interface Runnable is used to create a thread, starting the thread causes the object's run method to be called in that separately executing thread. */
  void run();

  /** Allows the delegate to be changed such as when performing markup building */
  void setDelegate(Object delegate);

  /** Call `Closure.setDirective(int directive)`. */
  void setDirective(int directive);

  /** Call `Closure.setMetaClass(MetaClass metaClass)`. */
  void setMetaClass(MetaClass metaClass);

  /** * Sets the given property to the new value. * * */
  void setProperty(String property, Object newValue);

  /** Sets the strategy which the closure uses to resolve property references and methods. The default is Closure.OWNER_FIRST */
  void setResolveStrategy(int resolveStrategy);

  /** Builds a trampolined variant of the current closure.  */
  Closure<V> trampoline();

  /** Builds a trampolined variant of the current closure. To prevent stack overflow due to deep recursion, functions can instead leverage the trampoline mechanism and avoid recursive calls altogether. Under trampoline, the function is supposed to perform one step of the calculation and, instead of a recursive call to itself or another function, it returns a new closure, which will be executed by the trampoline as the next step. Once a non-closure value is returned, the trampoline stops and returns the value as the final result. Here is an example: */
  Closure<V> trampoline(Object args);

}
