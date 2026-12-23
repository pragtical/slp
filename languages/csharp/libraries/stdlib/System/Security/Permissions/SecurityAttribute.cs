using System.Security.Permissions;

/// <summary>Specifies the base attribute class for declarative security from which `System.Security.Permissions.CodeAccessSecurityAttribute` is derived.</summary>
public class SecurityAttribute : Attribute {

  /// <summary>Gets or sets a security action.</summary>
  /// <returns>One of the `System.Security.Permissions.SecurityAction` values.</returns>
  public SecurityAction Action { get; set; }

  /// <summary>Gets or sets a value indicating whether full (unrestricted) permission to the resource protected by the attribute is declared.</summary>
  /// <returns>`true` if full permission to the protected resource is declared; otherwise, `false`.</returns>
  public bool Unrestricted { get; set; }

  /// <summary>When overridden in a derived class, creates a permission object that can then be serialized into binary form and persistently stored along with the `System.Security.Permissions.SecurityAction` in an assembly's metadata.</summary>
  /// <returns>A serializable permission object.</returns>
  public IPermission CreatePermission();
}
