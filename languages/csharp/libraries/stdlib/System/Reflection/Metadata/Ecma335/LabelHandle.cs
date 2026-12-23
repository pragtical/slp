using System.Reflection.Metadata.Ecma335;

/// <summary>Use `LabelHandle` from `System.Reflection.Metadata.Ecma335.LabelHandle`.</summary>
public struct LabelHandle {

  /// <summary>1-based id identifying the label within the context of a `System.Reflection.Metadata.Ecma335.ControlFlowBuilder`.</summary>
  public int Id { get; }

  /// <summary>Access the `bool` property `LabelHandle.IsNil`.</summary>
  public bool IsNil { get; }

  /// <summary>Call `Equals(obj)` to obtain a `bool` value.</summary>
  public bool Equals(object obj);

  /// <summary>Indicates whether the current object is equal to another object of the same type.</summary>
  /// <param name="other">An object to compare with this object.</param>
  /// <returns>`true` if the current object is equal to the `other` parameter; otherwise, `false`.</returns>
  public bool Equals(LabelHandle other);

  /// <summary>Call `GetHashCode()` to obtain a `int` value.</summary>
  public int GetHashCode();
}
