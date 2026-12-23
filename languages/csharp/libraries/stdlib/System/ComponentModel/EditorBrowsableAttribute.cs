using System.ComponentModel;

/// <summary>Specifies that a class or member is viewable in an editor. This class cannot be inherited.</summary>
public class EditorBrowsableAttribute : Attribute {

  /// <summary>Gets the browsable state of the property or method.</summary>
  /// <returns>An `System.ComponentModel.EditorBrowsableState` that is the browsable state of the property or method.</returns>
  public EditorBrowsableState State { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.EditorBrowsableAttribute` class with `System.ComponentModel.EditorBrowsableAttribute.State` set to the default state.</summary>
  public EditorBrowsableAttribute();

  /// <summary>Initializes a new instance of the `System.ComponentModel.EditorBrowsableAttribute` class with an `System.ComponentModel.EditorBrowsableState`.</summary>
  /// <param name="state">The `System.ComponentModel.EditorBrowsableState` to set `System.ComponentModel.EditorBrowsableAttribute.State` to.</param>
  public EditorBrowsableAttribute(EditorBrowsableState state);

  /// <summary>Returns whether the value of the given object is equal to the current `System.ComponentModel.EditorBrowsableAttribute`.</summary>
  /// <param name="obj">The object to test the value equality of.</param>
  /// <returns>`true` if the value of the given object is equal to that of the current; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();
}
