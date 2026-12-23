using System.ComponentModel.DataAnnotations;

/// <summary>Provides a general-purpose attribute that lets you specify localizable strings for types and members of entity partial classes.</summary>
public class DisplayAttribute : Attribute {

  /// <summary>Gets or sets a value that indicates whether UI should be generated automatically in order to display this field.</summary>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to get the property value before it was set.</exception>
  /// <returns>`true` if UI should be generated automatically to display this field; otherwise, `false`.</returns>
  public bool AutoGenerateField { get; set; }

  /// <summary>Gets or sets a value that indicates whether filtering UI is automatically displayed for this field.</summary>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to get the property value before it was set.</exception>
  /// <returns>`true` if UI should be generated automatically to display filtering for this field; otherwise, `false`.</returns>
  public bool AutoGenerateFilter { get; set; }

  /// <summary>Gets or sets a value that is used to display a description in the UI.</summary>
  /// <returns>The value that is used to display a description in the UI.</returns>
  public string Description { get; set; }

  /// <summary>Gets or sets a value that is used to group fields in the UI.</summary>
  /// <returns>A value that is used to group fields in the UI.</returns>
  public string GroupName { get; set; }

  /// <summary>Gets or sets a value that is used for display in the UI.</summary>
  /// <returns>A value that is used for display in the UI.</returns>
  public string Name { get; set; }

  /// <summary>Gets or sets the order weight of the column.</summary>
  /// <exception cref="T:System.InvalidOperationException">The getter of this property has been invoked but its value has not been explicitly set using the setter.</exception>
  /// <returns>The order weight of the column.</returns>
  public int Order { get; set; }

  /// <summary>Gets or sets a value that will be used to set the watermark for prompts in the UI.</summary>
  /// <returns>A value that will be used to display a watermark in the UI.</returns>
  public string Prompt { get; set; }

  /// <summary>Gets or sets the type that contains the resources for the `System.ComponentModel.DataAnnotations.DisplayAttribute.ShortName`, `System.ComponentModel.DataAnnotations.DisplayAttribute.Name`, `System.ComponentModel.DataAnnotations.DisplayAttribute.Prompt`, and `System.ComponentModel.DataAnnotations.DisplayAttribute.Description` properties.</summary>
  /// <returns>The type of the resource that contains the `System.ComponentModel.DataAnnotations.DisplayAttribute.ShortName`, `System.ComponentModel.DataAnnotations.DisplayAttribute.Name`, `System.ComponentModel.DataAnnotations.DisplayAttribute.Prompt`, and `System.ComponentModel.DataAnnotations.DisplayAttribute.Description` properties.</returns>
  public Type ResourceType { get; set; }

  /// <summary>Gets or sets a value that is used for the grid column label.</summary>
  /// <returns>A value that is for the grid column label.</returns>
  public string ShortName { get; set; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.DisplayAttribute` class.</summary>
  public DisplayAttribute();

  /// <summary>Returns the value of the `System.ComponentModel.DataAnnotations.DisplayAttribute.AutoGenerateField` property.</summary>
  /// <returns>The value of `System.ComponentModel.DataAnnotations.DisplayAttribute.AutoGenerateField` if the property has been initialized; otherwise, `null`.</returns>
  public Nullable<bool> GetAutoGenerateField();

  /// <summary>Returns a value that indicates whether UI should be generated automatically in order to display filtering for this field.</summary>
  /// <returns>The value of `System.ComponentModel.DataAnnotations.DisplayAttribute.AutoGenerateFilter` if the property has been initialized; otherwise, `null`.</returns>
  public Nullable<bool> GetAutoGenerateFilter();

  /// <summary>Returns the value of the `System.ComponentModel.DataAnnotations.DisplayAttribute.Description` property.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.ComponentModel.DataAnnotations.DisplayAttribute.ResourceType` property and the `System.ComponentModel.DataAnnotations.DisplayAttribute.Description` property are initialized, but a public static property that has a name that matches the `System.ComponentModel.DataAnnotations.DisplayAttribute.Description` value could not be found for the `System.ComponentModel.DataAnnotations.DisplayAttribute.ResourceType` property.</exception>
  /// <returns>The localized description, if the `System.ComponentModel.DataAnnotations.DisplayAttribute.ResourceType` has been specified and the `System.ComponentModel.DataAnnotations.DisplayAttribute.Description` property represents a resource key; otherwise, the non-localized value of the `System.ComponentModel.DataAnnotations.DisplayAttribute.Description` property.</returns>
  public string GetDescription();

  /// <summary>Returns the value of the `System.ComponentModel.DataAnnotations.DisplayAttribute.GroupName` property.</summary>
  /// <exception cref="T:System.InvalidOperationException">Both the `System.ComponentModel.DataAnnotations.DisplayAttribute.ResourceType` property and `System.ComponentModel.DataAnnotations.DisplayAttribute.GroupName` properties were set, but a public static property with a name matching the `System.ComponentModel.DataAnnotations.DisplayAttribute.GroupName` value couldn't be found on the `System.ComponentModel.DataAnnotations.DisplayAttribute.ResourceType`.</exception>
  /// <returns>A value that will be used for grouping fields in the UI, if `System.ComponentModel.DataAnnotations.DisplayAttribute.GroupName` has been initialized; otherwise, `null`. If the `System.ComponentModel.DataAnnotations.DisplayAttribute.ResourceType` property has been specified and the `System.ComponentModel.DataAnnotations.DisplayAttribute.GroupName` property represents a resource key, a localized string is returned; otherwise, a non-localized string is returned.</returns>
  public string GetGroupName();

  /// <summary>Returns a value that is used for field display in the UI.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.ComponentModel.DataAnnotations.DisplayAttribute.ResourceType` property and the `System.ComponentModel.DataAnnotations.DisplayAttribute.Name` property are initialized, but a public static property that has a name that matches the `System.ComponentModel.DataAnnotations.DisplayAttribute.Name` value could not be found for the `System.ComponentModel.DataAnnotations.DisplayAttribute.ResourceType` property.</exception>
  /// <returns>The localized string for the `System.ComponentModel.DataAnnotations.DisplayAttribute.Name` property, if the `System.ComponentModel.DataAnnotations.DisplayAttribute.ResourceType` property has been specified and the `System.ComponentModel.DataAnnotations.DisplayAttribute.Name` property represents a resource key; otherwise, the non-localized value of the `System.ComponentModel.DataAnnotations.DisplayAttribute.Name` property.</returns>
  public string GetName();

  /// <summary>Returns the value of the `System.ComponentModel.DataAnnotations.DisplayAttribute.Order` property.</summary>
  /// <returns>The value of the `System.ComponentModel.DataAnnotations.DisplayAttribute.Order` property, if it has been set; otherwise, `null`.</returns>
  public Nullable<int> GetOrder();

  /// <summary>Returns the value of the `System.ComponentModel.DataAnnotations.DisplayAttribute.Prompt` property.</summary>
  /// <exception cref="T:System.InvalidOperationException">Both the `System.ComponentModel.DataAnnotations.DisplayAttribute.ResourceType` property and `System.ComponentModel.DataAnnotations.DisplayAttribute.Prompt` properties were set, but a public static property with a name matching the `System.ComponentModel.DataAnnotations.DisplayAttribute.Prompt` value couldn't be found on the `System.ComponentModel.DataAnnotations.DisplayAttribute.ResourceType`.</exception>
  /// <returns>The localized string for the `System.ComponentModel.DataAnnotations.DisplayAttribute.Prompt` property if the `System.ComponentModel.DataAnnotations.DisplayAttribute.ResourceType` property has been specified and if the `System.ComponentModel.DataAnnotations.DisplayAttribute.Prompt` property represents a resource key; otherwise, the non-localized value of the `System.ComponentModel.DataAnnotations.DisplayAttribute.Prompt` property.</returns>
  public string GetPrompt();

  /// <summary>Returns the value of the `System.ComponentModel.DataAnnotations.DisplayAttribute.ShortName` property.</summary>
  /// <exception cref="T:System.InvalidOperationException">Both the `System.ComponentModel.DataAnnotations.DisplayAttribute.ResourceType` property and `System.ComponentModel.DataAnnotations.DisplayAttribute.ShortName` properties were set, but a public static property with a name matching the `System.ComponentModel.DataAnnotations.DisplayAttribute.ShortName` value couldn't be found on the `System.ComponentModel.DataAnnotations.DisplayAttribute.ResourceType`.</exception>
  /// <returns>The localized string for the `System.ComponentModel.DataAnnotations.DisplayAttribute.ShortName` property if the `System.ComponentModel.DataAnnotations.DisplayAttribute.ResourceType` property has been specified and if the `System.ComponentModel.DataAnnotations.DisplayAttribute.ShortName` property represents a resource key; otherwise, the non-localized value of the `System.ComponentModel.DataAnnotations.DisplayAttribute.ShortName` value property.</returns>
  public string GetShortName();
}
