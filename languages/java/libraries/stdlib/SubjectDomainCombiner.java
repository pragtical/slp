import javax.security.auth.SubjectDomainCombiner;

/**
 * SubjectDomainCombiner was used to dynamically update ProtectionDomains with Principals for access control operations and decisions.
 */
public class SubjectDomainCombiner extends DomainCombiner {

  /**
   * Associate the provided `Subject` with this `SubjectDomainCombiner`.
   * @param subject the `Subject` to be associated with this `SubjectDomainCombiner`.
   */
  public SubjectDomainCombiner(Subject subject);

  /**
   * Get the `Subject` associated with this `SubjectDomainCombiner`.
   * @return the `Subject` associated with this `SubjectDomainCombiner`, or `null` if no `Subject` is associated with this `SubjectDomainCombiner`.
   */
  public Subject getSubject();

  /**
   * Update the relevant ProtectionDomains with the Principals from the `Subject` associated with this `SubjectDomainCombiner`.
   * @param assignedDomains the inherited ProtectionDomains. This parameter may be `null` if there were no inherited ProtectionDomains.
   * @return a new array consisting of the updated ProtectionDomains, or `null`.
   */
  public ProtectionDomain[] combine(ProtectionDomain[] currentDomains, ProtectionDomain[] assignedDomains);
}
