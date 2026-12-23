using Microsoft.Extensions.DependencyInjection;

/// <summary>Marks the constructor to be used when activating type using `Microsoft.Extensions.DependencyInjection.ActivatorUtilities`.</summary>
public class ActivatorUtilitiesConstructorAttribute : Attribute {

  /// <summary>Call `new ActivatorUtilitiesConstructorAttribute()`.</summary>
  public ActivatorUtilitiesConstructorAttribute();
}
