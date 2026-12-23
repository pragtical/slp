using System.Runtime.Versioning;

/// <summary>Specifies the resource consumed by the member of a class. This class cannot be inherited.</summary>
public class ResourceConsumptionAttribute : Attribute {

  /// <summary>Gets the consumption scope for this member.</summary>
  /// <returns>A `System.Runtime.Versioning.ResourceScope` object specifying the resource scope used by this member.</returns>
  public ResourceScope ConsumptionScope { get; }

  /// <summary>Gets the resource scope for the consumed resource.</summary>
  /// <returns>A `System.Runtime.Versioning.ResourceScope` object specifying the resource scope of the consumed member.</returns>
  public ResourceScope ResourceScope { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.Versioning.ResourceConsumptionAttribute` class specifying the scope of the consumed resource.</summary>
  /// <param name="resourceScope">The `System.Runtime.Versioning.ResourceScope` for the consumed resource.</param>
  public ResourceConsumptionAttribute(ResourceScope resourceScope);

  /// <summary>Initializes a new instance of the `System.Runtime.Versioning.ResourceConsumptionAttribute` class specifying the scope of the consumed resource and the scope of how it is consumed.</summary>
  /// <param name="resourceScope">The `System.Runtime.Versioning.ResourceScope` for the consumed resource.</param>
  /// <param name="consumptionScope">The `System.Runtime.Versioning.ResourceScope` used by this member.</param>
  public ResourceConsumptionAttribute(ResourceScope resourceScope, ResourceScope consumptionScope);
}
