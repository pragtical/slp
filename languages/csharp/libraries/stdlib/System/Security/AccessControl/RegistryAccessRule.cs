using System.Security.AccessControl;

/// <summary>Represents a set of access rights allowed or denied for a user or group. This class cannot be inherited.</summary>
public class RegistryAccessRule : AccessRule {

  /// <summary>Gets the rights allowed or denied by the access rule.</summary>
  /// <returns>A bitwise combination of `System.Security.AccessControl.RegistryRights` values indicating the rights allowed or denied by the access rule.</returns>
  public RegistryRights RegistryRights { get; }

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.RegistryAccessRule` class, specifying the user or group the rule applies to, the access rights, and whether the specified access rights are allowed or denied.</summary>
  /// <param name="identity">The user or group the rule applies to. Must be of type `System.Security.Principal.SecurityIdentifier` or a type such as `System.Security.Principal.NTAccount` that can be converted to type `System.Security.Principal.SecurityIdentifier`.</param>
  /// <param name="registryRights">A bitwise combination of `System.Security.AccessControl.RegistryRights` values indicating the rights allowed or denied.</param>
  /// <param name="type">One of the `System.Security.AccessControl.AccessControlType` values indicating whether the rights are allowed or denied.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`registryRights` specifies an invalid value. -or- `type` specifies an invalid value.</exception>
  /// <exception cref="T:System.ArgumentNullException">`identity` is `null`. -or- `registryRights` is zero.</exception>
  /// <exception cref="T:System.ArgumentException">`identity` is neither of type `System.Security.Principal.SecurityIdentifier` nor of a type such as `System.Security.Principal.NTAccount` that can be converted to type `System.Security.Principal.SecurityIdentifier`.</exception>
  public RegistryAccessRule(IdentityReference identity, RegistryRights registryRights, AccessControlType type);

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.RegistryAccessRule` class, specifying the user or group the rule applies to, the access rights, the inheritance flags, the propagation flags, and whether the specified access rights are allowed or denied.</summary>
  /// <param name="identity">The user or group the rule applies to. Must be of type `System.Security.Principal.SecurityIdentifier` or a type such as `System.Security.Principal.NTAccount` that can be converted to type `System.Security.Principal.SecurityIdentifier`.</param>
  /// <param name="registryRights">A bitwise combination of `System.Security.AccessControl.RegistryRights` values specifying the rights allowed or denied.</param>
  /// <param name="inheritanceFlags">A bitwise combination of `System.Security.AccessControl.InheritanceFlags` flags specifying how access rights are inherited from other objects.</param>
  /// <param name="propagationFlags">A bitwise combination of `System.Security.AccessControl.PropagationFlags` flags specifying how access rights are propagated to other objects.</param>
  /// <param name="type">One of the `System.Security.AccessControl.AccessControlType` values specifying whether the rights are allowed or denied.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`registryRights` specifies an invalid value. -or- `type` specifies an invalid value. -or- `inheritanceFlags` specifies an invalid value. -or- `propagationFlags` specifies an invalid value.</exception>
  /// <exception cref="T:System.ArgumentNullException">`identity` is `null`. -or- `registryRights` is zero.</exception>
  /// <exception cref="T:System.ArgumentException">`identity` is neither of type `System.Security.Principal.SecurityIdentifier`, nor of a type such as `System.Security.Principal.NTAccount` that can be converted to type `System.Security.Principal.SecurityIdentifier`.</exception>
  public RegistryAccessRule(IdentityReference identity, RegistryRights registryRights, InheritanceFlags inheritanceFlags, PropagationFlags propagationFlags, AccessControlType type);

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.RegistryAccessRule` class, specifying the name of the user or group the rule applies to, the access rights, and whether the specified access rights are allowed or denied.</summary>
  /// <param name="identity">The name of the user or group the rule applies to.</param>
  /// <param name="registryRights">A bitwise combination of `System.Security.AccessControl.RegistryRights` values indicating the rights allowed or denied.</param>
  /// <param name="type">One of the `System.Security.AccessControl.AccessControlType` values indicating whether the rights are allowed or denied.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`registryRights` specifies an invalid value. -or- `type` specifies an invalid value.</exception>
  /// <exception cref="T:System.ArgumentNullException">`registryRights` is zero.</exception>
  /// <exception cref="T:System.ArgumentException">`identity` is `null`. -or- `identity` is a zero-length string. -or- `identity` is longer than 512 characters.</exception>
  public RegistryAccessRule(string identity, RegistryRights registryRights, AccessControlType type);

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.RegistryAccessRule` class, specifying the name of the user or group the rule applies to, the access rights, the inheritance flags, the propagation flags, and whether the specified access rights are allowed or denied.</summary>
  /// <param name="identity">The name of the user or group the rule applies to.</param>
  /// <param name="registryRights">A bitwise combination of `System.Security.AccessControl.RegistryRights` values indicating the rights allowed or denied.</param>
  /// <param name="inheritanceFlags">A bitwise combination of `System.Security.AccessControl.InheritanceFlags` flags specifying how access rights are inherited from other objects.</param>
  /// <param name="propagationFlags">A bitwise combination of `System.Security.AccessControl.PropagationFlags` flags specifying how access rights are propagated to other objects.</param>
  /// <param name="type">One of the `System.Security.AccessControl.AccessControlType` values specifying whether the rights are allowed or denied.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`registryRights` specifies an invalid value. -or- `type` specifies an invalid value. -or- `inheritanceFlags` specifies an invalid value. -or- `propagationFlags` specifies an invalid value.</exception>
  /// <exception cref="T:System.ArgumentNullException">`registryRights` is zero.</exception>
  /// <exception cref="T:System.ArgumentException">`identity` is `null`. -or- `identity` is a zero-length string. -or- `identity` is longer than 512 characters.</exception>
  public RegistryAccessRule(string identity, RegistryRights registryRights, InheritanceFlags inheritanceFlags, PropagationFlags propagationFlags, AccessControlType type);
}
