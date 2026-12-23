using System.ComponentModel;

/// <summary>Provides a simple default implementation of the `System.ComponentModel.ICustomTypeDescriptor` interface.</summary>
public class CustomTypeDescriptor {

  /// <summary>Gets a value that indicates whether types are required to be registered through `System.ComponentModel.TypeDescriptionProvider.RegisterType`.</summary>
  public Nullable<bool> RequireRegisteredTypes { get; }

  /// <summary>Returns a collection of custom attributes for the type represented by this type descriptor.</summary>
  /// <returns>An `System.ComponentModel.AttributeCollection` containing the attributes for the type. The default is `System.ComponentModel.AttributeCollection.Empty`.</returns>
  public AttributeCollection GetAttributes();

  /// <summary>Returns the fully qualified name of the class represented by this type descriptor.</summary>
  /// <returns>A `System.String` containing the fully qualified class name of the type this type descriptor is describing. The default is `null`.</returns>
  public string GetClassName();

  /// <summary>Returns the name of the class represented by this type descriptor.</summary>
  /// <returns>A `System.String` containing the name of the component instance this type descriptor is describing. The default is `null`.</returns>
  public string GetComponentName();

  /// <summary>Returns a type converter for the type represented by this type descriptor.</summary>
  /// <returns>A `System.ComponentModel.TypeConverter` for the type represented by this type descriptor. The default is a newly created `System.ComponentModel.TypeConverter`.</returns>
  public TypeConverter GetConverter();

  /// <summary>Returns a type converter for the type this type descriptor is representing.</summary>
  /// <returns>A `System.ComponentModel.TypeConverter` for the type represented by this type descriptor.</returns>
  public TypeConverter GetConverterFromRegisteredType();

  /// <summary>Returns the event descriptor for the default event of the object represented by this type descriptor.</summary>
  /// <returns>The `System.ComponentModel.EventDescriptor` for the default event on the object represented by this type descriptor. The default is `null`.</returns>
  public EventDescriptor GetDefaultEvent();

  /// <summary>Returns the property descriptor for the default property of the object represented by this type descriptor.</summary>
  /// <returns>A `System.ComponentModel.PropertyDescriptor` for the default property on the object represented by this type descriptor. The default is `null`.</returns>
  public PropertyDescriptor GetDefaultProperty();

  /// <summary>Returns an editor of the specified type that is to be associated with the class represented by this type descriptor.</summary>
  /// <param name="editorBaseType">The base type of the editor to retrieve.</param>
  /// <returns>An editor of the given type that is to be associated with the class represented by this type descriptor. The default is `null`.</returns>
  public object GetEditor(Type editorBaseType);

  /// <summary>Returns a collection of event descriptors for the object represented by this type descriptor.</summary>
  /// <returns>An `System.ComponentModel.EventDescriptorCollection` containing the event descriptors for the object represented by this type descriptor. The default is `System.ComponentModel.EventDescriptorCollection.Empty`.</returns>
  public EventDescriptorCollection GetEvents();

  /// <summary>Returns a collection of event descriptors for the object this type descriptor is representing.</summary>
  /// <returns>An `System.ComponentModel.EventDescriptorCollection` containing the event descriptors for the object represented by this type descriptor.</returns>
  public EventDescriptorCollection GetEventsFromRegisteredType();

  /// <summary>Returns a filtered collection of event descriptors for the object represented by this type descriptor.</summary>
  /// <param name="attributes">An array of attributes to use as a filter. This can be `null`.</param>
  /// <returns>An `System.ComponentModel.EventDescriptorCollection` containing the event descriptions for the object represented by this type descriptor. The default is `System.ComponentModel.EventDescriptorCollection.Empty`.</returns>
  public EventDescriptorCollection GetEvents(Attribute[] attributes);

  /// <summary>Returns a collection of property descriptors for the object represented by this type descriptor.</summary>
  /// <returns>A `System.ComponentModel.PropertyDescriptorCollection` containing the property descriptions for the object represented by this type descriptor. The default is `System.ComponentModel.PropertyDescriptorCollection.Empty`.</returns>
  public PropertyDescriptorCollection GetProperties();

  /// <summary>Returns a collection of property descriptors for the object this type descriptor is representing.</summary>
  /// <returns>A `System.ComponentModel.PropertyDescriptorCollection` containing the property descriptions for the object represented by this type descriptor.</returns>
  public PropertyDescriptorCollection GetPropertiesFromRegisteredType();

  /// <summary>Returns a filtered collection of property descriptors for the object represented by this type descriptor.</summary>
  /// <param name="attributes">An array of attributes to use as a filter. This can be `null`.</param>
  /// <returns>A `System.ComponentModel.PropertyDescriptorCollection` containing the property descriptions for the object represented by this type descriptor. The default is `System.ComponentModel.PropertyDescriptorCollection.Empty`.</returns>
  public PropertyDescriptorCollection GetProperties(Attribute[] attributes);

  /// <summary>Returns an object that contains the property described by the specified property descriptor.</summary>
  /// <param name="pd">The property descriptor for which to retrieve the owning object.</param>
  /// <returns>An `System.Object` that owns the given property specified by the type descriptor. The default is `null`.</returns>
  public object GetPropertyOwner(PropertyDescriptor pd);
}
