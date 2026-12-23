import groovy.util.ConfigSlurper;

/** Use `groovy.util.ConfigSlurper` to access these members. */
class ConfigSlurper {

  /** Returns the currently registered conditional block values. */
  Map<String, String> getConditionalBlockValues();

  /** Returns the configured environment name. */
  String getEnvironment();

  /** Parse the given script into a configuration object (a Map) (This method creates a new class to parse the script each time it is called.) */
  ConfigObject parse(Script script);

  /** Parses the passed groovy.lang.Script instance using the second argument to allow the ConfigObject to retain an reference to the original location other Groovy script */
  @SuppressWarnings(value="Instanceof")ConfigObject parse(Script script, URL location);

  /** Create a new instance of the given script class and parse a configuration object from it */
  ConfigObject parse(Class scriptClass);

  /** Parse the given script as a string and return the configuration object */
  ConfigObject parse(String script);

  /** Parses a Script represented by the given URL into a ConfigObject */
  ConfigObject parse(URL scriptLocation);

  /** Parses a ConfigObject instances from an instance of java.util.Properties */
  ConfigObject parse(Properties properties);

  /** Registers or removes a named conditional block value. */
  void registerConditionalBlock(String blockName, String blockValue);

  /** Sets any additional variables that should be placed into the binding when evaluating Config scripts */
  void setBinding(Map vars);

  /** Sets the configured environment name. */
  void setEnvironment(String environment);

}
