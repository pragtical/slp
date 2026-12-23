using Microsoft.Extensions.DependencyInjection;

/// <summary>Indicates that the parameter should be bound using the keyed service registered with the specified key.</summary>
public class FromKeyedServicesAttribute : Attribute {

  /// <summary>The key of the keyed service to bind to.</summary>
  public object Key { get; }

  /// <summary>Gets the mode used to look up the service key.</summary>
  public ServiceKeyLookupMode LookupMode { get; }

  /// <summary>Creates a new `Microsoft.Extensions.DependencyInjection.FromKeyedServicesAttribute` instance with `Microsoft.Extensions.DependencyInjection.FromKeyedServicesAttribute.LookupMode` set to `Microsoft.Extensions.DependencyInjection.ServiceKeyLookupMode.InheritKey`.</summary>
  public FromKeyedServicesAttribute();

  /// <summary>Creates a new `Microsoft.Extensions.DependencyInjection.FromKeyedServicesAttribute` instance.</summary>
  /// <param name="key">The key of the keyed service to bind to.</param>
  public FromKeyedServicesAttribute(object key);
}
