import groovy.beans.ListenerList;

/** Use `groovy.beans.ListenerList` to access these members. */
class ListenerList {

  /** A suffix for creating the add, remove, and get methods defaulting to the name of the listener type, e.g. if name is set to MyListener, then the class will have addMyListener, removeMyListener, and getMyListeners methods. */
  String name();

  /** Whether or not the methods created should be synchronized at the method level. */
  boolean synchronize();

}
