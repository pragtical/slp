using System.Collections.Immutable;

/// <summary>Provides a set of initialization methods for instances of the `System.Collections.Immutable.ImmutableHashSet` class. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
public class ImmutableHashSet {

  /// <summary>Creates a new immutable hash set builder.</summary>
  /// <returns>The immutable hash set builder.</returns>
  public static Builder<T> CreateBuilder<T>();

  /// <summary>Creates a new immutable hash set builder.</summary>
  /// <param name="equalityComparer">The object to use for comparing objects in the set for equality.</param>
  /// <returns>The new immutable hash set builder.</returns>
  public static Builder<T> CreateBuilder<T>(IEqualityComparer<T> equalityComparer);

  /// <summary>Creates a new immutable hash set prefilled with the specified items.</summary>
  /// <param name="items">The items to add to the hash set.</param>
  /// <returns>The new immutable hash set that contains the specified items.</returns>
  public static ImmutableHashSet<T> CreateRange<T>(IEnumerable<T> items);

  /// <summary>Creates a new immutable hash set that contains the specified items and uses the specified equality comparer for the set type.</summary>
  /// <param name="equalityComparer">The object to use for comparing objects in the set for equality.</param>
  /// <param name="items">The items add to the collection before immutability is applied.</param>
  /// <returns>The new immutable hash set.</returns>
  public static ImmutableHashSet<T> CreateRange<T>(IEqualityComparer<T> equalityComparer, IEnumerable<T> items);

  /// <summary>Creates an empty immutable hash set.</summary>
  /// <returns>An empty immutable hash set.</returns>
  public static ImmutableHashSet<T> Create<T>();

  /// <summary>Creates an empty immutable hash set that uses the specified equality comparer.</summary>
  /// <param name="equalityComparer">The object to use for comparing objects in the set for equality.</param>
  /// <returns>An empty immutable hash set.</returns>
  public static ImmutableHashSet<T> Create<T>(IEqualityComparer<T> equalityComparer);

  /// <summary>Creates a new immutable hash set that contains the specified item and uses the specified equality comparer for the set type.</summary>
  /// <param name="equalityComparer">The object to use for comparing objects in the set for equality.</param>
  /// <param name="item">The item to prepopulate the hash set with.</param>
  /// <returns>A new immutable hash set that contains the specified item.</returns>
  public static ImmutableHashSet<T> Create<T>(IEqualityComparer<T> equalityComparer, T item);

  /// <summary>Creates a new immutable hash set that contains the items in the specified collection and uses the specified equality comparer for the set type.</summary>
  /// <param name="equalityComparer">The object to use for comparing objects in the set for equality.</param>
  /// <param name="items">An array that contains the items to prepopulate the hash set with.</param>
  /// <returns>A new immutable hash set that contains the specified items.</returns>
  public static ImmutableHashSet<T> Create<T>(IEqualityComparer<T> equalityComparer, params T[] items);

  /// <summary>Creates a new immutable collection prefilled with the specified items.</summary>
  /// <param name="equalityComparer">The equality comparer.</param>
  /// <param name="items">The items to prepopulate.</param>
  /// <returns>The new immutable collection.</returns>
  public static ImmutableHashSet<T> Create<T>(IEqualityComparer<T> equalityComparer, ReadOnlySpan<T> items);

  /// <summary>Creates a new immutable hash set that contains the specified item.</summary>
  /// <param name="item">The item to prepopulate the hash set with.</param>
  /// <returns>A new immutable hash set that contains the specified item.</returns>
  public static ImmutableHashSet<T> Create<T>(T item);

  /// <summary>Creates a new immutable hash set that contains the specified array of items.</summary>
  /// <param name="items">An array that contains the items to prepopulate the hash set with.</param>
  /// <returns>A new immutable hash set that contains the specified items.</returns>
  public static ImmutableHashSet<T> Create<T>(params T[] items);

  /// <summary>Creates a new immutable collection prefilled with the specified items.</summary>
  /// <param name="items">The items to prepopulate.</param>
  /// <returns>The new immutable collection.</returns>
  public static ImmutableHashSet<T> Create<T>(ReadOnlySpan<T> items);

  /// <summary>Enumerates a sequence and produces an immutable hash set of its contents.</summary>
  /// <param name="source">The sequence to enumerate.</param>
  /// <returns>An immutable hash set that contains the items in the specified sequence.</returns>
  public static ImmutableHashSet<TSource> ToImmutableHashSet<TSource>(IEnumerable<TSource> source);

  /// <summary>Enumerates a sequence, produces an immutable hash set of its contents, and uses the specified equality comparer for the set type.</summary>
  /// <param name="source">The sequence to enumerate.</param>
  /// <param name="equalityComparer">The object to use for comparing objects in the set for equality.</param>
  /// <returns>An immutable hash set that contains the items in the specified sequence and uses the specified equality comparer.</returns>
  public static ImmutableHashSet<TSource> ToImmutableHashSet<TSource>(IEnumerable<TSource> source, IEqualityComparer<TSource> equalityComparer);

  /// <summary>Call `ImmutableHashSet.ToImmutableHashSet(builder)` to obtain a `ImmutableHashSet&lt;TSource&gt;` value.</summary>
  public static ImmutableHashSet<TSource> ToImmutableHashSet<TSource>(Builder<TSource> builder);
}
