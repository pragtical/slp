import groovy.lang.GroovyCodeSource;

/** Use `groovy.lang.GroovyCodeSource` to access these members. */
class GroovyCodeSource {

  /** Indicates whether some other object is "equal to" this one. */
  boolean equals(Object o);

  /** Returns the CodeSource associated with compiled script classes. */
  CodeSource getCodeSource();

  /** Returns the backing file when this code source was created from a file. */
  File getFile();

  /** Returns the logical name used for the script. */
  String getName();

  /** Returns the Groovy source text. */
  String getScriptText();

  /** Returns the backing URL when this code source was created from a URL. */
  URL getURL();

  /** Returns a hash code value for the object. This method is supported for the benefit of hash tables such as those provided by HashMap. */
  int hashCode();

  /** Indicates whether classes compiled from this source may be cached. */
  boolean isCachable();

  /** Indicates whether getName() was chosen by Groovy. */
  boolean isNameGenerated();

  /** Controls whether classes compiled from this source may be cached by GroovyClassLoader. */
  void setCachable(boolean b);

  /** Marking a name as generated disables the custom MetaClass lookup and the immediate BeanInfo lookup for that class and its nested classes, and answers the Customizer probe without delegation. */
  void setNameGenerated(boolean generated);

}
