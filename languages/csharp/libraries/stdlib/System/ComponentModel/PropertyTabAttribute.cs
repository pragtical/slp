using System.ComponentModel;

/// <summary>Identifies the property tab or tabs to display for the specified class or classes.</summary>
public class PropertyTabAttribute : Attribute {

  /// <summary>Gets the types of tabs that this attribute uses.</summary>
  /// <exception cref="T:System.TypeLoadException">The types specified by the `System.ComponentModel.PropertyTabAttribute.TabClassNames` property could not be found.</exception>
  /// <returns>An array of types indicating the types of tabs that this attribute uses.</returns>
  public Type[] TabClasses { get; }

  /// <summary>Gets an array of tab scopes of each tab of this `System.ComponentModel.PropertyTabAttribute`.</summary>
  /// <returns>An array of `System.ComponentModel.PropertyTabScope` objects that indicate the scopes of the tabs.</returns>
  public PropertyTabScope[] TabScopes { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.PropertyTabAttribute` class.</summary>
  public PropertyTabAttribute();

  /// <summary>Initializes a new instance of the `System.ComponentModel.PropertyTabAttribute` class using the specified tab class name.</summary>
  /// <param name="tabClassName">The assembly qualified name of the type of tab to create. For an example of this format convention, see `System.Type.AssemblyQualifiedName`.</param>
  public PropertyTabAttribute(string tabClassName);

  /// <summary>Initializes a new instance of the `System.ComponentModel.PropertyTabAttribute` class using the specified tab class name and tab scope.</summary>
  /// <param name="tabClassName">The assembly qualified name of the type of tab to create. For an example of this format convention, see `System.Type.AssemblyQualifiedName`.</param>
  /// <param name="tabScope">A `System.ComponentModel.PropertyTabScope` that indicates the scope of this tab. If the scope is `System.ComponentModel.PropertyTabScope.Component`, it is shown only for components with the corresponding `System.ComponentModel.PropertyTabAttribute`. If it is `System.ComponentModel.PropertyTabScope.Document`, it is shown for all components on the document.</param>
  /// <exception cref="T:System.ArgumentException">`tabScope` is not `System.ComponentModel.PropertyTabScope.Document` or `System.ComponentModel.PropertyTabScope.Component`.</exception>
  public PropertyTabAttribute(string tabClassName, PropertyTabScope tabScope);

  /// <summary>Initializes a new instance of the `System.ComponentModel.PropertyTabAttribute` class using the specified type of tab.</summary>
  /// <param name="tabClass">The type of tab to create.</param>
  public PropertyTabAttribute(Type tabClass);

  /// <summary>Initializes a new instance of the `System.ComponentModel.PropertyTabAttribute` class using the specified type of tab and tab scope.</summary>
  /// <param name="tabClass">The type of tab to create.</param>
  /// <param name="tabScope">A `System.ComponentModel.PropertyTabScope` that indicates the scope of this tab. If the scope is `System.ComponentModel.PropertyTabScope.Component`, it is shown only for components with the corresponding `System.ComponentModel.PropertyTabAttribute`. If it is `System.ComponentModel.PropertyTabScope.Document`, it is shown for all components on the document.</param>
  /// <exception cref="T:System.ArgumentException">`tabScope` is not `System.ComponentModel.PropertyTabScope.Document` or `System.ComponentModel.PropertyTabScope.Component`.</exception>
  public PropertyTabAttribute(Type tabClass, PropertyTabScope tabScope);

  /// <summary>Returns a value indicating whether this instance is equal to a specified attribute.</summary>
  /// <param name="other">A `System.ComponentModel.PropertyTabAttribute` to compare to this instance, or `null`.</param>
  /// <exception cref="T:System.TypeLoadException">The types specified by the `System.ComponentModel.PropertyTabAttribute.TabClassNames` property of the `other` parameter cannot be found.</exception>
  /// <returns>`true` if the `System.ComponentModel.PropertyTabAttribute` instances are equal; otherwise, `false`.</returns>
  public bool Equals(PropertyTabAttribute other);

  /// <summary>Returns a value indicating whether this instance is equal to a specified object.</summary>
  /// <param name="other">An object to compare to this instance, or `null`.</param>
  /// <exception cref="T:System.TypeLoadException">The types specified by the `System.ComponentModel.PropertyTabAttribute.TabClassNames` property of the `other` parameter could not be found.</exception>
  /// <returns>`true` if `other` refers to the same `System.ComponentModel.PropertyTabAttribute` instance; otherwise, `false`.</returns>
  public bool Equals(object other);

  /// <summary>Gets the hash code for this object.</summary>
  /// <returns>The hash code for the object the attribute belongs to.</returns>
  public int GetHashCode();
}
