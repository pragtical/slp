import groovy.transform.ConditionalInterrupt;

/** Use `groovy.transform.ConditionalInterrupt` to access these members. */
class ConditionalInterrupt {

  /** Set this to false if you have multiple classes within one source file and only want a conditional check on some of the classes. Place annotations on the classes you want enhanced. Set to true (the default) for blanket coverage of conditional checks on all methods, loops and closures within all classes/script code. For even finer-grained control see applyToAllMembers. */
  boolean applyToAllClasses();

  /** Set this to false if you have multiple methods/closures within a class or script and only want conditional checks on some of them. Place annotations on the methods/closures that you want enhanced. When false, applyToAllClasses is automatically set to false. Set to true (the default) for blanket coverage of conditional checks on all methods, loops and closures within the class/script. */
  boolean applyToAllMembers();

  /** By default a conditional check is added to the start of all user-defined methods. To turn this off simply set this parameter to false. */
  boolean checkOnMethodStart();

  /** Sets the type of exception which is thrown. */
  Class thrown();

  /** Conditional check - set as a closure expression. */
  Class value();

}
