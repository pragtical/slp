using System.Globalization;

/// <summary>Represents the result of mapping a string to its sort key.</summary>
public class SortKey {

  /// <summary>Gets the byte array representing the current `System.Globalization.SortKey` object.</summary>
  /// <returns>A byte array representing the current `System.Globalization.SortKey` object.</returns>
  public byte[] KeyData { get; }

  /// <summary>Gets the original string used to create the current `System.Globalization.SortKey` object.</summary>
  /// <returns>The original string used to create the current `System.Globalization.SortKey` object.</returns>
  public string OriginalString { get; }

  /// <summary>Compares two sort keys.</summary>
  /// <param name="sortkey1">The first sort key to compare.</param>
  /// <param name="sortkey2">The second sort key to compare.</param>
  /// <exception cref="T:System.ArgumentNullException">`sortkey1` or `sortkey2` is `null`.</exception>
  /// <returns>A signed integer that indicates the relationship between `sortkey1` and `sortkey2`. ``` Value`` Condition```` Less than zero```sortkey1` is less than `sortkey2`.```` Zero```sortkey1` is equal to `sortkey2`.```` Greater than zero```sortkey1` is greater than `sortkey2`.```</returns>
  public static int Compare(SortKey sortkey1, SortKey sortkey2);

  /// <summary>Determines whether the specified object is equal to the current `System.Globalization.SortKey` object.</summary>
  /// <param name="value">The object to compare with the current `System.Globalization.SortKey` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <returns>`true` if the `value` parameter is equal to the current `System.Globalization.SortKey` object; otherwise, `false`.</returns>
  public bool Equals(object value);

  /// <summary>Serves as a hash function for the current `System.Globalization.SortKey` object that is suitable for hashing algorithms and data structures such as a hash table.</summary>
  /// <returns>A hash code for the current `System.Globalization.SortKey` object.</returns>
  public int GetHashCode();

  /// <summary>Returns a string that represents the current `System.Globalization.SortKey` object.</summary>
  /// <returns>A string that represents the current `System.Globalization.SortKey` object.</returns>
  public string ToString();
}
