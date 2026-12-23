using System.Security.Permissions;

/// <summary>Allows security actions for `System.Security.Permissions.SecurityPermission` to be applied to code using declarative security. This class cannot be inherited.</summary>
public class SecurityPermissionAttribute : CodeAccessSecurityAttribute {

  /// <summary>Gets or sets a value indicating whether permission to assert that all this code's callers have the requisite permission for the operation is declared.</summary>
  /// <returns>`true` if permission to assert is declared; otherwise, `false`.</returns>
  public bool Assertion { get; set; }

  /// <summary>Gets or sets a value that indicates whether code has permission to perform binding redirection in the application configuration file.</summary>
  /// <returns>`true` if code can perform binding redirects; otherwise, `false`.</returns>
  public bool BindingRedirects { get; set; }

  /// <summary>Gets or sets a value indicating whether permission to manipulate `System.AppDomain` is declared.</summary>
  /// <returns>`true` if permission to manipulate `System.AppDomain` is declared; otherwise, `false`.</returns>
  public bool ControlAppDomain { get; set; }

  /// <summary>Gets or sets a value indicating whether permission to alter or manipulate domain security policy is declared.</summary>
  /// <returns>`true` if permission to alter or manipulate security policy in an application domain is declared; otherwise, `false`.</returns>
  public bool ControlDomainPolicy { get; set; }

  /// <summary>Gets or sets a value indicating whether permission to alter or manipulate evidence is declared.</summary>
  /// <returns>`true` if the ability to alter or manipulate evidence is declared; otherwise, `false`.</returns>
  public bool ControlEvidence { get; set; }

  /// <summary>Gets or sets a value indicating whether permission to view and manipulate security policy is declared.</summary>
  /// <returns>`true` if permission to manipulate security policy is declared; otherwise, `false`.</returns>
  public bool ControlPolicy { get; set; }

  /// <summary>Gets or sets a value indicating whether permission to manipulate the current principal is declared.</summary>
  /// <returns>`true` if permission to manipulate the current principal is declared; otherwise, `false`.</returns>
  public bool ControlPrincipal { get; set; }

  /// <summary>Gets or sets a value indicating whether permission to manipulate threads is declared.</summary>
  /// <returns>`true` if permission to manipulate threads is declared; otherwise, `false`.</returns>
  public bool ControlThread { get; set; }

  /// <summary>Gets or sets a value indicating whether permission to execute code is declared.</summary>
  /// <returns>`true` if permission to execute code is declared; otherwise, `false`.</returns>
  public bool Execution { get; set; }

  /// <summary>Gets or sets all permission flags comprising the `System.Security.Permissions.SecurityPermission` permissions.</summary>
  /// <exception cref="T:System.ArgumentException">An attempt is made to set this property to an invalid value. See `System.Security.Permissions.SecurityPermissionFlag` for the valid values.</exception>
  /// <returns>One or more of the `System.Security.Permissions.SecurityPermissionFlag` values combined using a bitwise OR.</returns>
  public SecurityPermissionFlag Flags { get; set; }

  /// <summary>Gets or sets a value indicating whether code can plug into the common language runtime infrastructure, such as adding Remoting Context Sinks, Envoy Sinks and Dynamic Sinks.</summary>
  /// <returns>`true` if code can plug into the common language runtime infrastructure; otherwise, `false`.</returns>
  public bool Infrastructure { get; set; }

  /// <summary>Gets or sets a value indicating whether code can configure remoting types and channels.</summary>
  /// <returns>`true` if code can configure remoting types and channels; otherwise, `false`.</returns>
  public bool RemotingConfiguration { get; set; }

  /// <summary>Gets or sets a value indicating whether code can use a serialization formatter to serialize or deserialize an object.</summary>
  /// <returns>`true` if code can use a serialization formatter to serialize or deserialize an object; otherwise, `false`.</returns>
  public bool SerializationFormatter { get; set; }

  /// <summary>Gets or sets a value indicating whether permission to bypass code verification is declared.</summary>
  /// <returns>`true` if permission to bypass code verification is declared; otherwise, `false`.</returns>
  public bool SkipVerification { get; set; }

  /// <summary>Gets or sets a value indicating whether permission to call unmanaged code is declared.</summary>
  /// <returns>`true` if permission to call unmanaged code is declared; otherwise, `false`.</returns>
  public bool UnmanagedCode { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.Permissions.SecurityPermissionAttribute` class with the specified `System.Security.Permissions.SecurityAction`.</summary>
  /// <param name="action">One of the `System.Security.Permissions.SecurityAction` values.</param>
  public SecurityPermissionAttribute(SecurityAction action);

  /// <summary>Creates and returns a new `System.Security.Permissions.SecurityPermission`.</summary>
  /// <returns>A `System.Security.Permissions.SecurityPermission` that corresponds to this attribute.</returns>
  public IPermission CreatePermission();
}
