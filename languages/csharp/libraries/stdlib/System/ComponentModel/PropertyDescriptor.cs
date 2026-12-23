using System.ComponentModel;

/// <summary>Provides an abstraction of a property on a class.</summary>
public class PropertyDescriptor : MemberDescriptor {

  /// <summary>When overridden in a derived class, gets the type of the component this property is bound to.</summary>
  /// <returns>A `System.Type` that represents the type of component this property is bound to. When the `System.ComponentModel.PropertyDescriptor.GetValue(System.Object)` or `System.ComponentModel.PropertyDescriptor.SetValue(System.Object,System.Object)` methods are invoked, the object specified might be an instance of this type.</returns>
  public Type ComponentType { get; }

  /// <summary>Gets the type converter for this property.</summary>
  /// <returns>A `System.ComponentModel.TypeConverter` that is used to convert the `System.Type` of this property.</returns>
  public TypeConverter Converter { get; }

  /// <summary>Gets the type converter for this property.</summary>
  public TypeConverter ConverterFromRegisteredType { get; }

  /// <summary>Gets a value indicating whether this property should be localized, as specified in the `System.ComponentModel.LocalizableAttribute`.</summary>
  /// <returns>`true` if the member is marked with the `System.ComponentModel.LocalizableAttribute` set to `true`; otherwise, `false`.</returns>
  public bool IsLocalizable { get; }

  /// <summary>When overridden in a derived class, gets a value indicating whether this property is read-only.</summary>
  /// <returns>`true` if the property is read-only; otherwise, `false`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>When overridden in a derived class, gets the type of the property.</summary>
  /// <returns>A `System.Type` that represents the type of the property.</returns>
  public Type PropertyType { get; }

  /// <summary>Gets a value indicating whether this property should be serialized, as specified in the `System.ComponentModel.DesignerSerializationVisibilityAttribute`.</summary>
  /// <returns>One of the `System.ComponentModel.DesignerSerializationVisibility` enumeration values that specifies whether this property should be serialized.</returns>
  public DesignerSerializationVisibility SerializationVisibility { get; }

  /// <summary>Gets a value indicating whether value change notifications for this property may originate from outside the property descriptor.</summary>
  /// <returns>`true` if value change notifications may originate from outside the property descriptor; otherwise, `false`.</returns>
  public bool SupportsChangeEvents { get; }

  /// <summary>Enables other objects to be notified when this property changes.</summary>
  /// <param name="component">The component to add the handler for.</param>
  /// <param name="handler">The delegate to add as a listener.</param>
  /// <exception cref="T:System.ArgumentNullException">`component` or `handler` is `null`.</exception>
  public void AddValueChanged(object component, EventHandler handler);

  /// <summary>When overridden in a derived class, returns whether resetting an object changes its value.</summary>
  /// <param name="component">The component to test for reset capability.</param>
  /// <returns>`true` if resetting the component changes its value; otherwise, `false`.</returns>
  public bool CanResetValue(object component);

  /// <summary>Compares this to another object to see if they are equivalent.</summary>
  /// <param name="obj">The object to compare to this `System.ComponentModel.PropertyDescriptor`.</param>
  /// <returns>`true` if the values are equivalent; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the default `System.ComponentModel.PropertyDescriptorCollection`.</summary>
  /// <returns>A collection of property descriptor.</returns>
  public PropertyDescriptorCollection GetChildProperties();

  /// <summary>Returns a `System.ComponentModel.PropertyDescriptorCollection` using a specified array of attributes as a filter.</summary>
  /// <param name="filter">An array of type `System.Attribute` to use as a filter.</param>
  /// <returns>A `System.ComponentModel.PropertyDescriptorCollection` with the properties that match the specified attributes.</returns>
  public PropertyDescriptorCollection GetChildProperties(Attribute[] filter);

  /// <summary>Returns a `System.ComponentModel.PropertyDescriptorCollection` for a given object.</summary>
  /// <param name="instance">A component to get the properties for.</param>
  /// <returns>A `System.ComponentModel.PropertyDescriptorCollection` with the properties for the specified component.</returns>
  public PropertyDescriptorCollection GetChildProperties(object instance);

  /// <summary>Returns a `System.ComponentModel.PropertyDescriptorCollection` for a given object using a specified array of attributes as a filter.</summary>
  /// <param name="instance">A component to get the properties for.</param>
  /// <param name="filter">An array of type `System.Attribute` to use as a filter.</param>
  /// <returns>A `System.ComponentModel.PropertyDescriptorCollection` with the properties that match the specified attributes for the specified component.</returns>
  public PropertyDescriptorCollection GetChildProperties(object instance, Attribute[] filter);

  /// <summary>Gets an editor of the specified type.</summary>
  /// <param name="editorBaseType">The base type of editor, which is used to differentiate between multiple editors that a property supports.</param>
  /// <returns>An instance of the requested editor type, or `null` if an editor cannot be found.</returns>
  public object GetEditor(Type editorBaseType);

  /// <summary>Returns the hash code for this object.</summary>
  /// <returns>The hash code for this object.</returns>
  public int GetHashCode();

  /// <summary>When overridden in a derived class, gets the current value of the property on a component.</summary>
  /// <param name="component">The component with the property for which to retrieve the value.</param>
  /// <returns>The value of a property for a given component.</returns>
  public object GetValue(object component);

  /// <summary>Enables other objects to be notified when this property changes.</summary>
  /// <param name="component">The component to remove the handler for.</param>
  /// <param name="handler">The delegate to remove as a listener.</param>
  /// <exception cref="T:System.ArgumentNullException">`component` or `handler` is `null`.</exception>
  public void RemoveValueChanged(object component, EventHandler handler);

  /// <summary>When overridden in a derived class, resets the value for this property of the component to the default value.</summary>
  /// <param name="component">The component with the property value that is to be reset to the default value.</param>
  public void ResetValue(object component);

  /// <summary>When overridden in a derived class, sets the value of the component to a different value.</summary>
  /// <param name="component">The component with the property value that is to be set.</param>
  /// <param name="value">The new value.</param>
  public void SetValue(object component, object value);

  /// <summary>When overridden in a derived class, determines a value indicating whether the value of this property needs to be persisted.</summary>
  /// <param name="component">The component with the property to be examined for persistence.</param>
  /// <returns>`true` if the property should be persisted; otherwise, `false`.</returns>
  public bool ShouldSerializeValue(object component);
}
