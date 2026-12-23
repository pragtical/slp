using System.Collections.Immutable;

/// <summary>Provides a set of initialization methods for instances of the `System.Collections.Immutable.ImmutableList` class. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
public class ImmutableList {

  /// <summary>Creates a new immutable list builder.</summary>
  /// <returns>The immutable collection builder.</returns>
  public static Builder<T> CreateBuilder<T>();

  /// <summary>Creates a new immutable list that contains the specified items.</summary>
  /// <param name="items">The items to add to the list.</param>
  /// <returns>An immutable list that contains the specified items.</returns>
  public static ImmutableList<T> CreateRange<T>(IEnumerable<T> items);

  /// <summary>Creates an empty immutable list.</summary>
  /// <returns>An empty immutable list.</returns>
  public static ImmutableList<T> Create<T>();

  /// <summary>Creates a new immutable list that contains the specified item.</summary>
  /// <param name="item">The item to prepopulate the list with.</param>
  /// <returns>A new that contains the specified item.</returns>
  public static ImmutableList<T> Create<T>(T item);

  /// <summary>Creates a new immutable list that contains the specified array of items.</summary>
  /// <param name="items">An array that contains the items to prepopulate the list with.</param>
  /// <returns>A new immutable list that contains the specified items.</returns>
  public static ImmutableList<T> Create<T>(params T[] items);

  /// <summary>Creates a new immutable list that contains the items from the specified span of items.</summary>
  /// <param name="items">A span that contains the items to prepopulate the list with.</param>
  /// <returns>A new immutable list that contains the specified items.</returns>
  public static ImmutableList<T> Create<T>(ReadOnlySpan<T> items);

  /// <summary>Searches for the specified object and returns the zero-based index of the first occurrence within the list.</summary>
  /// <param name="list">The list to search.</param>
  /// <param name="item">The object to locate in the list. The value can be null for reference types.</param>
  /// <returns>The zero-based index of the first occurrence of item within the range of elements in the list that extends from index to the last element, if found; otherwise, -1.</returns>
  public static int IndexOf<T>(IImmutableList<T> list, T item);

  /// <summary>Searches for the specified object and returns the zero-based index of the first occurrence within the list.</summary>
  /// <param name="list">The list to search.</param>
  /// <param name="item">The object to locate in the Immutable list. The value can be null for reference types.</param>
  /// <param name="equalityComparer">The equality comparer to use in the search.</param>
  /// <returns>The zero-based index of the first occurrence of item within the range of elements in the immutable list that extends from index to the last element, if found; otherwise, -1.</returns>
  public static int IndexOf<T>(IImmutableList<T> list, T item, IEqualityComparer<T> equalityComparer);

  /// <summary>Searches for the specified object and returns the zero-based index of the first occurrence within the range of elements in the immutable list that extends from the specified index to the last element.</summary>
  /// <param name="list">The list to search.</param>
  /// <param name="item">The object to locate in the Immutable list. The value can be null for reference types.</param>
  /// <param name="startIndex">The zero-based starting index of the search. 0 (zero) is valid in an empty list.</param>
  /// <returns>The zero-based index of the first occurrence of item within the range of elements in the Immutable list that extends from index to the last element, if found; otherwise, -1.</returns>
  public static int IndexOf<T>(IImmutableList<T> list, T item, int startIndex);

  /// <summary>Searches for the specified object and returns the zero-based index of the first occurrence within the range of elements in the immutable list that extends from the specified index to the last element.</summary>
  /// <param name="list">The list to search.</param>
  /// <param name="item">The object to locate in the Immutable list. The value can be null for reference types.</param>
  /// <param name="startIndex">The zero-based starting index of the search. 0 (zero) is valid in an empty list.</param>
  /// <param name="count">The number of elements in the section to search.</param>
  /// <returns>The zero-based index of the first occurrence of item within the range of elements in the Immutable list that extends from index to the last element, if found; otherwise, -1.</returns>
  public static int IndexOf<T>(IImmutableList<T> list, T item, int startIndex, int count);

  /// <summary>Searches for the specified object and returns the zero-based index of the last occurrence within the entire immutable list.</summary>
  /// <param name="list">The list to search.</param>
  /// <param name="item">The object to locate in the Immutable list. The value can be null for reference types.</param>
  /// <returns>The zero-based index of the last occurrence of item within the entire the Immutable list, if found; otherwise, -1.</returns>
  public static int LastIndexOf<T>(IImmutableList<T> list, T item);

  /// <summary>Searches for the specified object and returns the zero-based index of the last occurrence within the entire immutable list.</summary>
  /// <param name="list">The list to search.</param>
  /// <param name="item">The object to locate in the Immutable list. The value can be null for reference types.</param>
  /// <param name="equalityComparer">The equality comparer to use in the search.</param>
  /// <returns>The zero-based index of the last occurrence of item within the entire the Immutable list, if found; otherwise, -1.</returns>
  public static int LastIndexOf<T>(IImmutableList<T> list, T item, IEqualityComparer<T> equalityComparer);

  /// <summary>Searches for the specified object and returns the zero-based index of the last occurrence within the range of elements in the immutable list that extends from the first element to the specified index.</summary>
  /// <param name="list">The list to search.</param>
  /// <param name="item">The object to locate in the Immutable list. The value can be null for reference types.</param>
  /// <param name="startIndex">The zero-based starting index of the backward search.</param>
  /// <returns>The zero-based index of the last occurrence of item within the range of elements in the Immutable list that extends from the first element to index, if found; otherwise, -1.</returns>
  public static int LastIndexOf<T>(IImmutableList<T> list, T item, int startIndex);

  /// <summary>Searches for the specified object and returns the zero-based index of the last occurrence within the range of elements in the immutable list that extends from the first element to the specified index.</summary>
  /// <param name="list">The list to search.</param>
  /// <param name="item">The object to locate in the Immutable list. The value can be null for reference types.</param>
  /// <param name="startIndex">The zero-based starting index of the backward search.</param>
  /// <param name="count">The number of elements in the section to search.</param>
  /// <returns>The zero-based index of the last occurrence of item within the range of elements in the Immutable list that extends from the first element to index, if found; otherwise, -1.</returns>
  public static int LastIndexOf<T>(IImmutableList<T> list, T item, int startIndex, int count);

  /// <summary>Removes the specified values from this list.</summary>
  /// <param name="list">The list to search.</param>
  /// <param name="items">The items to remove if matches are found in this list.</param>
  /// <returns>A new immutable list with the elements removed.</returns>
  public static IImmutableList<T> RemoveRange<T>(IImmutableList<T> list, IEnumerable<T> items);

  /// <summary>Removes the specified value from this list.</summary>
  /// <param name="list">The list to search.</param>
  /// <param name="value">The value to remove.</param>
  /// <returns>A new immutable list with the element removed, or this list if the element is not in this list.</returns>
  public static IImmutableList<T> Remove<T>(IImmutableList<T> list, T value);

  /// <summary>Replaces the first equal element in the list with the specified element.</summary>
  /// <param name="list">The list to search.</param>
  /// <param name="oldValue">The element to replace.</param>
  /// <param name="newValue">The element to replace the old element with.</param>
  /// <exception cref="T:System.ArgumentException">`oldValue` does not exist in the list.</exception>
  /// <returns>The new list -- even if the value being replaced is equal to the new value for that position.</returns>
  public static IImmutableList<T> Replace<T>(IImmutableList<T> list, T oldValue, T newValue);

  /// <summary>Enumerates a sequence and produces an immutable list of its contents.</summary>
  /// <param name="source">The sequence to enumerate.</param>
  /// <returns>An immutable list that contains the items in the specified sequence.</returns>
  public static ImmutableList<TSource> ToImmutableList<TSource>(IEnumerable<TSource> source);

  /// <summary>Call `ImmutableList.ToImmutableList(builder)` to obtain a `ImmutableList&lt;TSource&gt;` value.</summary>
  public static ImmutableList<TSource> ToImmutableList<TSource>(Builder<TSource> builder);
}
