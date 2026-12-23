import groovy.xml.slurpersupport.NoChildren;

/** Use `groovy.xml.slurpersupport.NoChildren` to access these members. */
class NoChildren {

  /** Returns false. */
  boolean asBoolean();

  /** Call `NoChildren.build(GroovyObject builder)`. */
  void build(GroovyObject builder);

  /** Returns an empty Iterator. */
  Iterator childNodes();

  /** Returns this. */
  GPathResult find(Closure closure);

  /** Returns this. */
  GPathResult findAll(Closure closure);

  /** Returns an empty Iterator. */
  Iterator iterator();

  /** Returns an empty iterator. */
  Iterator nodeIterator();

  /** Throws a GroovyRuntimeException, because it is not implemented yet. */
  GPathResult parents();

  /** Returns 0. */
  int size();

  /** Returns an empty String. */
  String text();

  /** Does not write any output, just returns the writer. */
  Writer writeTo(Writer out);

}
