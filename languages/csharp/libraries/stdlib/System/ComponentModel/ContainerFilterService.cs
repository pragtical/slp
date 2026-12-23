using System.ComponentModel;

/// <summary>Provides a base class for the container filter service.</summary>
public class ContainerFilterService {

  /// <summary>Filters the component collection.</summary>
  /// <param name="components">The component collection to filter.</param>
  /// <returns>A `System.ComponentModel.ComponentCollection` that represents a modified collection.</returns>
  public ComponentCollection FilterComponents(ComponentCollection components);
}
