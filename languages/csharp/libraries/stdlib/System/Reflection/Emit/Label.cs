using System.Reflection.Emit;

/// <summary>Represents a label in the instruction stream. `Label` is used in conjunction with the `System.Reflection.Emit.ILGenerator` class.</summary>
public struct Label {

  /// <summary>Gets the label unique id assigned by the ILGenerator.</summary>
  public int Id { get; }

  /// <summary>Checks if the given object is an instance of `Label` and is equal to this instance.</summary>
  /// <param name="obj">The object to compare with this `Label` instance.</param>
  /// <returns>`true` if `obj` is an instance of `Label` and is equal to this object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Indicates whether the current instance is equal to the specified `System.Reflection.Emit.Label`.</summary>
  /// <param name="obj">The `System.Reflection.Emit.Label` to compare to the current instance.</param>
  /// <returns>`true` if the value of `obj` is equal to the value of the current instance; otherwise, `false`.</returns>
  public bool Equals(Label obj);

  /// <summary>Generates a hash code for this instance.</summary>
  /// <returns>A hash code for this instance.</returns>
  public int GetHashCode();
}
