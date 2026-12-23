using System.ComponentModel;

/// <summary>Provides functionality to discover the schema for a bindable list, where the properties available for binding differ from the public properties of the object to bind to.</summary>
public interface ITypedList {

  /// <summary>Returns the `System.ComponentModel.PropertyDescriptorCollection` that represents the properties on each item used to bind data.</summary>
  /// <param name="listAccessors">An array of `System.ComponentModel.PropertyDescriptor` objects to find in the collection as bindable. This can be `null`.</param>
  /// <returns>The `System.ComponentModel.PropertyDescriptorCollection` that represents the properties on each item used to bind data.</returns>
  public PropertyDescriptorCollection GetItemProperties(PropertyDescriptor[] listAccessors);

  /// <summary>Returns the name of the list.</summary>
  /// <param name="listAccessors">An array of `System.ComponentModel.PropertyDescriptor` objects, for which the list name is returned. This can be `null`.</param>
  /// <returns>The name of the list.</returns>
  public string GetListName(PropertyDescriptor[] listAccessors);
}
