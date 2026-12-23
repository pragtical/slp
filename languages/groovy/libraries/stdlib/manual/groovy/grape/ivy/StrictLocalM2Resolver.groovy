import groovy.grape.ivy.StrictLocalM2Resolver;

/** Use `groovy.grape.ivy.StrictLocalM2Resolver` to access these members. */
class StrictLocalM2Resolver {

  /** Visible for testing: compute the local m2 directory for a module revision based on the resolver's root. */
  File computeM2Dir(ModuleRevisionId mrid);

  /** Call `StrictLocalM2Resolver.findIvyFileRef(DependencyDescriptor dd, ResolveData data)`. */
  @OverrideResolvedResource findIvyFileRef(DependencyDescriptor dd, ResolveData data);

  /** Visible for testing: read the <packaging> element from a POM file. Returns null if the element is absent or the file cannot be read. */
  static String readPackaging(File pomFile);

  /** Visible for testing: decide whether to reject this localm2 lookup as half-populated. Returns true iff the resolver is m2-compatible, the revision is not a snapshot, the resolver root is a file URL, and no primary artifact matching the POM's packaging exists alongside the POM. */
  boolean shouldRejectAsHalfPopulated(ModuleRevisionId mrid, File pomFile);

}
