using System.Reflection.Metadata;

/// <summary>Represents a Portable PDB sequence point.</summary>
public struct SequencePoint {

  /// <summary>Specifies a line number value for a hidden sequence point.</summary>
  public const int HiddenLine;

  /// <summary>Gets the source document that contains this sequence point.</summary>
  /// <returns>The source document that contains this sequence point.</returns>
  public DocumentHandle Document { get; }

  /// <summary>Gets the column number of the last character in this sequence point.</summary>
  /// <returns>The column number of the last character in this sequence point.</returns>
  public int EndColumn { get; }

  /// <summary>Gets the line number of the last character in this sequence point.</summary>
  /// <returns>The line number of the last character in this sequence point.</returns>
  public int EndLine { get; }

  /// <summary>Gets a value that indicates whether this sequence point is hidden.</summary>
  /// <returns>`true` if this sequence point is hidden; otherwise, `false`.</returns>
  public bool IsHidden { get; }

  /// <summary>Gets the IL offset of this sequence point from the start of the method body, in bytes.</summary>
  /// <returns>The IL offset of this sequence point from the start of the method body, in bytes.</returns>
  public int Offset { get; }

  /// <summary>Gets the column number of the first character in this sequence point.</summary>
  /// <returns>The column number of the first character in this sequence point.</returns>
  public int StartColumn { get; }

  /// <summary>Gets the line number of the first character in this sequence point.</summary>
  /// <returns>The line number of the first character in this sequence point.</returns>
  public int StartLine { get; }

  /// <summary>Indicates whether the current sequence point is equal to the specified object.</summary>
  /// <param name="obj">The object to compare with the current object.</param>
  /// <returns>`true` if the current sequence point is equal to the `obj` parameter; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Indicates whether the current object is equal to another object of the same type.</summary>
  /// <param name="other">An object to compare with this object.</param>
  /// <returns>`true` if the current object is equal to the `other` parameter; otherwise, `false`.</returns>
  public bool Equals(SequencePoint other);

  /// <summary>Gets the hash code of this sequence point.</summary>
  /// <returns>The hash code of this sequence point.</returns>
  public int GetHashCode();
}
