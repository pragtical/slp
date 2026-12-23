import groovy.grape.Grape;

/** Use `groovy.grape.Grape` to access these members. */
class Grape {

  /** Adds a resolver to the shared grape engine. */
  static void addResolver(Map<String, Object> args);

  /** Enumerates locally available grapes. */
  static Map<String, Map<String, List<String>>> enumerateGrapes();

  /** Global flag to ignore checksums. By default, it is set to false. */
  static boolean getDisableChecksums();

  /** This is a static access auto download enabler. It will set the 'autoDownload' value to the passed in arguments map if not already set. If 'autoDownload' is set the value will not be adjusted. */
  static boolean getEnableAutoDownload();

  /** This is a static access kill-switch. All the static shortcut methods in this class will be disabled if this property is set to false. By default, it is set to true. */
  static boolean getEnableGrapes();

  /** Returns the shared grape engine instance. */
  static GrapeEngine getInstance();

  /** Grabs a dependency expressed as a single string. */
  static void grab(String endorsed);

  /** Grabs a single dependency. */
  static void grab(Map<String, Object> dependency);

  /** Grabs one or more dependencies using the supplied arguments. */
  static void grab(Map<String, Object> args, Map dependencies);

  /** Lists dependencies associated with the supplied class loader. */
  static Map[] listDependencies(ClassLoader cl);

  /** Resolves dependency coordinates to URIs while optionally collecting dependency information. */
  static URI[] resolve(Map<String, Object> args, List depsInfo, Map dependencies);

  /** Resolves dependency coordinates to URIs. */
  static URI[] resolve(Map<String, Object> args, Map dependencies);

  /** Set global flag to ignore checksums. By default, it is set to false. */
  static void setDisableChecksums(boolean disableChecksums);

  /** This is a static access auto download enabler. It will set the 'autoDownload' value to the passed in arguments map if not already set. If 'autoDownload' is set the value will not be adjusted. */
  static void setEnableAutoDownload(boolean enableAutoDownload);

  /** This is a static access kill-switch. All the static shortcut methods in this class will be disabled if this property is set to false. By default, it is set to true. */
  static void setEnableGrapes(boolean enableGrapes);

}
