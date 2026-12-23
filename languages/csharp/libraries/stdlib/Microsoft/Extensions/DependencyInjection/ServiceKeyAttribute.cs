using Microsoft.Extensions.DependencyInjection;

/// <summary>Specifies the parameter to inject the key that was used for registration or resolution.</summary>
public class ServiceKeyAttribute : Attribute {

  /// <summary>Call `new ServiceKeyAttribute()`.</summary>
  public ServiceKeyAttribute();
}
