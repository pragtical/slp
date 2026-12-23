import groovy.transform.TimedInterrupt;

/** Use `groovy.transform.TimedInterrupt` to access these members. */
class TimedInterrupt {

  /** Set this to false if you have multiple classes within one source file and only want timeout checks on some of the classes (or you want different time constraints on different classes). Place an annotation with appropriate parameters on each class you want enhanced. Set to true (the default) for blanket coverage of timeout checks on all methods, loops and closures within all classes/script code. For even finer-grained control see applyToAllMembers. */
  boolean applyToAllClasses();

  /** Set this to false if you have multiple methods/closures within a class or script and only want timeout checks on some of them (or you want different time constraints on different methods/closures). Place annotations with appropriate parameters on the methods/closures that you want enhanced. When false, applyToAllClasses is automatically set to false. Set to true (the default) for blanket coverage of timeout checks on all methods, loops and closures within the class/script. */
  boolean applyToAllMembers();

  /** By default a time check is added to the start of all user-defined methods. To turn this off simply set this parameter to false. */
  boolean checkOnMethodStart();

  /** The type of exception thrown when timeout is reached. */
  Class thrown();

  /** The TimeUnit of the value parameter. By default it is TimeUnit.SECONDS. */
  TimeUnit unit();

  /** The maximum elapsed time the script will be allowed to run for. By default it is measured in seconds. */
  long value();

}
