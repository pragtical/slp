using System.Security;

/// <summary>Allows managed code to call into unmanaged code without a stack walk. This class cannot be inherited.</summary>
public class SuppressUnmanagedCodeSecurityAttribute : Attribute {

  /// <summary>Initializes a new instance of the `System.Security.SuppressUnmanagedCodeSecurityAttribute` class.</summary>
  public SuppressUnmanagedCodeSecurityAttribute();
}
