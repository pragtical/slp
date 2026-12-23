using System.Security.AccessControl;

/// <summary>Represents a set of access rights allowed or denied for a user or group. This class cannot be inherited.</summary>
public class EventWaitHandleAccessRule : AccessRule {

  /// <summary>Gets the rights allowed or denied by the access rule.</summary>
  /// <returns>A bitwise combination of `System.Security.AccessControl.EventWaitHandleRights` values indicating the rights allowed or denied by the access rule.</returns>
  public EventWaitHandleRights EventWaitHandleRights { get; }

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.EventWaitHandleAccessRule` class, specifying the user or group the rule applies to, the access rights, and whether the specified access rights are allowed or denied.</summary>
  /// <param name="identity">The user or group the rule applies to. Must be of type `System.Security.Principal.SecurityIdentifier` or a type such as `System.Security.Principal.NTAccount` that can be converted to type `System.Security.Principal.SecurityIdentifier`.</param>
  /// <param name="eventRights">A bitwise combination of `System.Security.AccessControl.EventWaitHandleRights` values specifying the rights allowed or denied.</param>
  /// <param name="type">One of the `System.Security.AccessControl.AccessControlType` values specifying whether the rights are allowed or denied.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`eventRights` specifies an invalid value. -or- `type` specifies an invalid value.</exception>
  /// <exception cref="T:System.ArgumentNullException">`identity` is `null`. -or- `eventRights` is zero.</exception>
  /// <exception cref="T:System.ArgumentException">`identity` is neither of type `System.Security.Principal.SecurityIdentifier` nor of a type such as `System.Security.Principal.NTAccount` that can be converted to type `System.Security.Principal.SecurityIdentifier`.</exception>
  public EventWaitHandleAccessRule(IdentityReference identity, EventWaitHandleRights eventRights, AccessControlType type);

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.EventWaitHandleAccessRule` class, specifying the name of the user or group the rule applies to, the access rights, and whether the specified access rights are allowed or denied.</summary>
  /// <param name="identity">The name of the user or group the rule applies to.</param>
  /// <param name="eventRights">A bitwise combination of `System.Security.AccessControl.EventWaitHandleRights` values specifying the rights allowed or denied.</param>
  /// <param name="type">One of the `System.Security.AccessControl.AccessControlType` values specifying whether the rights are allowed or denied.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`eventRights` specifies an invalid value. -or- `type` specifies an invalid value.</exception>
  /// <exception cref="T:System.ArgumentNullException">`eventRights` is zero.</exception>
  /// <exception cref="T:System.ArgumentException">`identity` is `null`. -or- `identity` is a zero-length string. -or- `identity` is longer than 512 characters.</exception>
  public EventWaitHandleAccessRule(string identity, EventWaitHandleRights eventRights, AccessControlType type);
}
