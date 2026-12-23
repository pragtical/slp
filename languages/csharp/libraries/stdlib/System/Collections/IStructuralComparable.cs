using System.Collections;

/// <summary>Supports the structural comparison of collection objects.</summary>
public interface IStructuralComparable {

  /// <summary>Determines whether the current collection object precedes, occurs in the same position as, or follows another object in the sort order.</summary>
  /// <param name="other">The object to compare with the current instance.</param>
  /// <param name="comparer">An object that compares members of the current collection object with the corresponding members of `other`.</param>
  /// <exception cref="T:System.ArgumentException">This instance and `other` are not the same type.</exception>
  /// <returns>A signed integer that indicates the relationship of the current collection object to `other` in the sort order:`` - If less than 0, the current instance precedes `other`.`` - If 0, the current instance and `other` are equal.`` - If greater than 0, the current instance follows `other`. ``` Return value`` Description```` -1`` The current instance precedes `other`.```` 0`` The current instance and `other` are equal.```` 1`` The current instance follows `other`.```</returns>
  public int CompareTo(object other, IComparer comparer);
}
