using System.Collections.Specialized;

/// <summary>Creates collections that ignore the case in strings.</summary>
public class CollectionsUtil {

  /// <summary>Initializes a new instance of the `System.Collections.Specialized.CollectionsUtil` class.</summary>
  public CollectionsUtil();

  /// <summary>Creates a new case-insensitive instance of the `System.Collections.Hashtable` class with the default initial capacity.</summary>
  /// <returns>A new case-insensitive instance of the `System.Collections.Hashtable` class with the default initial capacity.</returns>
  public static Hashtable CreateCaseInsensitiveHashtable();

  /// <summary>Copies the entries from the specified dictionary to a new case-insensitive instance of the `System.Collections.Hashtable` class with the same initial capacity as the number of entries copied.</summary>
  /// <param name="d">The `System.Collections.IDictionary` to copy to a new case-insensitive `System.Collections.Hashtable`.</param>
  /// <exception cref="T:System.ArgumentNullException">`d` is `null`.</exception>
  /// <returns>A new case-insensitive instance of the `System.Collections.Hashtable` class containing the entries from the specified `System.Collections.IDictionary`.</returns>
  public static Hashtable CreateCaseInsensitiveHashtable(IDictionary d);

  /// <summary>Creates a new case-insensitive instance of the `System.Collections.Hashtable` class with the specified initial capacity.</summary>
  /// <param name="capacity">The approximate number of entries that the `System.Collections.Hashtable` can initially contain.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than zero.</exception>
  /// <returns>A new case-insensitive instance of the `System.Collections.Hashtable` class with the specified initial capacity.</returns>
  public static Hashtable CreateCaseInsensitiveHashtable(int capacity);

  /// <summary>Creates a new instance of the `System.Collections.SortedList` class that ignores the case of strings.</summary>
  /// <returns>A new instance of the `System.Collections.SortedList` class that ignores the case of strings.</returns>
  public static SortedList CreateCaseInsensitiveSortedList();
}
