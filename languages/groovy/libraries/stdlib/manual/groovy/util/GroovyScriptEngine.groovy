import groovy.util.GroovyScriptEngine;

/** Use `groovy.util.GroovyScriptEngine` to access these members. */
class GroovyScriptEngine {

  /** Creates a Script with a given scriptName and binding. */
  Script createScript(String scriptName, Binding binding);

  /** Call `GroovyScriptEngine.getConfig()`. */
  CompilerConfiguration getConfig();

  /** Returns the GroovyClassLoader associated with this script engine instance. Useful if you need to pass the class loader to another library. */
  GroovyClassLoader getGroovyClassLoader();

  /** Get the ClassLoader that will serve as the parent ClassLoader of the GroovyClassLoader in which scripts will be executed. By default, this is the ClassLoader that loaded the GroovyScriptEngine class. */
  ClassLoader getParentClassLoader();

  /** Get a resource connection as a URLConnection to retrieve a script from the ResourceConnector. */
  URLConnection getResourceConnection(String resourceName);

  /** Get the class of the scriptName in question, so that you can instantiate Groovy objects with caching and reloading. */
  Class loadScriptByName(String scriptName);

  /** Simple testing harness for the GSE. Enter script roots as arguments and then input script names to run them. */
  static void main(String[] urls);

  /** Run a script identified by name with a given binding. */
  Object run(String scriptName, Binding binding);

  /** Run a script identified by name with a single argument. */
  String run(String scriptName, String argument);

  /** sets a compiler configuration */
  void setConfig(CompilerConfiguration config);

}
