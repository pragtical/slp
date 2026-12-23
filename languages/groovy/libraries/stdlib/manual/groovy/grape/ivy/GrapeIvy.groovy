import groovy.grape.ivy.GrapeIvy;

/** Use `groovy.grape.ivy.GrapeIvy` to access these members. */
class GrapeIvy {

  /** Adds a resolver to the front of the Ivy resolver chain. */
  @Overridevoid addResolver(@NamedParams(value=[@NamedParam(value="name", type=String, required=true), @NamedParam(value="root", type=String, required=true), @NamedParam(value="m2Compatible", type=Boolean, required=false)])Map<String, Object> args);

  /** Chooses the target class loader for a grab operation. */
  ClassLoader chooseClassLoader(Map args);

  /** Converts dependency coordinates into an Ivy grab record. */
  IvyGrabRecord createGrabRecord(Map dep);

  /** Enumerates cached grapes by group, module, and version. */
  @OverrideMap<String, Map<String, List<String>>> enumerateGrapes();

  /** Resolves the supplied grab records with Ivy. */
  ResolveReport getDependencies(Map args, IvyGrabRecord[] grabRecords);

  /** Returns the cache directory used for downloaded artifacts. */
  File getGrapeCacheDir();

  /** Returns the root directory used by grape. */
  File getGrapeDir();

  /** Returns the configured Groovy home directory for grape state. */
  File getGroovyRoot();

  /** Returns the local Ivy grape configuration file. */
  File getLocalGrapeConfig();

  /** Grabs the endorsed module for the current Groovy version. */
  @OverrideObject grab(String endorsedModule);

  /** Grabs a dependency described by a single argument map. */
  @OverrideObject grab(Map args);

  /** Grabs one or more dependencies and adds them to the target class loader. */
  @OverrideObject grab(Map args, Map[] dependencies);

  /** Lists dependencies already loaded into the supplied class loader. */
  @OverrideMap[] listDependencies(ClassLoader classLoader);

  /** Creates an Ivy listener from a progress closure. */
  IvyListener makeIvyListener(Closure c);

  /** Resolves dependencies for an explicit class loader and optional metadata sink. */
  URI[] resolve(ClassLoader loader, Map args, List depsInfo, Map[] dependencies);

  /** Resolves dependencies for an explicit class loader. */
  URI[] resolve(ClassLoader loader, Map args, Map[] dependencies);

  /** Resolves dependencies and optionally collects dependency metadata. */
  @OverrideURI[] resolve(Map args, List depsInfo, Map[] dependencies);

  /** Resolves dependencies using the implicit target class loader. */
  @OverrideURI[] resolve(Map args, Map[] dependencies);

  /** Resolves the active Grape Ivy config URL. */
  URL resolveGrapeConfigUrl();

  /** Sets the Ivy logging verbosity. */
  @Overridevoid setLoggingLevel(int level);

  /** Removes a cached artifact version from the grape cache. */
  void uninstallArtifact(String group, String module, String rev);

}
