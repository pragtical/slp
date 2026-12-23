using System.Collections;

/// <summary>Compares two objects for equivalence, where string comparisons are case-sensitive.</summary>
public class Comparer {

  /// <summary>Represents an instance of `System.Collections.Comparer` that is associated with the `System.Threading.Thread.CurrentCulture` of the current thread. This field is read-only.</summary>
  public static Comparer Default;

  /// <summary>Represents an instance of `System.Collections.Comparer` that is associated with `System.Globalization.CultureInfo.InvariantCulture`. This field is read-only.</summary>
  public static Comparer DefaultInvariant;

  /// <summary>Initializes a new instance of the `System.Collections.Comparer` class using the specified `System.Globalization.CultureInfo`.</summary>
  /// <param name="culture">The `System.Globalization.CultureInfo` to use for the new `System.Collections.Comparer`.</param>
  /// <exception cref="T:System.ArgumentNullException">`culture` is `null`.</exception>
  public Comparer(CultureInfo culture);

  /// <summary>Performs a case-sensitive comparison of two objects of the same type and returns a value indicating whether one is less than, equal to, or greater than the other.</summary>
  /// <param name="a">The first object to compare.</param>
  /// <param name="b">The second object to compare.</param>
  /// <exception cref="T:System.ArgumentException">Neither `a` nor `b` implements the `System.IComparable` interface. -or- `a` and `b` are of different types and neither one can handle comparisons with the other.</exception>
  /// <returns>A signed integer that indicates the relative values of `a` and `b`, as shown in the following table. ``` Value`` Meaning```` Less than zero```a` is less than `b`.```` Zero```a` equals `b`.```` Greater than zero```a` is greater than `b`.```</returns>
  public int Compare(object a, object b);

  /// <summary>Populates a `System.Runtime.Serialization.SerializationInfo` object with the data required for serialization.</summary>
  /// <param name="info">The object to populate with data.</param>
  /// <param name="context">The context information about the source or destination of the serialization.</param>
  /// <exception cref="T:System.ArgumentNullException">`info` is `null`.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);
}
