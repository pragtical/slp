using System.Collections.Generic;

/// <summary>Provides a base class for implementations of the `System.Collections.Generic.IEqualityComparer` generic interface.</summary>
public class EqualityComparer<T> {

  /// <summary>Returns a default equality comparer for the type specified by the generic argument.</summary>
  /// <returns>The default instance of the `System.Collections.Generic.EqualityComparer` class for type `T`.</returns>
  public static EqualityComparer<T> Default { get; }

  /// <summary>Creates an `System.Collections.Generic.EqualityComparer` by using the specified delegates as the implementation of the comparer's `System.Collections.Generic.EqualityComparer.Equals(,)` and `System.Collections.Generic.EqualityComparer.GetHashCode()` methods.</summary>
  /// <param name="equals">The delegate to use to implement the `System.Collections.Generic.EqualityComparer.Equals(,)` method.</param>
  /// <param name="getHashCode">The delegate to use to implement the `System.Collections.Generic.EqualityComparer.GetHashCode()` method. If no delegate is supplied, calls to the resulting comparer's `System.Collections.Generic.EqualityComparer.GetHashCode()` will throw `System.NotSupportedException`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `equals` delegate was `null`.</exception>
  /// <returns>The new comparer.</returns>
  public static EqualityComparer<T> Create(Func<T,T,bool> equals, Func<T,int> getHashCode = default);

  /// <summary>Call `EqualityComparer.Create(keySelector, keyComparer)` to obtain a `EqualityComparer&lt;T&gt;` value.</summary>
  public static EqualityComparer<T> Create<TKey>(Func<T,TKey> keySelector, IEqualityComparer<TKey> keyComparer = default);

  /// <summary>When overridden in a derived class, determines whether two objects of type `T` are equal.</summary>
  /// <param name="x">The first object to compare.</param>
  /// <param name="y">The second object to compare.</param>
  /// <returns>`true` if the specified objects are equal; otherwise, `false`.</returns>
  public bool Equals(T x, T y);

  /// <summary>When overridden in a derived class, serves as a hash function for the specified object for hashing algorithms and data structures, such as a hash table.</summary>
  /// <param name="obj">The object for which to get a hash code.</param>
  /// <exception cref="T:System.ArgumentNullException">The type of `obj` is a reference type and `obj` is `null`.</exception>
  /// <returns>A hash code for the specified object.</returns>
  public int GetHashCode(T obj);
}
