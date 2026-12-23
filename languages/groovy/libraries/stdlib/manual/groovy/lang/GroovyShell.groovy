import groovy.lang.GroovyShell;

/** Use `groovy.lang.GroovyShell` to access these members. */
class GroovyShell {

  /** Evaluates some script against the current Binding and returns the result */
  Object evaluate(GroovyCodeSource codeSource);

  /** Evaluates some script against the current Binding and returns the result */
  Object evaluate(File file);

  /** Evaluates some script against the current Binding and returns the result */
  Object evaluate(Reader in);

  /** Evaluates some script against the current Binding and returns the result */
  Object evaluate(Reader in, String fileName);

  /** Evaluates some script against the current Binding and returns the result */
  Object evaluate(String scriptText);

  /** Evaluates some script against the current Binding and returns the result */
  Object evaluate(String scriptText, String fileName);

  /** Evaluates some script against the current Binding and returns the result. The .class file created from the script is given the supplied codeBase */
  Object evaluate(String scriptText, String fileName, String codeBase);

  /** Evaluates some script against the current Binding and returns the result */
  Object evaluate(URI uri);

  /** Returns the class loader used to parse and load scripts. */
  GroovyClassLoader getClassLoader();

  /** Returns the binding used as this shell's execution context. */
  Binding getContext();

  /** * Retrieves a property value. * * */
  Object getProperty(String property);

  /** Returns the value of a variable from the shell binding. */
  Object getVariable(String name);

  /** Runs the standard groovysh-style command-line entry point. */
  static void main(String[] args);

  /** Parses the given script and returns it ready to be run. When running in a secure environment (-Djava.security.manager) codeSource.getCodeSource() determines what policy grants should be given to the script. */
  Script parse(GroovyCodeSource codeSource);

  /** Parses the given script and returns it ready to be run. When running in a secure environment (-Djava.security.manager) codeSource.getCodeSource() determines what policy grants should be given to the script. */
  Script parse(GroovyCodeSource codeSource, Binding binding);

  /** Parses the given script and returns it ready to be run */
  Script parse(File file);

  /** Parses the given script and returns it ready to be run */
  Script parse(Reader in);

  /** Parses the given script and returns it ready to be run */
  Script parse(Reader in, Binding binding);

  /** Parses the given script and returns it ready to be run */
  Script parse(Reader reader, String fileName);

  /** Parses the given script and returns it ready to be run */
  Script parse(Reader reader, String fileName, Binding binding);

  /** Parses the given script and returns it ready to be run */
  Script parse(String scriptText);

  /** Parses the given script and returns it ready to be run */
  Script parse(String scriptText, Binding binding);

  /** Parses script text using an explicit logical name and this shell's binding. */
  Script parse(String scriptText, String fileName);

  /** Parses script text using an explicit logical name and binding. */
  Script parse(String scriptText, String fileName, Binding binding);

  /** Parses the given script and returns it ready to be run */
  Script parse(URI uri);

  /** Removes a variable from the shell binding. */
  void removeVariable(String name);

  /** Clears classes previously loaded by this shell class loader. */
  void resetLoadedClasses();

  /** Runs the given script source with command line arguments */
  Object run(GroovyCodeSource source, String[] args);

  /** Runs the given script source with command line arguments */
  Object run(GroovyCodeSource source, List<String> args);

  /** Runs the given script file name with the given command line arguments */
  Object run(File scriptFile, String[] args);

  /** A helper method which runs the given script file with the given command line arguments */
  Object run(File scriptFile, List<String> list);

  /** Runs the given script with command line arguments */
  Object run(Reader in, String fileName, String[] args);

  /** Runs the given script with command line arguments */
  Object run(Reader in, String fileName, List<String> list);

  /** Runs the given script text with command line arguments */
  Object run(String scriptText, String fileName, String[] args);

  /** A helper method which runs the given cl script with the given command line arguments */
  Object run(String scriptText, String fileName, List<String> list);

  /** Runs the given script source with command line arguments */
  Object run(URI source, String[] args);

  /** Runs the given script source with command line arguments */
  Object run(URI source, List<String> args);

  /** * Sets the given property to the new value. * * */
  void setProperty(String property, Object newValue);

  /** Stores a variable in the shell binding. */
  void setVariable(String name, Object value);

  /** &copy; 2003-2022 The Apache Software FoundationLicensed under the Apache license. https://docs.groovy-lang.org/6.0.1/html/gapi/groovy/lang/GroovyShell.html */
  static GroovyShell withConfig(@DelegatesTo(type = CONFIGURATION_CUSTOMIZER)Closure<Void> spec);

}
