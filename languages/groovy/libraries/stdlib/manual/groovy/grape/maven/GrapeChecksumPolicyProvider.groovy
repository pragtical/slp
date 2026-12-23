import groovy.grape.maven.GrapeChecksumPolicyProvider;

/** Use `groovy.grape.maven.GrapeChecksumPolicyProvider` to access these members. */
class GrapeChecksumPolicyProvider {

  /** Returns the least strict of the two supplied policies. */
  @OverrideString getEffectiveChecksumPolicy(RepositorySystemSession session, String policy1, String policy2);

  /** Returns the policy for the given resource, relaxing fail to tolerate artifacts that publish no checksum. */
  @OverrideChecksumPolicy newChecksumPolicy(RepositorySystemSession session, RemoteRepository repository, TransferResource resource, String policy);

}
