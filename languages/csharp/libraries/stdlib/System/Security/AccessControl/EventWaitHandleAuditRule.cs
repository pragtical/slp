using System.Security.AccessControl;

/// <summary>Represents a set of access rights to be audited for a user or group. This class cannot be inherited.</summary>
public class EventWaitHandleAuditRule : AuditRule {

  /// <summary>Gets the access rights affected by the audit rule.</summary>
  /// <returns>A bitwise combination of `System.Security.AccessControl.EventWaitHandleRights` values that indicates the rights affected by the audit rule.</returns>
  public EventWaitHandleRights EventWaitHandleRights { get; }

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.EventWaitHandleAuditRule` class, specifying the user or group to audit, the rights to audit, and whether to audit success, failure, or both.</summary>
  /// <param name="identity">The user or group the rule applies to. Must be of type `System.Security.Principal.SecurityIdentifier` or a type such as `System.Security.Principal.NTAccount` that can be converted to type `System.Security.Principal.SecurityIdentifier`.</param>
  /// <param name="eventRights">A bitwise combination of `System.Security.AccessControl.EventWaitHandleRights` values specifying the kinds of access to audit.</param>
  /// <param name="flags">A bitwise combination of `System.Security.AccessControl.AuditFlags` values specifying whether to audit success, failure, or both.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`eventRights` specifies an invalid value. -or- `flags` specifies an invalid value.</exception>
  /// <exception cref="T:System.ArgumentNullException">`identity` is `null`. -or- `eventRights` is zero.</exception>
  /// <exception cref="T:System.ArgumentException">`identity` is neither of type `System.Security.Principal.SecurityIdentifier` nor of a type such as `System.Security.Principal.NTAccount` that can be converted to type `System.Security.Principal.SecurityIdentifier`.</exception>
  public EventWaitHandleAuditRule(IdentityReference identity, EventWaitHandleRights eventRights, AuditFlags flags);
}
