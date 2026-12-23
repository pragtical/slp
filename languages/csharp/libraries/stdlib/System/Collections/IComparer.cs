using System.Collections;

/// <summary>Exposes a method that compares two objects.</summary>
public interface IComparer {

  /// <summary>Compares two objects and returns a value indicating whether one is less than, equal to, or greater than the other.</summary>
  /// <param name="x">The first object to compare.</param>
  /// <param name="y">The second object to compare.</param>
  /// <exception cref="T:System.ArgumentException">Neither `x` nor `y` implements the `System.IComparable` interface. -or- `x` and `y` are of different types and neither one can handle comparisons with the other.</exception>
  /// <returns>A signed integer that indicates the relative values of `x` and `y`:`` - If less than 0, `x` is less than `y`.`` - If 0, `x` equals `y`.`` - If greater than 0, `x` is greater than `y`.</returns>
  public int Compare(object x, object y);
}
