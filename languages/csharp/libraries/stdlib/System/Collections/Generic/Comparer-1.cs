using System.Collections.Generic;

/// <summary>Provides a base class for implementations of the `System.Collections.Generic.IComparer` generic interface.</summary>
public class Comparer<T> {

  /// <summary>Returns a default sort-order comparer for the type specified by the generic argument.</summary>
  /// <returns>An object that inherits `System.Collections.Generic.Comparer` and serves as a sort-order comparer for type `T`.</returns>
  public static Comparer<T> Default { get; }

  /// <summary>When overridden in a derived class, performs a comparison of two objects of the same type and returns a value indicating whether one object is less than, equal to, or greater than the other.</summary>
  /// <param name="x">The first object to compare.</param>
  /// <param name="y">The second object to compare.</param>
  /// <exception cref="T:System.ArgumentException">Type `T` does not implement either the `System.IComparable` generic interface or the `System.IComparable` interface.</exception>
  /// <returns>A signed integer that indicates the relative values of `x` and `y`, as shown in the following table. ``` Value`` Meaning```` Less than zero```x` is less than `y`.```` Zero```x` equals `y`.```` Greater than zero```x` is greater than `y`.```</returns>
  public int Compare(T x, T y);

  /// <summary>Creates a comparer by using the specified comparison.</summary>
  /// <param name="comparison">The comparison to use.</param>
  /// <returns>The new comparer.</returns>
  public static Comparer<T> Create(Comparison<T> comparison);
}
