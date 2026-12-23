using System.ComponentModel.DataAnnotations;

/// <summary>Specifies how data fields are displayed and formatted by ASP.NET Dynamic Data.</summary>
public class DisplayFormatAttribute : Attribute {

  /// <summary>Gets or sets a value that indicates whether the formatting string that is specified by the `System.ComponentModel.DataAnnotations.DisplayFormatAttribute.DataFormatString` property is applied to the field value when the data field is in edit mode.</summary>
  /// <returns>`true` if the formatting string applies to the field value in edit mode; otherwise, `false`. The default is `false`.</returns>
  public bool ApplyFormatInEditMode { get; set; }

  /// <summary>Gets or sets a value that indicates whether empty string values ("") are automatically converted to `null` when the data field is updated in the data source.</summary>
  /// <returns>`true` if empty string values are automatically converted to `null`; otherwise, `false`. The default is `true`.</returns>
  public bool ConvertEmptyStringToNull { get; set; }

  /// <summary>Gets or sets the display format for the field value.</summary>
  /// <returns>A formatting string that specifies the display format for the value of the data field. The default is an empty string (""), which indicates that no special formatting is applied to the field value.</returns>
  public string DataFormatString { get; set; }

  /// <summary>Gets or sets a value that indicates whether the field should be HTML-encoded.</summary>
  /// <returns>`true` if the field should be HTML-encoded; otherwise, `false`.</returns>
  public bool HtmlEncode { get; set; }

  /// <summary>Gets or sets the text that is displayed for a field when the field's value is `null`.</summary>
  /// <returns>The text that is displayed for a field when the field's value is `null`. The default is an empty string (""), which indicates that this property is not set.</returns>
  public string NullDisplayText { get; set; }

  /// <summary>Gets or sets the `System.Type` that contains the resources for `System.ComponentModel.DataAnnotations.DisplayFormatAttribute.NullDisplayText`. Using `System.ComponentModel.DataAnnotations.DisplayFormatAttribute.NullDisplayTextResourceType` along with `System.ComponentModel.DataAnnotations.DisplayFormatAttribute.NullDisplayText`, allows the `System.ComponentModel.DataAnnotations.DisplayFormatAttribute.GetNullDisplayText` method to return localized values.</summary>
  public Type NullDisplayTextResourceType { get; set; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.DisplayFormatAttribute` class.</summary>
  public DisplayFormatAttribute();

  /// <summary>Returns the UI display string for `System.ComponentModel.DataAnnotations.DisplayFormatAttribute.NullDisplayText`.</summary>
  /// <exception cref="T:System.InvalidOperationException">Both the `System.ComponentModel.DataAnnotations.DisplayFormatAttribute.NullDisplayTextResourceType` and `System.ComponentModel.DataAnnotations.DisplayFormatAttribute.NullDisplayText` properties are set, but a public static property with a name matching the `System.ComponentModel.DataAnnotations.DisplayFormatAttribute.NullDisplayText` value cannot be found on the `System.ComponentModel.DataAnnotations.DisplayFormatAttribute.NullDisplayTextResourceType`.</exception>
  /// <returns>The UI display string. If `System.ComponentModel.DataAnnotations.DisplayFormatAttribute.NullDisplayTextResourceType` has not been specified, the value of `System.ComponentModel.DataAnnotations.DisplayFormatAttribute.NullDisplayText` is returned. If `System.ComponentModel.DataAnnotations.DisplayFormatAttribute.NullDisplayTextResourceType` has been specified and `System.ComponentModel.DataAnnotations.DisplayFormatAttribute.NullDisplayText` represents a resource key within that resource type, the localized value is returned. If `System.ComponentModel.DataAnnotations.DisplayFormatAttribute.NullDisplayText` and `System.ComponentModel.DataAnnotations.DisplayFormatAttribute.NullDisplayTextResourceType` have not been set, returns `null`.</returns>
  public string GetNullDisplayText();
}
