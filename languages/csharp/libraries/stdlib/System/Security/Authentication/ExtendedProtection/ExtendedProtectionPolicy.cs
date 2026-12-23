using System.Security.Authentication.ExtendedProtection;

/// <summary>The `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy` class represents the extended protection policy used by the server to validate incoming client connections.</summary>
public class ExtendedProtectionPolicy {

  /// <summary>Gets a custom channel binding token (CBT) to use for validation.</summary>
  /// <returns>A `System.Security.Authentication.ExtendedProtection.ChannelBinding` that contains a custom channel binding to use for validation.</returns>
  public ChannelBinding CustomChannelBinding { get; }

  /// <summary>Gets the custom Service Provider Name (SPN) list used to match against a client's SPN.</summary>
  /// <returns>A `System.Security.Authentication.ExtendedProtection.ServiceNameCollection` that contains the custom SPN list that is used to match against a client's SPN.</returns>
  public ServiceNameCollection CustomServiceNames { get; }

  /// <summary>Indicates whether the operating system supports integrated windows authentication with extended protection.</summary>
  /// <returns>`true` if the operating system supports integrated windows authentication with extended protection, otherwise `false`.</returns>
  public static bool OSSupportsExtendedProtection { get; }

  /// <summary>Gets when the extended protection policy should be enforced.</summary>
  /// <returns>A `System.Security.Authentication.ExtendedProtection.PolicyEnforcement` value that indicates when the extended protection policy should be enforced.</returns>
  public PolicyEnforcement PolicyEnforcement { get; }

  /// <summary>Gets the kind of protection enforced by the extended protection policy.</summary>
  /// <returns>A `System.Security.Authentication.ExtendedProtection.ProtectionScenario` value that indicates the kind of protection enforced by the policy.</returns>
  public ProtectionScenario ProtectionScenario { get; }

  /// <summary>Initializes a new instance of the `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy` class that specifies when the extended protection policy should be enforced.</summary>
  /// <param name="policyEnforcement">A `System.Security.Authentication.ExtendedProtection.PolicyEnforcement` value that indicates when the extended protection policy should be enforced.</param>
  public ExtendedProtectionPolicy(PolicyEnforcement policyEnforcement);

  /// <summary>Initializes a new instance of the `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy` class that specifies when the extended protection policy should be enforced and the channel binding token (CBT) to be used.</summary>
  /// <param name="policyEnforcement">A `System.Security.Authentication.ExtendedProtection.PolicyEnforcement` value that indicates when the extended protection policy should be enforced.</param>
  /// <param name="customChannelBinding">A `System.Security.Authentication.ExtendedProtection.ChannelBinding` that contains a custom channel binding to use for validation.</param>
  /// <exception cref="T:System.ArgumentException">`policyEnforcement` is specified as `System.Security.Authentication.ExtendedProtection.PolicyEnforcement.Never`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`customChannelBinding` is `null`.</exception>
  public ExtendedProtectionPolicy(PolicyEnforcement policyEnforcement, ChannelBinding customChannelBinding);

  /// <summary>Initializes a new instance of the `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy` class that specifies when the extended protection policy should be enforced, the kind of protection enforced by the policy, and a custom Service Provider Name (SPN) list that is used to match against a client's SPN.</summary>
  /// <param name="policyEnforcement">A `System.Security.Authentication.ExtendedProtection.PolicyEnforcement` value that indicates when the extended protection policy should be enforced.</param>
  /// <param name="protectionScenario">A `System.Security.Authentication.ExtendedProtection.ProtectionScenario` value that indicates the kind of protection enforced by the policy.</param>
  /// <param name="customServiceNames">A `System.Collections.ICollection` that contains the custom SPN list that is used to match against a client's SPN.</param>
  /// <exception cref="T:System.ArgumentException">`policyEnforcement` is specified as `System.Security.Authentication.ExtendedProtection.PolicyEnforcement.Never`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`customServiceNames` is `null` or an empty list.</exception>
  public ExtendedProtectionPolicy(PolicyEnforcement policyEnforcement, ProtectionScenario protectionScenario, ICollection customServiceNames);

  /// <summary>Initializes a new instance of the `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy` class that specifies when the extended protection policy should be enforced, the kind of protection enforced by the policy, and a custom Service Provider Name (SPN) list that is used to match against a client's SPN.</summary>
  /// <param name="policyEnforcement">A `System.Security.Authentication.ExtendedProtection.PolicyEnforcement` value that indicates when the extended protection policy should be enforced.</param>
  /// <param name="protectionScenario">A `System.Security.Authentication.ExtendedProtection.ProtectionScenario` value that indicates the kind of protection enforced by the policy.</param>
  /// <param name="customServiceNames">A `System.Security.Authentication.ExtendedProtection.ServiceNameCollection` that contains the custom SPN list that is used to match against a client's SPN.</param>
  /// <exception cref="T:System.ArgumentException">`policyEnforcement` is specified as `System.Security.Authentication.ExtendedProtection.PolicyEnforcement.Never`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`customServiceNames` is `null` or an empty list.</exception>
  public ExtendedProtectionPolicy(PolicyEnforcement policyEnforcement, ProtectionScenario protectionScenario, ServiceNameCollection customServiceNames);

  /// <summary>Gets a string representation for the extended protection policy instance.</summary>
  /// <returns>A `System.String` instance that contains the representation of the `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy` instance.</returns>
  public string ToString();
}
