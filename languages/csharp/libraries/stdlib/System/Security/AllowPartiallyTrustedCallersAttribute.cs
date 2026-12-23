using System.Security;

/// <summary>Allows an assembly to be called by partially trusted code. Without this declaration, only fully trusted callers are able to use the assembly. This class cannot be inherited.</summary>
public class AllowPartiallyTrustedCallersAttribute : Attribute {

  /// <summary>Gets or sets the default partial trust visibility for code that is marked with the `System.Security.AllowPartiallyTrustedCallersAttribute` (APTCA) attribute.</summary>
  /// <returns>One of the enumeration values. The default is `System.Security.PartialTrustVisibilityLevel.VisibleToAllHosts`.</returns>
  public PartialTrustVisibilityLevel PartialTrustVisibilityLevel { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.AllowPartiallyTrustedCallersAttribute` class.</summary>
  public AllowPartiallyTrustedCallersAttribute();
}
