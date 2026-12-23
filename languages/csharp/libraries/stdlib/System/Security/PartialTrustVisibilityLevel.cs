using System.Security;

/// <summary>Specifies the default partial-trust visibility for code that is marked with the `System.Security.AllowPartiallyTrustedCallersAttribute` (APTCA) attribute.</summary>
public enum PartialTrustVisibilityLevel {

  /// <summary>The assembly can always be called by partial-trust code.</summary>
  VisibleToAllHosts,

  /// <summary>The assembly has been audited for partial trust, but it is not visible to partial-trust code in all hosts. To make the assembly visible to partial-trust code, add it to the `System.AppDomainSetup.PartialTrustVisibleAssemblies` property.</summary>
  NotVisibleByDefault,
}
