using System.Security;

/// <summary>Specifies that code or an assembly performs security-critical operations.</summary>
public class SecurityCriticalAttribute : Attribute {

  /// <summary>Gets the scope for the attribute.</summary>
  /// <returns>One of the enumeration values that specifies the scope of the attribute. The default is `System.Security.SecurityCriticalScope.Explicit`, which indicates that the attribute applies only to the immediate target.</returns>
  public SecurityCriticalScope Scope { get; }

  /// <summary>Initializes a new instance of the `System.Security.SecurityCriticalAttribute` class.</summary>
  public SecurityCriticalAttribute();

  /// <summary>Initializes a new instance of the `System.Security.SecurityCriticalAttribute` class with the specified scope.</summary>
  /// <param name="scope">One of the enumeration values that specifies the scope of the attribute.</param>
  public SecurityCriticalAttribute(SecurityCriticalScope scope);
}
