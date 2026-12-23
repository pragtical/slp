using System.ComponentModel;

/// <summary>Provides a top-level mapping layer between a COM object and a `System.ComponentModel.TypeDescriptor`.</summary>
public interface IComNativeDescriptorHandler {

  /// <summary>Gets the attributes for the specified component.</summary>
  /// <param name="component">The component to get attributes for.</param>
  /// <returns>A collection of attributes for `component`.</returns>
  public AttributeCollection GetAttributes(object component);

  /// <summary>Gets the class name for the specified component.</summary>
  /// <param name="component">The component to get the class name for.</param>
  /// <returns>The name of the class that corresponds with `component`.</returns>
  public string GetClassName(object component);

  /// <summary>Gets the type converter for the specified component.</summary>
  /// <param name="component">The component to get the `System.ComponentModel.TypeConverter` for.</param>
  /// <returns>The `System.ComponentModel.TypeConverter` for `component`.</returns>
  public TypeConverter GetConverter(object component);

  /// <summary>Gets the default event for the specified component.</summary>
  /// <param name="component">The component to get the default event for.</param>
  /// <returns>An `System.ComponentModel.EventDescriptor` that represents `component`'s default event.</returns>
  public EventDescriptor GetDefaultEvent(object component);

  /// <summary>Gets the default property for the specified component.</summary>
  /// <param name="component">The component to get the default property for.</param>
  /// <returns>A `System.ComponentModel.PropertyDescriptor` that represents `component`'s default property.</returns>
  public PropertyDescriptor GetDefaultProperty(object component);

  /// <summary>Gets the editor for the specified component.</summary>
  /// <param name="component">The component to get the editor for.</param>
  /// <param name="baseEditorType">The base type of the editor for `component`.</param>
  /// <returns>The editor for `component`.</returns>
  public object GetEditor(object component, Type baseEditorType);

  /// <summary>Gets the events for the specified component.</summary>
  /// <param name="component">The component to get events for.</param>
  /// <returns>A collection of event descriptors for `component`.</returns>
  public EventDescriptorCollection GetEvents(object component);

  /// <summary>Gets the events with the specified attributes for the specified component.</summary>
  /// <param name="component">The component to get events for.</param>
  /// <param name="attributes">The attributes used to filter events.</param>
  /// <returns>A collection of event descriptors for `component`.</returns>
  public EventDescriptorCollection GetEvents(object component, Attribute[] attributes);

  /// <summary>Gets the name of the specified component.</summary>
  /// <param name="component">The component to get the name of.</param>
  /// <returns>The name of `component`.</returns>
  public string GetName(object component);

  /// <summary>Gets the properties with the specified attributes for the specified component.</summary>
  /// <param name="component">The component to get events for.</param>
  /// <param name="attributes">The attributes used to filter properties.</param>
  /// <returns>A collection of property descriptors for `component`.</returns>
  public PropertyDescriptorCollection GetProperties(object component, Attribute[] attributes);

  /// <summary>Gets the value of the property that has the specified dispatch identifier.</summary>
  /// <param name="component">The object to which the property belongs.</param>
  /// <param name="dispid">The dispatch identifier.</param>
  /// <param name="success">A `System.Boolean`, passed by reference, that represents whether the property was retrieved.</param>
  /// <returns>The value of the property that has the specified dispatch identifier.</returns>
  public object GetPropertyValue(object component, int dispid, ref bool success);

  /// <summary>Gets the value of the property that has the specified name.</summary>
  /// <param name="component">The object to which the property belongs.</param>
  /// <param name="propertyName">The name of the property.</param>
  /// <param name="success">A `System.Boolean`, passed by reference, that represents whether the property was retrieved.</param>
  /// <returns>The value of the property that has the specified name.</returns>
  public object GetPropertyValue(object component, string propertyName, ref bool success);
}
