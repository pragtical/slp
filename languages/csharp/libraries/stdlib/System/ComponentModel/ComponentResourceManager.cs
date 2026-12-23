using System.ComponentModel;

/// <summary>Provides simple functionality for enumerating resources for a component or object. The `System.ComponentModel.ComponentResourceManager` class is a `System.Resources.ResourceManager`.</summary>
public class ComponentResourceManager : ResourceManager {

  /// <summary>Initializes a new instance of the `System.ComponentModel.ComponentResourceManager` class with default values.</summary>
  public ComponentResourceManager();

  /// <summary>Creates a `System.ComponentModel.ComponentResourceManager` that looks up resources in satellite assemblies based on information from the specified `System.Type`.</summary>
  /// <param name="t">A `System.Type` from which the `System.ComponentModel.ComponentResourceManager` derives all information for finding resource files.</param>
  public ComponentResourceManager(Type t);

  /// <summary>Applies a resource's value to the corresponding property of the object.</summary>
  /// <param name="value">An `System.Object` that contains the property value to be applied.</param>
  /// <param name="objectName">A `System.String` that contains the name of the object to look up in the resources.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` or `objectName` is `null`.</exception>
  public void ApplyResources(object value, string objectName);

  /// <summary>Applies a resource's value to the corresponding property of the object.</summary>
  /// <param name="value">An `System.Object` that contains the property value to be applied.</param>
  /// <param name="objectName">A `System.String` that contains the name of the object to look up in the resources.</param>
  /// <param name="culture">The culture for which to apply resources.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` or `objectName` is `null`.</exception>
  public void ApplyResources(object value, string objectName, CultureInfo culture);

  /// <summary>Examines all the resources for the provided culture. When it finds a resource with a key in the format of "[objectName].[property name]" or "[objectName]-[property name]" it will apply that resource's value to the corresponding property on the object. If there is no matching property the resource will be ignored.</summary>
  /// <param name="value">An `System.Object` that contains the property value to be applied.</param>
  /// <param name="objectName">A `System.String` that contains the name of the object to look up in the resources.</param>
  /// <param name="culture">The culture for which to apply resources.</param>
  public void ApplyResourcesToRegisteredType(object value, string objectName, CultureInfo culture);
}
