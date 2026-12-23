using System.Collections.Generic;

/// <summary>Defines a method that a type implements to compare two objects.</summary>
public interface IComparer<T> {

  /// <summary>Compares two objects and returns a value indicating whether one is less than, equal to, or greater than the other.</summary>
  /// <param name="x">The first object to compare.</param>
  /// <param name="y">The second object to compare.</param>
  /// <returns>A signed integer that indicates the relative values of `x` and `y`, as shown in the following table. ``` Value`` Meaning```` Less than zero```x` is less than `y`.```` Zero```x` equals `y`.```` Greater than zero```x` is greater than `y`.```</returns>
  public int Compare(T x, T y);
}
