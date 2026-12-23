using Microsoft.VisualBasic;

/// <summary>Indicates that an array in a structure or non-local variable should be treated as a fixed-length array.</summary>
public class VBFixedArrayAttribute : Attribute {

  /// <summary>Returns the bounds of the array.</summary>
  /// <returns>Contains an integer array that represents the bounds of the array.</returns>
  public int[] Bounds { get; }

  /// <summary>Returns the size of the array.</summary>
  /// <returns>Contains an integer that represents the number of elements in the array.</returns>
  public int Length { get; }

  /// <summary>Initializes the value of the `Bounds` property.</summary>
  /// <param name="UpperBound1">Initializes the value of upper field, which represents the size of the first dimension of the array.</param>
  public VBFixedArrayAttribute(int UpperBound1);

  /// <summary>Initializes the value of the `Bounds` property.</summary>
  /// <param name="UpperBound1">Initializes the value of upper field, which represents the size of the first dimension of the array.</param>
  /// <param name="UpperBound2">Initializes the value of upper field, which represents the size of the second dimension of the array.</param>
  public VBFixedArrayAttribute(int UpperBound1, int UpperBound2);
}
