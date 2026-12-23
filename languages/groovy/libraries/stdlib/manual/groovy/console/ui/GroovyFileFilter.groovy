import groovy.console.ui.GroovyFileFilter;

/** Use `groovy.console.ui.GroovyFileFilter` to access these members. */
class GroovyFileFilter {

  /** Accepts directories and files with supported Groovy source extensions. */
  boolean accept(File f);

  /** Returns the chooser description for supported Groovy source files. */
  String getDescription();

  /** Returns the wildcard extension for the supplied file name. */
  static String getExtension(File f);

}
