using System.Security.AccessControl;

/// <summary>Determines access to securable objects. The derived classes `System.Security.AccessControl.AccessRule` and `System.Security.AccessControl.AuditRule` offer specializations for access and audit functionality.</summary>
public class AuthorizationRule {

  /// <summary>Gets the `System.Security.Principal.IdentityReference` to which this rule applies.</summary>
  /// <returns>The `System.Security.Principal.IdentityReference` to which this rule applies.</returns>
  public IdentityReference IdentityReference { get; }

  /// <summary>Gets the value of flags that determine how this rule is inherited by child objects.</summary>
  /// <returns>A bitwise combination of the enumeration values.</returns>
  public InheritanceFlags InheritanceFlags { get; }

  /// <summary>Gets a value indicating whether this rule is explicitly set or is inherited from a parent container object.</summary>
  /// <returns>`true` if this rule is not explicitly set but is instead inherited from a parent container.</returns>
  public bool IsInherited { get; }

  /// <summary>Gets the value of the propagation flags, which determine how inheritance of this rule is propagated to child objects. This property is significant only when the value of the `System.Security.AccessControl.InheritanceFlags` enumeration is not `System.Security.AccessControl.InheritanceFlags.None`.</summary>
  /// <returns>A bitwise combination of the enumeration values.</returns>
  public PropagationFlags PropagationFlags { get; }
}
