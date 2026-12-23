import java.security.DomainCombiner;

/**
 * `DomainCombiner` was used to dynamically update `ProtectionDomain`s for access control operations and decisions.
 */
public interface DomainCombiner {

  /**
   * Modify or update the provided ProtectionDomains.
   * @param assignedDomains an array of inherited ProtectionDomains. This parameter may be `null` if there are no inherited ProtectionDomains.
   * @return a new array consisting of the updated ProtectionDomains, or `null`.
   */
  public ProtectionDomain[] combine(ProtectionDomain[] currentDomains, ProtectionDomain[] assignedDomains);
}
