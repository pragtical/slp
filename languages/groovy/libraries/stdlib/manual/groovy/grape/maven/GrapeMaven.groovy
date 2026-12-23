import groovy.grape.maven.GrapeMaven;

/** Use `groovy.grape.maven.GrapeMaven` to access these members. */
class GrapeMaven {

  /** Adds a progress listener for resolution events. */
  @CompileDynamicvoid addProgressListener(Closure listener);

  /** Adds a repository resolver to the front of the repository list. */
  @Overridevoid addResolver(@NamedParams(value=[@NamedParam(value="name", type=String, required=true), @NamedParam(value="root", type=String, required=true), @NamedParam(value="m2Compatible", type=Boolean, required=false)])Map<String, Object> args);

  /** Converts dependency coordinates into a Maven grab record. */
  static MavenGrabRecord createGrabRecord(Map dep);

  /** Enumerates cached grapes by group, module, and version. */
  @Override@CompileDynamicMap<String, Map<String, List<String>>> enumerateGrapes();

  /** Resolves the supplied grab records with Maven Resolver. */
  URI[] getDependencies(Map args, List depsInfo, MavenGrabRecord[] grabRecords);

  /** Returns the cache directory used for downloaded artifacts. */
  static File getGrapeCacheDir();

  /** Returns the root directory used by grape. */
  static File getGrapeDir();

  /** Returns the configured Groovy home directory for grape state. */
  static File getGroovyRoot();

  /** Grab the endorsed module for the current Groovy version. */
  @OverrideObject grab(String endorsedModule);

  /** Grabs a dependency described by a single argument map. */
  @OverrideObject grab(Map args);

  /** Grabs one or more dependencies and adds them to the target class loader. */
  @OverrideObject grab(Map args, Map[] dependencies);

  /** Lists dependencies already loaded into the supplied class loader. */
  @OverrideMap[] listDependencies(ClassLoader classLoader);

  /** Removes a previously registered progress listener. */
  void removeProgressListener(Closure listener);

  /** Resolves dependencies for an explicit class loader and optional metadata sink. */
  URI[] resolve(ClassLoader loader, Map args, List depsInfo, Map[] dependencies);

  /** Resolves dependencies for an explicit class loader. */
  URI[] resolve(ClassLoader loader, Map args, Map[] dependencies);

  /** Resolves dependencies and optionally collects dependency metadata. */
  @OverrideURI[] resolve(Map args, List depsInfo, Map[] dependencies);

  /** Resolves dependencies using the implicit target class loader. */
  @OverrideURI[] resolve(Map args, Map[] dependencies);

  /** Updates the logging level used by grape integrations. */
  @Overridevoid setLoggingLevel(int level);

  /** Removes a cached artifact version from the grape cache. */
  void uninstallArtifact(String group, String module, String rev);

}
