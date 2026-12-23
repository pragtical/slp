using System.ComponentModel.Design;

/// <summary>Provides an interface that enables a designer to access and filter the dictionaries of a `System.ComponentModel.TypeDescriptor` that stores the property, attribute, and event descriptors that a component designer can expose to the design-time environment.</summary>
public interface IDesignerFilter {

  /// <summary>When overridden in a derived class, allows a designer to change or remove items from the set of attributes that it exposes through a `System.ComponentModel.TypeDescriptor`.</summary>
  /// <param name="attributes">The `System.Attribute` objects for the class of the component. The keys in the dictionary of attributes are the `System.Attribute.TypeId` values of the attributes.</param>
  public void PostFilterAttributes(IDictionary attributes);

  /// <summary>When overridden in a derived class, allows a designer to change or remove items from the set of events that it exposes through a `System.ComponentModel.TypeDescriptor`.</summary>
  /// <param name="events">The `System.ComponentModel.EventDescriptor` objects that represent the events of the class of the component. The keys in the dictionary of events are event names.</param>
  public void PostFilterEvents(IDictionary events);

  /// <summary>When overridden in a derived class, allows a designer to change or remove items from the set of properties that it exposes through a `System.ComponentModel.TypeDescriptor`.</summary>
  /// <param name="properties">The `System.ComponentModel.PropertyDescriptor` objects that represent the properties of the class of the component. The keys in the dictionary of properties are property names.</param>
  public void PostFilterProperties(IDictionary properties);

  /// <summary>When overridden in a derived class, allows a designer to add items to the set of attributes that it exposes through a `System.ComponentModel.TypeDescriptor`.</summary>
  /// <param name="attributes">The `System.Attribute` objects for the class of the component. The keys in the dictionary of attributes are the `System.Attribute.TypeId` values of the attributes.</param>
  public void PreFilterAttributes(IDictionary attributes);

  /// <summary>When overridden in a derived class, allows a designer to add items to the set of events that it exposes through a `System.ComponentModel.TypeDescriptor`.</summary>
  /// <param name="events">The `System.ComponentModel.EventDescriptor` objects that represent the events of the class of the component. The keys in the dictionary of events are event names.</param>
  public void PreFilterEvents(IDictionary events);

  /// <summary>When overridden in a derived class, allows a designer to add items to the set of properties that it exposes through a `System.ComponentModel.TypeDescriptor`.</summary>
  /// <param name="properties">The `System.ComponentModel.PropertyDescriptor` objects that represent the properties of the class of the component. The keys in the dictionary of properties are property names.</param>
  public void PreFilterProperties(IDictionary properties);
}
