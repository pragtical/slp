using System.Security.AccessControl;

/// <summary>Represents a set of access rights to be audited for a user or group. This class cannot be inherited.</summary>
public class RegistryAuditRule : AuditRule {

  /// <summary>Gets the access rights affected by the audit rule.</summary>
  /// <returns>A bitwise combination of `System.Security.AccessControl.RegistryRights` values that indicates the rights affected by the audit rule.</returns>
  public RegistryRights RegistryRights { get; }

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.RegistryAuditRule` class, specifying the user or group to audit, the rights to audit, whether to take inheritance into account, and whether to audit success, failure, or both.</summary>
  /// <param name="identity">The user or group the rule applies to. Must be of type `System.Security.Principal.SecurityIdentifier` or a type such as `System.Security.Principal.NTAccount` that can be converted to type `System.Security.Principal.SecurityIdentifier`.</param>
  /// <param name="registryRights">A bitwise combination of `System.Security.AccessControl.RegistryRights` values specifying the kinds of access to audit.</param>
  /// <param name="inheritanceFlags">A bitwise combination of `System.Security.AccessControl.InheritanceFlags` values specifying whether the audit rule applies to subkeys of the current key.</param>
  /// <param name="propagationFlags">A bitwise combination of `System.Security.AccessControl.PropagationFlags` values that affect the way an inherited audit rule is propagated to subkeys of the current key.</param>
  /// <param name="flags">A bitwise combination of `System.Security.AccessControl.AuditFlags` values specifying whether to audit success, failure, or both.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`eventRights` specifies an invalid value. -or- `flags` specifies an invalid value. -or- `inheritanceFlags` specifies an invalid value. -or- `propagationFlags` specifies an invalid value.</exception>
  /// <exception cref="T:System.ArgumentNullException">`identity` is `null`. -or- `registryRights` is zero.</exception>
  /// <exception cref="T:System.ArgumentException">`identity` is neither of type `System.Security.Principal.SecurityIdentifier` nor of a type such as `System.Security.Principal.NTAccount` that can be converted to type `System.Security.Principal.SecurityIdentifier`.</exception>
  public RegistryAuditRule(IdentityReference identity, RegistryRights registryRights, InheritanceFlags inheritanceFlags, PropagationFlags propagationFlags, AuditFlags flags);

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.RegistryAuditRule` class, specifying the name of the user or group to audit, the rights to audit, whether to take inheritance into account, and whether to audit success, failure, or both.</summary>
  /// <param name="identity">The name of the user or group the rule applies to.</param>
  /// <param name="registryRights">A bitwise combination of `System.Security.AccessControl.RegistryRights` values specifying the kinds of access to audit.</param>
  /// <param name="inheritanceFlags">A combination of `System.Security.AccessControl.InheritanceFlags` flags that specifies whether the audit rule applies to subkeys of the current key.</param>
  /// <param name="propagationFlags">A combination of `System.Security.AccessControl.PropagationFlags` flags that affect the way an inherited audit rule is propagated to subkeys of the current key.</param>
  /// <param name="flags">A bitwise combination of `System.Security.AccessControl.AuditFlags` values specifying whether to audit success, failure, or both.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`eventRights` specifies an invalid value. -or- `flags` specifies an invalid value. -or- `inheritanceFlags` specifies an invalid value. -or- `propagationFlags` specifies an invalid value.</exception>
  /// <exception cref="T:System.ArgumentNullException">`registryRights` is zero.</exception>
  /// <exception cref="T:System.ArgumentException">`identity` is `null`. -or- `identity` is a zero-length string. -or- `identity` is longer than 512 characters.</exception>
  public RegistryAuditRule(string identity, RegistryRights registryRights, InheritanceFlags inheritanceFlags, PropagationFlags propagationFlags, AuditFlags flags);
}
