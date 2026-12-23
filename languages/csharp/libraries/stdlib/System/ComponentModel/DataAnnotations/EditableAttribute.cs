using System.ComponentModel.DataAnnotations;

/// <summary>Indicates whether a data field is editable.</summary>
public class EditableAttribute : Attribute {

  /// <summary>Gets a value that indicates whether a field is editable.</summary>
  /// <returns>`true` if the field is editable; otherwise, `false`.</returns>
  public bool AllowEdit { get; }

  /// <summary>Gets or sets a value that indicates whether an initial value is enabled.</summary>
  /// <returns>`true` if an initial value is enabled; otherwise, `false`.</returns>
  public bool AllowInitialValue { get; set; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.EditableAttribute` class.</summary>
  /// <param name="allowEdit">`true` to specify that field is editable; otherwise, `false`.</param>
  public EditableAttribute(bool allowEdit);
}
