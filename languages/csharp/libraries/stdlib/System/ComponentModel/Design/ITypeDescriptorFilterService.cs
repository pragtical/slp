using System.ComponentModel.Design;

/// <summary>Provides an interface to modify the set of member descriptors for a component in design mode.</summary>
public interface ITypeDescriptorFilterService {

  /// <summary>Filters the attributes that a component exposes through a `System.ComponentModel.TypeDescriptor`.</summary>
  /// <param name="component">The component to filter the attributes of.</param>
  /// <param name="attributes">A dictionary of attributes that can be modified.</param>
  /// <returns>`true` if the set of filtered attributes is to be cached; `false` if the filter service must query again.</returns>
  public bool FilterAttributes(IComponent component, IDictionary attributes);

  /// <summary>Filters the events that a component exposes through a `System.ComponentModel.TypeDescriptor`.</summary>
  /// <param name="component">The component to filter events for.</param>
  /// <param name="events">A dictionary of events that can be modified.</param>
  /// <returns>`true` if the set of filtered events is to be cached; `false` if the filter service must query again.</returns>
  public bool FilterEvents(IComponent component, IDictionary events);

  /// <summary>Filters the properties that a component exposes through a `System.ComponentModel.TypeDescriptor`.</summary>
  /// <param name="component">The component to filter properties for.</param>
  /// <param name="properties">A dictionary of properties that can be modified.</param>
  /// <returns>`true` if the set of filtered properties is to be cached; `false` if the filter service must query again.</returns>
  public bool FilterProperties(IComponent component, IDictionary properties);
}
