import groovy.xml.slurpersupport.NodeIterator;

/** Use `groovy.xml.slurpersupport.NodeIterator` to access these members. */
class NodeIterator {

  /** Returns true if the iteration has more elements. (In other words, returns true if next would return an element rather than throwing an exception.) */
  boolean hasNext();

  /** Returns the next element in the iteration. */
  Object next();

  /** Removes from the underlying collection the last element returned by this iterator (optional operation). This method can be called only once per call to next. */
  void remove();

}
