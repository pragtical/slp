import groovy.lang.groovydoc.Groovydoc;

/** Use `groovy.lang.groovydoc.Groovydoc` to access these members. */
class Groovydoc {

  /** Indicates whether some other object is "equal to" this one. */
  boolean equals(Object o);

  /** Get the content of groovydoc */
  String getContent();

  /** Get the holder of the groovydoc */
  GroovydocHolder getHolder();

  /** Call `Groovydoc.getTagList()`. */
  List<GroovydocTag> getTagList();

  /** Returns a hash code value for the object. This method is supported for the benefit of hash tables such as those provided by HashMap. */
  int hashCode();

  /** Tests if groovydoc is present */
  boolean isPresent();

  /** Returns a string representation of the object. */
  String toString();

}
