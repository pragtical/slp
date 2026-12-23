import groovy.grape.ivy.StrictCachedGrapesResolver;

/** Use `groovy.grape.ivy.StrictCachedGrapesResolver` to access these members. */
class StrictCachedGrapesResolver {

  /** Call `StrictCachedGrapesResolver.findIvyFileRef(DependencyDescriptor dd, ResolveData data)`. */
  @OverrideResolvedResource findIvyFileRef(DependencyDescriptor dd, ResolveData data);

  /** Visible for testing: locate the primary JAR for a module revision in the cachedGrapes layout (<module-dir>/jars/<name>-<rev>.jar), given the ivy descriptor file. Returns null if any layout assumption fails. */
  static File locatePrimaryJar(File ivyFile, ModuleRevisionId mrid);

  /** Visible for testing: extract the on-disk File for a resolved ivy resource, or null if the resource is not file-backed. */
  static File resolvedRefAsFile(ResolvedResource ref);

  /** Visible for testing: decide whether to treat a cached module as having a corrupt primary JAR (truncated, zero bytes, garbage). Returns true iff the JAR is locatable on disk in the cachedGrapes layout and opening it as a JarFile raises ZipException. Unrelated I/O errors (e.g. permissions) return false we only reject on clear zip-format corruption. */
  boolean shouldRejectAsCorruptArtifact(ModuleRevisionId mrid, File ivyFile);

  /** Visible for testing: decide whether to treat a cached ivy descriptor as a stub and reject it. Returns true iff the revision is not a snapshot, the ivy file's location is known, and no companion ivy-<rev>.xml.original file exists alongside it. */
  boolean shouldRejectAsStub(ModuleRevisionId mrid, File ivyFile);

}
