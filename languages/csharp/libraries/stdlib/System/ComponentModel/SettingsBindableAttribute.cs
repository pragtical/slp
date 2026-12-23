using System.ComponentModel;

/// <summary>Specifies when a component property can be bound to an application setting.</summary>
public class SettingsBindableAttribute : Attribute {

  /// <summary>Specifies that a property is not appropriate to bind settings to.</summary>
  public static SettingsBindableAttribute No;

  /// <summary>Specifies that a property is appropriate to bind settings to.</summary>
  public static SettingsBindableAttribute Yes;

  /// <summary>Gets a value indicating whether a property is appropriate to bind settings to.</summary>
  /// <returns>`true` if the property is appropriate to bind settings to; otherwise, `false`.</returns>
  public bool Bindable { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.SettingsBindableAttribute` class.</summary>
  /// <param name="bindable">`true` to specify that a property is appropriate to bind settings to; otherwise, `false`.</param>
  public SettingsBindableAttribute(bool bindable);

  /// <summary>Returns a value that indicates whether this instance is equal to a specified object.</summary>
  /// <param name="obj">An `System.Object` to compare with this instance or a null reference (`Nothing` in Visual Basic).</param>
  /// <returns>`true` if `obj` equals the type and value of this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();
}
