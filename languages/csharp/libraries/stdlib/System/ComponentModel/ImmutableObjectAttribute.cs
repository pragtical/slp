using System.ComponentModel;

/// <summary>Specifies that an object has no subproperties capable of being edited. This class cannot be inherited.</summary>
public class ImmutableObjectAttribute : Attribute {

  /// <summary>Represents the default value for `System.ComponentModel.ImmutableObjectAttribute`.</summary>
  public static ImmutableObjectAttribute Default;

  /// <summary>Specifies that an object has at least one editable subproperty. This `static` field is read-only.</summary>
  public static ImmutableObjectAttribute No;

  /// <summary>Specifies that an object has no subproperties that can be edited. This `static` field is read-only.</summary>
  public static ImmutableObjectAttribute Yes;

  /// <summary>Gets whether the object is immutable.</summary>
  /// <returns>`true` if the object is immutable; otherwise, `false`.</returns>
  public bool Immutable { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.ImmutableObjectAttribute` class.</summary>
  /// <param name="immutable">`true` if the object is immutable; otherwise, `false`.</param>
  public ImmutableObjectAttribute(bool immutable);

  /// <summary>Returns a value that indicates whether this instance is equal to a specified object.</summary>
  /// <param name="obj">An `System.Object` to compare with this instance or a null reference (`Nothing` in Visual Basic).</param>
  /// <returns>`true` if `obj` equals the type and value of this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A hash code for the current `System.ComponentModel.ImmutableObjectAttribute`.</returns>
  public int GetHashCode();

  /// <summary>Indicates whether the value of this instance is the default value.</summary>
  /// <returns>`true` if this instance is the default attribute for the class; otherwise, `false`.</returns>
  public bool IsDefaultAttribute();
}
