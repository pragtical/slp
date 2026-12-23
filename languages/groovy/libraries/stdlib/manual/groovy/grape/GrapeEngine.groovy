import groovy.grape.GrapeEngine;

/** Use `groovy.grape.GrapeEngine` to access these members. */
class GrapeEngine {

  /** Adds a resolver to this engine. */
  void addResolver(Map<String, Object> args);

  /** Enumerates locally available grapes. */
  Map<String, Map<String, List<String>>> enumerateGrapes();

  /** Grabs a dependency expressed using the endorsed module shorthand. */
  Object grab(String endorsedModule);

  /** Grabs a single dependency. */
  Object grab(Map args);

  /** Grabs one or more dependencies using the supplied arguments. */
  Object grab(Map args, Map dependencies);

  /** Lists dependencies associated with the supplied class loader. */
  Map[] listDependencies(ClassLoader classLoader);

  /** Resolves dependency coordinates to artifact URIs while optionally collecting dependency information. */
  URI[] resolve(Map args, List depsInfo, Map dependencies);

  /** Resolves dependency coordinates to artifact URIs. */
  URI[] resolve(Map args, Map dependencies);

  /** Sets the logging level for the grape engine. */
  void setLoggingLevel(int level);

}
