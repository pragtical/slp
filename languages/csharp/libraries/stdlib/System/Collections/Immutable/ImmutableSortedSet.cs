using System.Collections.Immutable;

/// <summary>Provides a set of initialization methods for instances of the `System.Collections.Immutable.ImmutableSortedSet` class. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
public class ImmutableSortedSet {

  /// <summary>Returns a collection that can be used to build an immutable sorted set.</summary>
  /// <returns>The immutable collection builder.</returns>
  public static Builder<T> CreateBuilder<T>();

  /// <summary>Returns a collection that can be used to build an immutable sorted set.</summary>
  /// <param name="comparer">The comparer used to compare items in the set for equality.</param>
  /// <returns>The immutable collection.</returns>
  public static Builder<T> CreateBuilder<T>(IComparer<T> comparer);

  /// <summary>Creates a new immutable collection that contains the specified items.</summary>
  /// <param name="comparer">The comparer to use to compare elements in this set.</param>
  /// <param name="items">The items to add to the set before it's immutable.</param>
  /// <returns>The new immutable set that contains the specified items.</returns>
  public static ImmutableSortedSet<T> CreateRange<T>(IComparer<T> comparer, IEnumerable<T> items);

  /// <summary>Creates a new immutable collection that contains the specified items.</summary>
  /// <param name="items">The items to add to the set with before it's immutable.</param>
  /// <returns>The new immutable set that contains the specified items.</returns>
  public static ImmutableSortedSet<T> CreateRange<T>(IEnumerable<T> items);

  /// <summary>Creates an empty immutable sorted set.</summary>
  /// <returns>An empty immutable sorted set.</returns>
  public static ImmutableSortedSet<T> Create<T>();

  /// <summary>Creates an empty immutable sorted set that uses the specified comparer.</summary>
  /// <param name="comparer">The implementation to use when comparing items in the set.</param>
  /// <returns>An empty immutable set.</returns>
  public static ImmutableSortedSet<T> Create<T>(IComparer<T> comparer);

  /// <summary>Creates a new immutable sorted set that contains the specified item and uses the specified comparer.</summary>
  /// <param name="comparer">The implementation to use when comparing items in the set.</param>
  /// <param name="item">The item to prepopulate the set with.</param>
  /// <returns>A new immutable set that contains the specified item.</returns>
  public static ImmutableSortedSet<T> Create<T>(IComparer<T> comparer, T item);

  /// <summary>Creates a new immutable sorted set that contains the specified array of items and uses the specified comparer.</summary>
  /// <param name="comparer">The implementation to use when comparing items in the set.</param>
  /// <param name="items">An array that contains the items to prepopulate the set with.</param>
  /// <returns>A new immutable set that contains the specified items.</returns>
  public static ImmutableSortedSet<T> Create<T>(IComparer<T> comparer, params T[] items);

  /// <summary>Creates a new immutable collection prefilled with the specified items.</summary>
  /// <param name="comparer">The comparer.</param>
  /// <param name="items">The items to prepopulate.</param>
  /// <returns>The new immutable collection.</returns>
  public static ImmutableSortedSet<T> Create<T>(IComparer<T> comparer, ReadOnlySpan<T> items);

  /// <summary>Creates a new immutable sorted set that contains the specified item.</summary>
  /// <param name="item">The item to prepopulate the set with.</param>
  /// <returns>A new immutable set that contains the specified item.</returns>
  public static ImmutableSortedSet<T> Create<T>(T item);

  /// <summary>Creates a new immutable sorted set that contains the specified array of items.</summary>
  /// <param name="items">An array that contains the items to prepopulate the set with.</param>
  /// <returns>A new immutable set that contains the specified items.</returns>
  public static ImmutableSortedSet<T> Create<T>(params T[] items);

  /// <summary>Creates a new immutable sorted set that contains the specified array of items.</summary>
  /// <param name="items">A span that contains the items to prepopulate the set with.</param>
  /// <returns>A new immutable set that contains the specified items.</returns>
  public static ImmutableSortedSet<T> Create<T>(ReadOnlySpan<T> items);

  /// <summary>Enumerates a sequence and produces an immutable sorted set of its contents.</summary>
  /// <param name="source">The sequence to enumerate.</param>
  /// <returns>An immutable sorted set that contains the items in the specified sequence.</returns>
  public static ImmutableSortedSet<TSource> ToImmutableSortedSet<TSource>(IEnumerable<TSource> source);

  /// <summary>Enumerates a sequence, produces an immutable sorted set of its contents, and uses the specified comparer.</summary>
  /// <param name="source">The sequence to enumerate.</param>
  /// <param name="comparer">The comparer to use for initializing and adding members to the sorted set.</param>
  /// <returns>An immutable sorted set that contains the items in the specified sequence.</returns>
  public static ImmutableSortedSet<TSource> ToImmutableSortedSet<TSource>(IEnumerable<TSource> source, IComparer<TSource> comparer);

  /// <summary>Call `ImmutableSortedSet.ToImmutableSortedSet(builder)` to obtain a `ImmutableSortedSet&lt;TSource&gt;` value.</summary>
  public static ImmutableSortedSet<TSource> ToImmutableSortedSet<TSource>(Builder<TSource> builder);
}
