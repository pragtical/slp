using System;

/// <summary>Provides extension methods for the memory-related and span-related types, such as `System.Memory`, `System.ReadOnlyMemory`, `System.Span`, and `System.ReadOnlySpan`.</summary>
public class MemoryExtensions {

  /// <summary>Creates a new `ReadOnlyMemory&lt;Char&gt;` over the portion of the target string.</summary>
  /// <param name="text">The target string.</param>
  /// <returns>The read-only character memory representation of the string, or `default` if `text` is `null`.</returns>
  public static ReadOnlyMemory<char> AsMemory(string text);

  /// <summary>Creates a new `ReadOnlyMemory&lt;Char&gt;` over a portion of the target string starting at a specified index.</summary>
  /// <param name="text">The target string.</param>
  /// <param name="startIndex">The index at which to begin this slice.</param>
  /// <returns>The read-only character memory representation of the string.</returns>
  public static ReadOnlyMemory<char> AsMemory(string text, Index startIndex);

  /// <summary>Creates a new `ReadOnlyMemory&lt;Char&gt;` over a portion of the target string starting at a specified character position.</summary>
  /// <param name="text">The target string.</param>
  /// <param name="start">The index at which to begin this slice.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`start` is not in the range of `text` (`start` is &lt; 0 or &gt; `text.Length`).</exception>
  /// <returns>The read-only character memory representation of the string, or `default` if `text` is `null`.</returns>
  public static ReadOnlyMemory<char> AsMemory(string text, int start);

  /// <summary>Creates a new `ReadOnlyMemory&lt;Char&gt;` over a portion of the target string beginning at a specified position with a length.</summary>
  /// <param name="text">The target string.</param>
  /// <param name="start">The index at which to begin this slice.</param>
  /// <param name="length">The desired length for the slice.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`start`, `length`, or `start` + `length` is not in the range of `text`.</exception>
  /// <returns>The read-only character memory representation of the string, or `default` if `text` is `null`.</returns>
  public static ReadOnlyMemory<char> AsMemory(string text, int start, int length);

  /// <summary>Creates a new `ReadOnlyMemory&lt;Char&gt;` over a specified range of the target string.</summary>
  /// <param name="text">The target string.</param>
  /// <param name="range">The range that indicates the start and length of the sliced string.</param>
  /// <returns>The read-only character memory representation of the string.</returns>
  public static ReadOnlyMemory<char> AsMemory(string text, Range range);

  /// <summary>Creates a new memory region over the portion of the target array segment.</summary>
  /// <param name="segment">The segment to convert.</param>
  /// <returns>The memory representation of the segment.</returns>
  public static Memory<T> AsMemory<T>(ArraySegment<T> segment);

  /// <summary>Creates a new memory region over the portion of the target array segment starting at a specified position to the end of the segment.</summary>
  /// <param name="segment">The target array segment.</param>
  /// <param name="start">The index at which to begin the memory.</param>
  /// <exception cref="T:System.ArrayTypeMismatchException">`segment` is covariant, and the type of `segment` is not exactly `T[]`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`start` is less than 0 or greater than `segment.Count`.</exception>
  /// <returns>The memory representation of the whole or part of the array.</returns>
  public static Memory<T> AsMemory<T>(ArraySegment<T> segment, int start);

  /// <summary>Creates a new memory region over the portion of the target array segment beginning at a specified position with a specified length.</summary>
  /// <param name="segment">The target array segment.</param>
  /// <param name="start">The index at which to begin the memory.</param>
  /// <param name="length">The number of items in the memory.</param>
  /// <exception cref="T:System.ArrayTypeMismatchException">`segment` is covariant, and the array's type is not exactly `T[]`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`start`, `length`, or `start` + `length` is not in the range of `segment`.</exception>
  /// <returns>The memory representation of the whole or part of the array.</returns>
  public static Memory<T> AsMemory<T>(ArraySegment<T> segment, int start, int length);

  /// <summary>Creates a new memory region over the target array.</summary>
  /// <param name="array">The array to convert.</param>
  /// <returns>The memory representation of the whole or part of the array.</returns>
  public static Memory<T> AsMemory<T>(T[] array);

  /// <summary>Creates a new memory region over the portion of the target array starting at a specified index to the end of the array.</summary>
  /// <param name="array">The array to convert.</param>
  /// <param name="startIndex">The first position of the array.</param>
  /// <returns>The memory representation of the whole or part of the array.</returns>
  public static Memory<T> AsMemory<T>(T[] array, Index startIndex);

  /// <summary>Creates a new memory region over the portion of the target array starting at a specified position to the end of the array.</summary>
  /// <param name="array">The target array.</param>
  /// <param name="start">The index at which to begin the memory.</param>
  /// <exception cref="T:System.ArrayTypeMismatchException">`array` is covariant, and the array's type is not exactly `T[]`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`start` index less than 0 or greater than `array.Length`.</exception>
  /// <returns>The memory representation of the whole or part of the array.</returns>
  public static Memory<T> AsMemory<T>(T[] array, int start);

  /// <summary>Creates a new memory region over the portion of the target array beginning at a specified position with a specified length.</summary>
  /// <param name="array">The target array.</param>
  /// <param name="start">The index at which to begin the memory region.</param>
  /// <param name="length">The number of items in the memory region.</param>
  /// <exception cref="T:System.ArrayTypeMismatchException">`array` is covariant, and the array's type is not exactly `T[]`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`start`, `length`, or `start` + `length` is not in the range of `array`.</exception>
  /// <returns>The memory representation of the whole or part of the array.</returns>
  public static Memory<T> AsMemory<T>(T[] array, int start, int length);

  /// <summary>Creates a new memory region over the portion of the target array beginning at inclusive start index of the range and ending at the exclusive end index of the range.</summary>
  /// <param name="array">The array to convert.</param>
  /// <param name="range">The range to convert from the array.</param>
  /// <returns>The memory representation of the whole or part of the array.</returns>
  public static Memory<T> AsMemory<T>(T[] array, Range range);

  /// <summary>Creates a new read-only span over a string.</summary>
  /// <param name="text">The target string.</param>
  /// <returns>The read-only span representation of the string.</returns>
  public static ReadOnlySpan<char> AsSpan(string text);

  /// <summary>Creates a new read-only span over a portion of the target string from a specified position to the end of the string.</summary>
  /// <param name="text">The target string.</param>
  /// <param name="start">The index at which to begin this slice.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`start` is less than 0 or greater than `text.Length`.</exception>
  /// <exception cref="T:System.ArgumentNullException">Thrown when `text` is `null`.</exception>
  /// <returns>The read-only span representation of the string.</returns>
  public static ReadOnlySpan<char> AsSpan(string text, int start);

  /// <summary>Creates a new read-only span over a portion of the target string from a specified position for a specified number of characters.</summary>
  /// <param name="text">The target string.</param>
  /// <param name="start">The index at which to begin this slice.</param>
  /// <param name="length">The desired length for the slice.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`start`, `length`, or `start` + `length` is not in the range of `text`.</exception>
  /// <returns>The read-only span representation of the string.</returns>
  public static ReadOnlySpan<char> AsSpan(string text, int start, int length);

  /// <summary>Creates a new `System.ReadOnlySpan` over a portion of the target string from a specified position to the end of the string.</summary>
  /// <param name="text">The target string.</param>
  /// <param name="startIndex">The index at which to begin this slice.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is less than 0 or greater than `text`.Length.</exception>
  public static ReadOnlySpan<char> AsSpan(string text, Index startIndex);

  /// <summary>Creates a new `System.ReadOnlySpan` over a portion of a target string using the range start and end indexes.</summary>
  /// <param name="text">The target string.</param>
  /// <param name="range">The range that has start and end indexes to use for slicing the string.</param>
  /// <exception cref="T:System.ArgumentNullException">`text` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`range`'s start or end index is not within the bounds of the string.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`range`'s start index is greater than its end index.</exception>
  public static ReadOnlySpan<char> AsSpan(string text, Range range);

  /// <summary>Creates a new span over a target array segment.</summary>
  /// <param name="segment">The array segment to convert.</param>
  /// <returns>The span representation of the array segment.</returns>
  public static Span<T> AsSpan<T>(ArraySegment<T> segment);

  /// <summary>Creates a new span over a portion of the target array segment beginning at a specified index and ending at the end of the segment.</summary>
  /// <param name="segment">The target array segment.</param>
  /// <param name="startIndex">The index at which to begin the Span.</param>
  /// <returns>The span representation of the array segment.</returns>
  public static Span<T> AsSpan<T>(ArraySegment<T> segment, Index startIndex);

  /// <summary>Creates a new span over a portion of a target array segment from a specified position to the end of the segment.</summary>
  /// <param name="segment">The target array segment.</param>
  /// <param name="start">The index at which to begin the san.</param>
  /// <exception cref="T:System.ArrayTypeMismatchException">`segment` is covariant, and the array's type is not exactly `T[]`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`start` is less than 0 or greater than `segment.Count`.</exception>
  /// <returns>The span representation of the array segment.</returns>
  public static Span<T> AsSpan<T>(ArraySegment<T> segment, int start);

  /// <summary>Creates a new span over a portion of a target array segment from a specified position for a specified length.</summary>
  /// <param name="segment">The target array segment.</param>
  /// <param name="start">The index at which to begin the span.</param>
  /// <param name="length">The number of items in the span.</param>
  /// <exception cref="T:System.ArrayTypeMismatchException">`segment` is covariant, and the array's type is not exactly `T[]`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`start`, `length`, or `start` + `length` is not in the range of `segment`.</exception>
  /// <returns>The span representation of the array.</returns>
  public static Span<T> AsSpan<T>(ArraySegment<T> segment, int start, int length);

  /// <summary>Creates a new span over a portion of a target array segment using the range start and end indexes.</summary>
  /// <param name="segment">The target array segment.</param>
  /// <param name="range">The range which has start and end indexes to use for slicing the array.</param>
  /// <returns>The span representation of the array segment.</returns>
  public static Span<T> AsSpan<T>(ArraySegment<T> segment, Range range);

  /// <summary>Creates a new span over a target array.</summary>
  /// <param name="array">The array to convert.</param>
  /// <returns>The span representation of the array.</returns>
  public static Span<T> AsSpan<T>(T[] array);

  /// <summary>Creates a new span over the portion of the target array defined by an `System.Index` value.</summary>
  /// <param name="array">The array to convert.</param>
  /// <param name="startIndex">The starting index.</param>
  /// <returns>The span representation of the array.</returns>
  public static Span<T> AsSpan<T>(T[] array, Index startIndex);

  /// <summary>Creates a new span over a portion of the target array starting at a specified position to the end of the array.</summary>
  /// <param name="array">The array to convert.</param>
  /// <param name="start">The initial index from which the array will be converted.</param>
  /// <returns>The span representation of the array.</returns>
  public static Span<T> AsSpan<T>(T[] array, int start);

  /// <summary>Creates a new span over the portion of the target array beginning at a specified position for a specified length.</summary>
  /// <param name="array">The target array.</param>
  /// <param name="start">The index at which to begin the span.</param>
  /// <param name="length">The number of items in the span.</param>
  /// <exception cref="T:System.ArrayTypeMismatchException">`array` is covariant, and the array's type is not exactly `T[]`".</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`start`, `length`, or `start` + `length` is not in the range of `array`.</exception>
  /// <returns>The span representation of the array.</returns>
  public static Span<T> AsSpan<T>(T[] array, int start, int length);

  /// <summary>Creates a new span over a portion of a target array defined by a `System.Range` value.</summary>
  /// <param name="array">The array to convert.</param>
  /// <param name="range">The range of the array to convert.</param>
  /// <returns>The span representation of the array.</returns>
  public static Span<T> AsSpan<T>(T[] array, Range range);

  /// <summary>Searches an entire sorted `System.ReadOnlySpan` for a value using the specified `System.IComparable` generic interface.</summary>
  /// <param name="span">The sorted `System.ReadOnlySpan` to search.</param>
  /// <param name="comparable">The `System.IComparable` to use when comparing.</param>
  /// <exception cref="T:System.ArgumentNullException">`comparable` is `null`.</exception>
  /// <returns>The zero-based index of `comparable` in the sorted `span`, if `comparable` is found; otherwise, a negative number that is the bitwise complement of the index of the next element that is larger than `comparable` or, if there is no larger element, the bitwise complement of `System.ReadOnlySpan.Length`.</returns>
  public static int BinarySearch<T>(ReadOnlySpan<T> span, IComparable<T> comparable);

  /// <summary>Searches an entire sorted `System.Span` for a value using the specified `System.IComparable` generic interface.</summary>
  /// <param name="span">The sorted `System.Span` to search.</param>
  /// <param name="comparable">The `System.IComparable` to use when comparing.</param>
  /// <exception cref="T:System.ArgumentNullException">`comparable` is `null`.</exception>
  /// <returns>The zero-based index of `comparable` in the sorted `span`, if `comparable` is found; otherwise, a negative number that is the bitwise complement of the index of the next element that is larger than `comparable` or, if there is no larger element, the bitwise complement of `System.Span.Length`.</returns>
  public static int BinarySearch<T>(Span<T> span, IComparable<T> comparable);

  /// <summary>Searches an entire sorted `System.ReadOnlySpan` for a specified value using the specified `TComparer` generic type.</summary>
  /// <param name="span">The sorted `System.ReadOnlySpan` to search.</param>
  /// <param name="value">The object to locate. The value can be `null` for reference types.</param>
  /// <param name="comparer">The `TComparer` to use when comparing.</param>
  /// <exception cref="T:System.ArgumentNullException">`comparer` is `null`.</exception>
  /// <returns>The zero-based index of `value` in the sorted `span`, if `value` is found; otherwise, a negative number that is the bitwise complement of the index of the next element that is larger than `value` or, if there is no larger element, the bitwise complement of `System.ReadOnlySpan.Length`.</returns>
  public static int BinarySearch<T,TComparer>(ReadOnlySpan<T> span, T value, TComparer comparer);

  /// <summary>Searches an entire sorted `System.ReadOnlySpan` for a value using the specified `TComparable` generic type.</summary>
  /// <param name="span">The sorted `System.ReadOnlySpan` to search.</param>
  /// <param name="comparable">The `TComparable` to use when comparing.</param>
  /// <exception cref="T:System.ArgumentNullException">`comparable` is `null`.</exception>
  /// <returns>The zero-based index of `comparable` in the sorted `span`, if `comparable` is found; otherwise, a negative number that is the bitwise complement of the index of the next element that is larger than `comparable` or, if there is no larger element, the bitwise complement of `System.ReadOnlySpan.Length`.</returns>
  public static int BinarySearch<T,TComparable>(ReadOnlySpan<T> span, TComparable comparable);

  /// <summary>Searches an entire sorted `System.Span` for a specified value using the specified `TComparer` generic type.</summary>
  /// <param name="span">The sorted `System.Span` to search.</param>
  /// <param name="value">The object to locate. The value can be `null` for reference types.</param>
  /// <param name="comparer">The `TComparer` to use when comparing.</param>
  /// <exception cref="T:System.ArgumentNullException">`comparer` is `null`.</exception>
  /// <returns>The zero-based index of `value` in the sorted `span`, if `value` is found; otherwise, a negative number that is the bitwise complement of the index of the next element that is larger than `value` or, if there is no larger element, the bitwise complement of `System.Span.Length`.</returns>
  public static int BinarySearch<T,TComparer>(Span<T> span, T value, TComparer comparer);

  /// <summary>Searches an entire sorted `System.Span` for a value using the specified `TComparable` generic type.</summary>
  /// <param name="span">The sorted `System.Span` to search.</param>
  /// <param name="comparable">The `TComparable` to use when comparing.</param>
  /// <exception cref="T:System.ArgumentNullException">`comparable` is `null`.</exception>
  /// <returns>The zero-based index of `comparable` in the sorted `span`, if `comparable` is found; otherwise, a negative number that is the bitwise complement of the index of the next element that is larger than `comparable` or, if there is no larger element, the bitwise complement of `System.Span.Length`.</returns>
  public static int BinarySearch<T,TComparable>(Span<T> span, TComparable comparable);

  /// <summary>Finds the length of any common prefix shared between `span` and `other`.</summary>
  /// <param name="span">The first sequence to compare.</param>
  /// <param name="other">The second sequence to compare.</param>
  /// <returns>The length of the common prefix shared by the two spans. If there's no shared prefix, 0 is returned.</returns>
  public static int CommonPrefixLength<T>(Span<T> span, ReadOnlySpan<T> other);

  /// <summary>Finds the length of any common prefix shared between `span` and `other`.</summary>
  /// <param name="span">The first sequence to compare.</param>
  /// <param name="other">The second sequence to compare.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>The length of the common prefix shared by the two spans. If there's no shared prefix, 0 is returned.</returns>
  public static int CommonPrefixLength<T>(Span<T> span, ReadOnlySpan<T> other, IEqualityComparer<T> comparer);

  /// <summary>Finds the length of any common prefix shared between `span` and `other`.</summary>
  /// <param name="span">The first sequence to compare.</param>
  /// <param name="other">The second sequence to compare.</param>
  /// <returns>The length of the common prefix shared by the two spans. If there's no shared prefix, 0 is returned.</returns>
  public static int CommonPrefixLength<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> other);

  /// <summary>Determines the length of any common prefix shared between `span` and `other`.</summary>
  /// <param name="span">The first sequence to compare.</param>
  /// <param name="other">The second sequence to compare.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>The length of the common prefix shared by the two spans. If there's no shared prefix, 0 is returned.</returns>
  public static int CommonPrefixLength<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> other, IEqualityComparer<T> comparer);

  /// <summary>Compares one character span with another using a specified string comparison, and returns an integer that indicates their relative position in the sort order.</summary>
  /// <param name="span">The source span.</param>
  /// <param name="other">The value to compare with the source span.</param>
  /// <param name="comparisonType">An enumeration value that determines how `span` and `other` are compared.</param>
  /// <returns>A signed integer that indicates the relative order of `span` and `other`:`` - If less than 0, `span` precedes than `other`.`` - If 0, `span` equals `other`.`` - If greater than 0, `span` follows `other`.</returns>
  public static int CompareTo(ReadOnlySpan<char> span, ReadOnlySpan<char> other, StringComparison comparisonType);

  /// <summary>Indicates whether a specified value occurs within a read-only character span.</summary>
  /// <param name="span">The source span.</param>
  /// <param name="value">The value to seek within the source span.</param>
  /// <param name="comparisonType">An enumeration value that determines how the characters in `span` and `value` are compared.</param>
  /// <returns>`true` if `value` occurs within the span, `false` otherwise.</returns>
  public static bool Contains(ReadOnlySpan<char> span, ReadOnlySpan<char> value, StringComparison comparisonType);

  /// <summary>Indicates whether a specified value is found in a read-only span.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The value to search for.</param>
  /// <returns>`true` if found, `false` otherwise.</returns>
  public static bool Contains<T>(ReadOnlySpan<T> span, T value);

  /// <summary>Searches for the specified value and returns `true` if found. If not found, returns `false`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The value to search for.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  public static bool Contains<T>(ReadOnlySpan<T> span, T value, IEqualityComparer<T> comparer = default);

  /// <summary>Indicates whether a specified value is found in a span.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The value to search for.</param>
  /// <returns>`true` if found, `false` otherwise.</returns>
  public static bool Contains<T>(Span<T> span, T value);

  /// <summary>Searches for any occurrence of any of the specified substring `values`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The set of values to search for.</param>
  /// <returns>`true` if found. If not found, returns `false`.</returns>
  public static bool ContainsAny(ReadOnlySpan<char> span, SearchValues<string> values);

  /// <summary>Searches for any occurrence of any of the specified substring `values`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The set of values to search for.</param>
  /// <returns>`true` if found. If not found, returns `false`.</returns>
  public static bool ContainsAny(Span<char> span, SearchValues<string> values);

  /// <summary>Searches for an occurrence of any of the specified `values`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The set of values to search for.</param>
  /// <returns>`true` if found. If not found, returns `false`.</returns>
  public static bool ContainsAny<T>(ReadOnlySpan<T> span, SearchValues<T> values);

  /// <summary>Searches for an occurrence of any of the specified `values`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The set of values to search for.</param>
  /// <returns>`true` if found. If not found, returns `false`.</returns>
  public static bool ContainsAny<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> values);

  /// <summary>Searches for any occurrence of any of the specified `values` and returns `true` if found. If not found, returns `false`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The set of values to search for.</param>
  /// <param name="comparer">The comparer to use. If `null`, `System.Collections.Generic.EqualityComparer.Default` is used.</param>
  public static bool ContainsAny<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> values, IEqualityComparer<T> comparer = default);

  /// <summary>Searches for an occurrence of `value0` or `value1`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to search for.</param>
  /// <param name="value1">The second value to search for.</param>
  /// <returns>`true` if found. If not found, returns `false`.</returns>
  public static bool ContainsAny<T>(ReadOnlySpan<T> span, T value0, T value1);

  /// <summary>Searches for an occurrence of either of the specified values.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to search for.</param>
  /// <param name="value1">The second value to search for.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>`true` if an occurrence of either value is found; otherwise `false`.</returns>
  public static bool ContainsAny<T>(ReadOnlySpan<T> span, T value0, T value1, IEqualityComparer<T> comparer = default);

  /// <summary>Searches for an occurrence of `value0`, `value1`, or `value2` in the specified span.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to search for.</param>
  /// <param name="value1">The second value to search for.</param>
  /// <param name="value2">The third value to search for.</param>
  /// <returns>`true` if any of the values is found; otherwise, `false`.</returns>
  public static bool ContainsAny<T>(ReadOnlySpan<T> span, T value0, T value1, T value2);

  /// <summary>Searches for any occurrence of the specified values in the specified span.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to search for.</param>
  /// <param name="value1">The second value to search for.</param>
  /// <param name="value2">The third value to search for.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>`true` if any of the values is found; otherwise, `false`</returns>
  public static bool ContainsAny<T>(ReadOnlySpan<T> span, T value0, T value1, T value2, IEqualityComparer<T> comparer = default);

  /// <summary>Searches for an occurrence of any of the specified `values` and returns `true` if found. If not found, returns `false`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The set of values to search for.</param>
  /// <returns>`true` if found. If not found, returns `false`.</returns>
  public static bool ContainsAny<T>(Span<T> span, SearchValues<T> values);

  /// <summary>Searches for an occurrence of any of the specified `values` and returns `true` if found. If not found, returns `false`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The set of values to search for.</param>
  /// <returns>`true` if found. If not found, returns `false`.</returns>
  public static bool ContainsAny<T>(Span<T> span, ReadOnlySpan<T> values);

  /// <summary>Searches for an occurrence of `value0` or `value1`, and returns `true` if found. If not found, returns `false`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to search for.</param>
  /// <param name="value1">The second value to search for.</param>
  /// <returns>`true` if found. If not found, returns `false`.</returns>
  public static bool ContainsAny<T>(Span<T> span, T value0, T value1);

  /// <summary>Searches for an occurrence of `value0`, `value1`, or `value2` in the specified span.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to search for.</param>
  /// <param name="value1">The second value to search for.</param>
  /// <param name="value2">The third value to search for.</param>
  /// <returns>`true` if any of the values is found; otherwise, `false`.</returns>
  public static bool ContainsAny<T>(Span<T> span, T value0, T value1, T value2);

  /// <summary>Searches the specified span for any value other than the specified `values`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The set of values to exclude from the search.</param>
  /// <returns>`true` if any value other than those in `values` is present in the span. If all of the span's values are in `values`, returns `false`.</returns>
  public static bool ContainsAnyExcept<T>(ReadOnlySpan<T> span, SearchValues<T> values);

  /// <summary>Searches the specified span for any value other than the specified `values`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The set of values to exclude from the search.</param>
  /// <returns>`true` if any value other than those in `values` is present in the span. If all of the span's values are in `values`, returns `false`.</returns>
  public static bool ContainsAnyExcept<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> values);

  /// <summary>Searches the specified span for any value other than the specified `values`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The values to avoid.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>`true` if any value other than those in `values` is present in the span. If all of the span's values are in `values`, returns `false`.</returns>
  public static bool ContainsAnyExcept<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> values, IEqualityComparer<T> comparer = default);

  /// <summary>Searches the specified span for any value other than the specified `value`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The value to exclude from the search.</param>
  /// <returns>`true` if any value other than `value` is present in the span. If all of the span's values are `value`, returns `false`.</returns>
  public static bool ContainsAnyExcept<T>(ReadOnlySpan<T> span, T value);

  /// <summary>Searches the specified span for any value other than `value`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The value to avoid.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>`true` if any value other than `value` is present in the span. If all of the span's values are `value`, returns `false`.</returns>
  public static bool ContainsAnyExcept<T>(ReadOnlySpan<T> span, T value, IEqualityComparer<T> comparer = default);

  /// <summary>Searches the specified span for any value other than `value0` or `value1`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to exclude from the search.</param>
  /// <param name="value1">The second value to exclude from the search.</param>
  /// <returns>`true` if any value other than `value0` or `value1` is present in the span. If all of the span's values are `value0` or `value1`, returns `false`.</returns>
  public static bool ContainsAnyExcept<T>(ReadOnlySpan<T> span, T value0, T value1);

  /// <summary>Searches for any value other than `value0` or `value1`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to avoid.</param>
  /// <param name="value1">The second value to avoid.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>`true` if any value other than `value0` and `value1` is present in the span. If all of the span's values are `value0` or `value1`, returns `false`.</returns>
  public static bool ContainsAnyExcept<T>(ReadOnlySpan<T> span, T value0, T value1, IEqualityComparer<T> comparer = default);

  /// <summary>Searches for any value other than `value0`, `value1`, or `value2`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to exclude from the search.</param>
  /// <param name="value1">The second value to exclude from the search.</param>
  /// <param name="value2">The third value to exclude from the search.</param>
  /// <returns>`true` if any value other than `value0`, `value1`, or `value2` is present in the span. If all of the span's values are `value0`, `value1`, or `value2`, returns `false`.</returns>
  public static bool ContainsAnyExcept<T>(ReadOnlySpan<T> span, T value0, T value1, T value2);

  /// <summary>Searches for any value other than `value0`, `value1`, or `value2`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to avoid.</param>
  /// <param name="value1">The second value to avoid.</param>
  /// <param name="value2">The third value to avoid.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>`true` if any value other than `value0`, `value1`, and `value2` is present in the span. If all of the span's values are `value0`, `value1`, or `value2`, returns `false`.</returns>
  public static bool ContainsAnyExcept<T>(ReadOnlySpan<T> span, T value0, T value1, T value2, IEqualityComparer<T> comparer = default);

  /// <summary>Searches the specified span for any value other than the specified `values`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The set of values to exclude from the search.</param>
  /// <returns>`true` if any value other than those in `values` is present in the span. If all of the span's values are in `values`, returns `false`.</returns>
  public static bool ContainsAnyExcept<T>(Span<T> span, SearchValues<T> values);

  /// <summary>Searches the specified span for any value other than the specified `values`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The set of values to exclude from the search.</param>
  /// <returns>`true` if any value other than those in `values` is present in the span. If all of the span's values are in `values`, returns `false`.</returns>
  public static bool ContainsAnyExcept<T>(Span<T> span, ReadOnlySpan<T> values);

  /// <summary>Searches the specified span for any value other than the specified `value`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The value to exclude from the search.</param>
  /// <returns>`true` if any value other than `value` is present in the span. If all of the span's values are `value`, returns `false`.</returns>
  public static bool ContainsAnyExcept<T>(Span<T> span, T value);

  /// <summary>Searches the specified span for any value other than `value0` or `value1`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to exclude from the search.</param>
  /// <param name="value1">The second value to exclude from the search.</param>
  /// <returns>`true` if any value other than `value0` or `value1` is present in the span. If all of the span's values are `value0` or `value1`, returns `false`.</returns>
  public static bool ContainsAnyExcept<T>(Span<T> span, T value0, T value1);

  /// <summary>Searches for any value other than `value0`, `value1`, or `value2`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to exclude from the search.</param>
  /// <param name="value1">The second value to exclude from the search.</param>
  /// <param name="value2">The third value to exclude from the search.</param>
  /// <returns>`true` if any value other than `value0`, `value1`, or `value2` is present in the span. If all of the span's values are `value0`, `value1`, or `value2`, returns `false`.</returns>
  public static bool ContainsAnyExcept<T>(Span<T> span, T value0, T value1, T value2);

  /// <summary>Searches for any value outside of the range between `lowInclusive` and `highInclusive`, inclusive.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="lowInclusive">The lower bound, inclusive, of the excluded range.</param>
  /// <param name="highInclusive">The upper bound, inclusive, of the excluded range.</param>
  /// <returns>`true` if any value other than those in the specified range is present in the span. If all of the span's values are inside of the specified range, returns `false`.</returns>
  public static bool ContainsAnyExceptInRange<T>(ReadOnlySpan<T> span, T lowInclusive, T highInclusive);

  /// <summary>Searches for any value outside of the range between `lowInclusive` and `highInclusive`, inclusive.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="lowInclusive">The lower bound, inclusive, of the excluded range.</param>
  /// <param name="highInclusive">The upper bound, inclusive, of the excluded range.</param>
  /// <returns>`true` if any value other than those in the specified range is present in the span. If all of the values are inside of the specified range, returns `false`.</returns>
  public static bool ContainsAnyExceptInRange<T>(Span<T> span, T lowInclusive, T highInclusive);

  /// <summary>Searches for any value in the range between `lowInclusive` and `highInclusive`, inclusive.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="lowInclusive">The lower bound, inclusive, of the range for which to search.</param>
  /// <param name="highInclusive">The upper bound, inclusive, of the range for which to search.</param>
  /// <returns>`true` if found. If not found, returns `false`.</returns>
  public static bool ContainsAnyInRange<T>(ReadOnlySpan<T> span, T lowInclusive, T highInclusive);

  /// <summary>Searches for any value in the range between `lowInclusive` and `highInclusive`, inclusive, and returns `true` if found. If not found, returns `false`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="lowInclusive">The lower bound, inclusive, of the range for which to search.</param>
  /// <param name="highInclusive">The upper bound, inclusive, of the range for which to search.</param>
  /// <returns>`true` if found. If not found, returns `false`.</returns>
  public static bool ContainsAnyInRange<T>(Span<T> span, T lowInclusive, T highInclusive);

  /// <summary>Call `MemoryExtensions.ContainsAnyWhiteSpace(span)` to obtain a `bool` value.</summary>
  public static bool ContainsAnyWhiteSpace(ReadOnlySpan<char> span);

  /// <summary>Copies the contents of the array into a memory region.</summary>
  /// <param name="source">The array to copy items from.</param>
  /// <param name="destination">The memory to copy items into.</param>
  /// <exception cref="T:System.ArgumentException">The destination is shorter than the source array.</exception>
  public static void CopyTo<T>(T[] source, Memory<T> destination);

  /// <summary>Copies the contents of the array into the span.</summary>
  /// <param name="source">The array to copy items from.</param>
  /// <param name="destination">The span to copy items into.</param>
  /// <exception cref="T:System.ArgumentException">The destination Span is shorter than the source array.</exception>
  public static void CopyTo<T>(T[] source, Span<T> destination);

  /// <summary>Counts the number of times the specified `value` occurs in the `span`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The value for which to search.</param>
  /// <returns>The number of times `value` was found in the `span`.</returns>
  public static int Count<T>(Span<T> span, T value);

  /// <summary>Counts the number of times the specified `value` occurs in the `span`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The value for which to search.</param>
  /// <returns>The number of times `value` was found in the `span`.</returns>
  public static int Count<T>(ReadOnlySpan<T> span, T value);

  /// <summary>Counts the number of times the specified `value` occurs in the `span`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The value to search for.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>The number of times `value` was found in the `span`.</returns>
  public static int Count<T>(ReadOnlySpan<T> span, T value, IEqualityComparer<T> comparer = default);

  /// <summary>Counts the number of times the specified `value` occurs in the `span`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The value for which to search.</param>
  /// <returns>The number of times `value` was found in the `span`.</returns>
  public static int Count<T>(Span<T> span, ReadOnlySpan<T> value);

  /// <summary>Counts the number of times `value` occurs in `span`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The value for which to search.</param>
  /// <returns>The number of times `value` was found in `span`.</returns>
  public static int Count<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> value);

  /// <summary>Counts the number of times the specified `value` occurs in the `span`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The value for which to search.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>The number of times `value` was found in the `span`.</returns>
  public static int Count<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> value, IEqualityComparer<T> comparer = default);

  /// <summary>Counts the number of times any of the specified `values` occurs in the `span`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The set of values for which to search.</param>
  /// <exception cref="T:System.ArgumentNullException">`values` is `null`.</exception>
  /// <returns>The number of times any of the `T` elements in `values` was found in the `span`.</returns>
  public static int CountAny<T>(ReadOnlySpan<T> span, SearchValues<T> values);

  /// <summary>Counts the number of times any of the specified `values` occurs in the `span`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The set of values for which to search.</param>
  /// <returns>The number of times any of the `T` elements in `values` was found in the `span`.</returns>
  public static int CountAny<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> values);

  /// <summary>Counts the number of times any of the specified `values` occurs in the `span`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The set of values for which to search.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>The number of times any of the `T` elements in `values` was found in the `span`.</returns>
  public static int CountAny<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> values, IEqualityComparer<T> comparer = default);

  /// <summary>Determines whether the end of the `span` matches the specified `value` when compared using the specified `comparisonType` option.</summary>
  /// <param name="span">The source span.</param>
  /// <param name="value">The sequence to compare to the end of the source span.</param>
  /// <param name="comparisonType">An enumeration value that determines how `span` and `value` are compared.</param>
  /// <returns>`true` if `value` matches the end of `span`; otherwise, `false`.</returns>
  public static bool EndsWith(ReadOnlySpan<char> span, ReadOnlySpan<char> value, StringComparison comparisonType);

  /// <summary>Determines whether the specified sequence appears at the end of a read-only span.</summary>
  /// <param name="span">The source span.</param>
  /// <param name="value">The sequence to compare to the end of the source span.</param>
  /// <returns>`true` if `value` matches the end of `span`; otherwise, `false`.</returns>
  public static bool EndsWith<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> value);

  /// <summary>Determines whether the specified sequence appears at the end of the read-only span.</summary>
  /// <param name="span">The source span.</param>
  /// <param name="value">The sequence to compare to the end of `span`.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  public static bool EndsWith<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> value, IEqualityComparer<T> comparer = default);

  /// <summary>Determines whether the specified sequence appears at the end of a span.</summary>
  /// <param name="span">The source span.</param>
  /// <param name="value">The sequence to compare to the end of the source span.</param>
  /// <returns>`true` if `value` matches the end of `span`; otherwise, `false`.</returns>
  public static bool EndsWith<T>(Span<T> span, ReadOnlySpan<T> value);

  /// <summary>Determines whether the specified value appears at the end of the span.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The value to compare.</param>
  /// <returns>`true` if `value` matches the end of `span`; otherwise, `false`.</returns>
  public static bool EndsWith<T>(ReadOnlySpan<T> span, T value);

  /// <summary>Determines whether the specified value appears at the end of the span.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The value to compare.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>`true` if `value` matches the end of `span`; otherwise, `false`.</returns>
  public static bool EndsWith<T>(ReadOnlySpan<T> span, T value, IEqualityComparer<T> comparer = default);

  /// <summary>Returns an enumeration of lines over the provided span.</summary>
  /// <param name="span">A span containing the lines to enumerate.</param>
  /// <returns>An enumeration of lines.</returns>
  public static SpanLineEnumerator EnumerateLines(ReadOnlySpan<char> span);

  /// <summary>Returns an enumeration of lines over the provided span.</summary>
  /// <param name="span">A span containing the lines to enumerate.</param>
  /// <returns>An enumeration of lines.</returns>
  public static SpanLineEnumerator EnumerateLines(Span<char> span);

  /// <summary>Returns an enumeration of `System.Text.Rune` from the provided read-only span.</summary>
  /// <param name="span">The source span.</param>
  /// <returns>A rune enumerator.</returns>
  public static SpanRuneEnumerator EnumerateRunes(ReadOnlySpan<char> span);

  /// <summary>Returns an enumeration of `System.Text.Rune` from the provided span.</summary>
  /// <param name="span">The source span.</param>
  /// <returns>A rune enumerator.</returns>
  public static SpanRuneEnumerator EnumerateRunes(Span<char> span);

  /// <summary>Determines whether this `span` and the specified `other` span have the same characters when compared using the specified `comparisonType` option.</summary>
  /// <param name="span">The source span.</param>
  /// <param name="other">The value to compare with the source span.</param>
  /// <param name="comparisonType">An enumeration value that determines how `span` and `other` are compared.</param>
  /// <returns>`true` if equal, `false` otherwise.</returns>
  public static bool Equals(ReadOnlySpan<char> span, ReadOnlySpan<char> other, StringComparison comparisonType);

  /// <summary>Reports the zero-based index of the first occurrence of the specified `value` in the current `span`.</summary>
  /// <param name="span">The source span.</param>
  /// <param name="value">The value to seek within the source span.</param>
  /// <param name="comparisonType">An enumeration value that determines how `span` and `value` are compared.</param>
  /// <returns>The index of the occurrence of the value in the span.</returns>
  public static int IndexOf(ReadOnlySpan<char> span, ReadOnlySpan<char> value, StringComparison comparisonType);

  /// <summary>Searches for the first index of any of the specified substring values.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The set of values to search for.</param>
  /// <returns>The first index of any of the specified values, or -1 if none are found.</returns>
  public static int IndexOfAny(ReadOnlySpan<char> span, SearchValues<string> values);

  /// <summary>Searches for the first index of any of the specified substring values.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The set of values to search for.</param>
  /// <returns>The first index of any of the specified values, or -1 if none are found.</returns>
  public static int IndexOfAny(Span<char> span, SearchValues<string> values);

  /// <summary>Searches for the first index of any of the specified values.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The set of values to search for.</param>
  /// <returns>The first index of any of the specified values, or -1 if none are found.</returns>
  public static int IndexOfAny<T>(ReadOnlySpan<T> span, SearchValues<T> values);

  /// <summary>Searches for the first index of any of the specified values.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The set of values to search for.</param>
  /// <returns>The first index of the occurrence of any of the values in the span. If not found, returns -1.</returns>
  public static int IndexOfAny<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> values);

  /// <summary>Searches for the first index of any of the specified values.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The set of values to search for.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>The first index of any of the specified values. If not found, returns -1.</returns>
  public static int IndexOfAny<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> values, IEqualityComparer<T> comparer = default);

  /// <summary>Searches for the first index of either of the specified values.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to search for.</param>
  /// <param name="value1">The second value to search for.</param>
  /// <returns>The first index of the occurrence of any of the values in the span. If not found, returns -1.</returns>
  public static int IndexOfAny<T>(ReadOnlySpan<T> span, T value0, T value1);

  /// <summary>Searches for the first index of any of the specified values.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to search for.</param>
  /// <param name="value1">The second value to search for.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>The first index of any of the specified values. If not found, returns -1.</returns>
  public static int IndexOfAny<T>(ReadOnlySpan<T> span, T value0, T value1, IEqualityComparer<T> comparer = default);

  /// <summary>Searches for the first index of any of the specified values.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to search for.</param>
  /// <param name="value1">The second value to search for.</param>
  /// <param name="value2">The third value to search for.</param>
  /// <returns>The first index of the occurrence of any of the values in the span. If not found, returns -1.</returns>
  public static int IndexOfAny<T>(ReadOnlySpan<T> span, T value0, T value1, T value2);

  /// <summary>Searches for the first index of any of the specified values.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to search for.</param>
  /// <param name="value1">The second value to search for.</param>
  /// <param name="value2">The third value to search for.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>The first index of any of the specified values. If not found, returns -1.</returns>
  public static int IndexOfAny<T>(ReadOnlySpan<T> span, T value0, T value1, T value2, IEqualityComparer<T> comparer = default);

  /// <summary>Searches for the first index of any of the specified values.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The set of values to search for.</param>
  /// <returns>The first index of any of the specified values, or -1 if none are found.</returns>
  public static int IndexOfAny<T>(Span<T> span, SearchValues<T> values);

  /// <summary>Searches for the first index of any of the specified values.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The set of values to search for.</param>
  /// <returns>The first index of the occurrence of any of the values in the span. If not found, returns -1.</returns>
  public static int IndexOfAny<T>(Span<T> span, ReadOnlySpan<T> values);

  /// <summary>Searches for the first index of any of the specified values.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to search for.</param>
  /// <param name="value1">The second value to search for.</param>
  /// <returns>The first index of the occurrence of any of the values in the span. If not found, returns -1.</returns>
  public static int IndexOfAny<T>(Span<T> span, T value0, T value1);

  /// <summary>Searches for the first index of any of the specified values.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to search for.</param>
  /// <param name="value1">The second value to search for.</param>
  /// <param name="value2">The third value to search for.</param>
  /// <returns>The first index of the occurrence of any of the values in the span. If not found, returns -1.</returns>
  public static int IndexOfAny<T>(Span<T> span, T value0, T value1, T value2);

  /// <summary>Searches for the first index of any value other than the specified `value`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The value to avoid.</param>
  /// <returns>The index in the span of the first occurrence of any value other than `value`. If all of the values are `value`, returns -1.</returns>
  public static int IndexOfAnyExcept<T>(Span<T> span, T value);

  /// <summary>Searches for the first index of any value other than the two specified values.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to avoid.</param>
  /// <param name="value1">The second value to avoid.</param>
  /// <returns>The index in the span of the first occurrence of any value other than `value0` and `value1`. If all of the values are `value0` or `value1`, returns -1.</returns>
  public static int IndexOfAnyExcept<T>(Span<T> span, T value0, T value1);

  /// <summary>Searches for the first index of any value other than `value0`, `value1`, or `value2`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to avoid.</param>
  /// <param name="value1">The second value to avoid.</param>
  /// <param name="value2">The third value to avoid.</param>
  /// <returns>The index in the span of the first occurrence of any value other than `value0`, `value1`, and `value2`. If all of the values are `value0`, `value1`, and `value2`, returns -1.</returns>
  public static int IndexOfAnyExcept<T>(Span<T> span, T value0, T value1, T value2);

  /// <summary>Searches for the first index of any value other than the specified `values`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The values to exclude from the search.</param>
  /// <returns>The index in the span of the first occurrence of any value other than those in `values`. If all of the values are in `values`, returns -1.</returns>
  public static int IndexOfAnyExcept<T>(Span<T> span, SearchValues<T> values);

  /// <summary>Searches for the first index of any value other than the specified `values`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The values to avoid.</param>
  /// <returns>The index in the span of the first occurrence of any value other than those in `values`. If all of the values are in `values`, returns -1.</returns>
  public static int IndexOfAnyExcept<T>(Span<T> span, ReadOnlySpan<T> values);

  /// <summary>Searches for the first index of any value other than the specified `value`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The value to avoid.</param>
  /// <returns>The index in the span of the first occurrence of any value other than `value`. If all of the values are `value`, returns -1.</returns>
  public static int IndexOfAnyExcept<T>(ReadOnlySpan<T> span, T value);

  /// <summary>Searches for the first index of any value other than the specified `value`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The value to avoid.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>The index in the span of the first occurrence of any value other than `value`. If all of the values are `value`, returns -1.</returns>
  public static int IndexOfAnyExcept<T>(ReadOnlySpan<T> span, T value, IEqualityComparer<T> comparer = default);

  /// <summary>Searches for the first index of any value other than the two specified values.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to avoid.</param>
  /// <param name="value1">The second value to avoid.</param>
  /// <returns>The index in the span of the first occurrence of any value other than `value0` and `value1`. If all of the values are `value0` or `value1`, returns -1.</returns>
  public static int IndexOfAnyExcept<T>(ReadOnlySpan<T> span, T value0, T value1);

  /// <summary>Searches for the first index of any value other than the two specified values.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to avoid.</param>
  /// <param name="value1">The second value to avoid.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>The index in the span of the first occurrence of any value other than `value0` and `value1`. If all of the values are `value0` or `value1`, returns -1.</returns>
  public static int IndexOfAnyExcept<T>(ReadOnlySpan<T> span, T value0, T value1, IEqualityComparer<T> comparer = default);

  /// <summary>Searches for the first index of any value other than `value0`, `value1`, or `value2`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to avoid.</param>
  /// <param name="value1">The second value to avoid.</param>
  /// <param name="value2">The third value to avoid.</param>
  /// <returns>The index in the span of the first occurrence of any value other than `value0`, `value1`, and `value2`. If all of the values are `value0`, `value1`, and `value2`, returns -1.</returns>
  public static int IndexOfAnyExcept<T>(ReadOnlySpan<T> span, T value0, T value1, T value2);

  /// <summary>Searches for the first index of any value other than `value0`, `value1`, or `value2`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to avoid.</param>
  /// <param name="value1">The second value to avoid.</param>
  /// <param name="value2">The third value to avoid.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>The index in the span of the first occurrence of any value other than `value0`, `value1`, and `value2`. If all of the values are `value0`, `value1`, and `value2`, returns -1.</returns>
  public static int IndexOfAnyExcept<T>(ReadOnlySpan<T> span, T value0, T value1, T value2, IEqualityComparer<T> comparer = default);

  /// <summary>Searches for the first index of any value other than the specified `values`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The values to exclude from the search.</param>
  /// <returns>The index in the span of the first occurrence of any value other than those in `values`. If all of the values are in `values`, returns -1.</returns>
  public static int IndexOfAnyExcept<T>(ReadOnlySpan<T> span, SearchValues<T> values);

  /// <summary>Searches for the first index of any value other than the specified `values`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The values to avoid.</param>
  /// <returns>The index in the span of the first occurrence of any value other than those in `values`. If all of the values are in `values`, returns -1.</returns>
  public static int IndexOfAnyExcept<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> values);

  /// <summary>Searches for the first index of any value other than the specified `values`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The values to avoid.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>The index in the span of the first occurrence of any value other than those in `values`. If all of the values are in `values`, returns -1.</returns>
  public static int IndexOfAnyExcept<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> values, IEqualityComparer<T> comparer = default);

  /// <summary>Searches for the first index of any value outside of the range between `lowInclusive` and `highInclusive`, inclusive.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="lowInclusive">The lower bound, inclusive, of the excluded range.</param>
  /// <param name="highInclusive">The upper bound, inclusive, of the excluded range.</param>
  /// <returns>The index in the span of the first occurrence of any value outside of the specified range. If all of the values are inside of the specified range, returns -1.</returns>
  public static int IndexOfAnyExceptInRange<T>(ReadOnlySpan<T> span, T lowInclusive, T highInclusive);

  /// <summary>Searches for the first index of any value outside of the range between `lowInclusive` and `highInclusive`, inclusive.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="lowInclusive">The lower bound, inclusive, of the excluded range.</param>
  /// <param name="highInclusive">The upper bound, inclusive, of the excluded range.</param>
  /// <returns>The index in the span of the first occurrence of any value outside of the specified range. If all of the values are inside of the specified range, returns -1.</returns>
  public static int IndexOfAnyExceptInRange<T>(Span<T> span, T lowInclusive, T highInclusive);

  /// <summary>Call `MemoryExtensions.IndexOfAnyExceptWhiteSpace(span)` to obtain a `int` value.</summary>
  public static int IndexOfAnyExceptWhiteSpace(ReadOnlySpan<char> span);

  /// <summary>Searches for the specified sequence and returns the index of its first occurrence.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The sequence to search for.</param>
  /// <returns>The index of the occurrence of the value in the span. If not found, returns -1.</returns>
  public static int IndexOf<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> value);

  /// <summary>Searches for the specified sequence and returns the index of its first occurrence.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The sequence to search for.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>The index of the first occurrence of the specified sequence. If not found, returns -1.</returns>
  public static int IndexOf<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> value, IEqualityComparer<T> comparer = default);

  /// <summary>Searches for the specified value and returns the index of its first occurrence.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The value to search for.</param>
  /// <returns>The index of the occurrence of the value in the span. If not found, returns -1.</returns>
  public static int IndexOf<T>(ReadOnlySpan<T> span, T value);

  /// <summary>Searches for the specified value and returns the index of its first occurrence.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The value to search for.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>The index of the first occurrence of the specified value. If not found, returns -1.</returns>
  public static int IndexOf<T>(ReadOnlySpan<T> span, T value, IEqualityComparer<T> comparer = default);

  /// <summary>Searches for the specified sequence and returns the index of its first occurrence.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The sequence to search for.</param>
  /// <returns>The index of the occurrence of the value in the span. If not found, returns -1.</returns>
  public static int IndexOf<T>(Span<T> span, ReadOnlySpan<T> value);

  /// <summary>Searches for the specified value and returns the index of its first occurrence.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The value to search for.</param>
  /// <returns>The index of the occurrence of the value in the span. If not found, returns -1.</returns>
  public static int IndexOf<T>(Span<T> span, T value);

  /// <summary>Searches for the first index of any value in the range between `lowInclusive` and `highInclusive`, inclusive.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="lowInclusive">The lower bound, inclusive, of the range for which to search.</param>
  /// <param name="highInclusive">The upper bound, inclusive, of the range for which to search.</param>
  /// <returns>The index in the span of the first occurrence of any value in the specified range. If all of the values are outside of the specified range, returns -1.</returns>
  public static int IndexOfAnyInRange<T>(ReadOnlySpan<T> span, T lowInclusive, T highInclusive);

  /// <summary>Searches for the first index of any value in the range between `lowInclusive` and `highInclusive`, inclusive.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="lowInclusive">The lower bound, inclusive, of the range for which to search.</param>
  /// <param name="highInclusive">The upper bound, inclusive, of the range for which to search.</param>
  /// <returns>The index in the span of the first occurrence of any value in the specified range. If all of the values are outside of the specified range, returns -1.</returns>
  public static int IndexOfAnyInRange<T>(Span<T> span, T lowInclusive, T highInclusive);

  /// <summary>Call `MemoryExtensions.IndexOfAnyWhiteSpace(span)` to obtain a `int` value.</summary>
  public static int IndexOfAnyWhiteSpace(ReadOnlySpan<char> span);

  /// <summary>Indicates whether the specified span contains only whitespace characters.</summary>
  /// <param name="span">The source span.</param>
  /// <returns>`true` if the span contains only whitespace characters, `false` otherwise.</returns>
  public static bool IsWhiteSpace(ReadOnlySpan<char> span);

  /// <summary>Reports the zero-based index of the last occurrence of the specified `value` in the current `span`.</summary>
  /// <param name="span">The source span.</param>
  /// <param name="value">The value to seek within the source span.</param>
  /// <param name="comparisonType">An enumeration value that determines how `span` and `value` are compared.</param>
  /// <returns>The index of the last occurrence of the value in the span.</returns>
  public static int LastIndexOf(ReadOnlySpan<char> span, ReadOnlySpan<char> value, StringComparison comparisonType);

  /// <summary>Searches for the last index of any of the specified values.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The set of values to search for.</param>
  /// <returns>The last index of any of the specified values, or -1 if none are found.</returns>
  public static int LastIndexOfAny<T>(ReadOnlySpan<T> span, SearchValues<T> values);

  /// <summary>Searches for the last index of any of the specified values.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The set of values to search for.</param>
  /// <returns>The index of the last occurrence of any of the values in the span. If not found, returns -1.</returns>
  public static int LastIndexOfAny<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> values);

  /// <summary>Searches for the last index of any of the specified values.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The set of values to search for.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>The last index of any of the specified values, or -1 if none of the values are found.</returns>
  public static int LastIndexOfAny<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> values, IEqualityComparer<T> comparer = default);

  /// <summary>Searches for the last index of any of the specified values.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to search for.</param>
  /// <param name="value1">The second value to search for.</param>
  /// <returns>The index of the last occurrence of any of the values in the span. If not found, returns -1.</returns>
  public static int LastIndexOfAny<T>(ReadOnlySpan<T> span, T value0, T value1);

  /// <summary>Searches for the last index of any of the specified values.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to search for.</param>
  /// <param name="value1">The second value to search for.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>The last index of any of the specified values. If none are found, returns -1.</returns>
  public static int LastIndexOfAny<T>(ReadOnlySpan<T> span, T value0, T value1, IEqualityComparer<T> comparer = default);

  /// <summary>Searches for the last index of any of the specified values.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to search for.</param>
  /// <param name="value1">The second value to search for.</param>
  /// <param name="value2">The third value to search for.</param>
  /// <returns>The index of the last occurrence of any of the values in the span. If not found, returns -1.</returns>
  public static int LastIndexOfAny<T>(ReadOnlySpan<T> span, T value0, T value1, T value2);

  /// <summary>Searches for the last index of any of the specified values.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to search for.</param>
  /// <param name="value1">The second value to search for.</param>
  /// <param name="value2">The third value to search for.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>The last index of any of the specified values, or -1 if none are found.</returns>
  public static int LastIndexOfAny<T>(ReadOnlySpan<T> span, T value0, T value1, T value2, IEqualityComparer<T> comparer = default);

  /// <summary>Searches for the last index of any of the specified values.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The set of values to search for.</param>
  /// <returns>The last index of any of the specified values, or -1 if none are found.</returns>
  public static int LastIndexOfAny<T>(Span<T> span, SearchValues<T> values);

  /// <summary>Searches for the last index of any of the specified values.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The set of values to search for.</param>
  /// <returns>The index of the last occurrence of any of the values in the span. If not found, returns -1.</returns>
  public static int LastIndexOfAny<T>(Span<T> span, ReadOnlySpan<T> values);

  /// <summary>Searches for the last index of any of the specified values.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to search for.</param>
  /// <param name="value1">The second value to search for.</param>
  /// <returns>The index of the last occurrence of any of the values in the span. If not found, returns -1.</returns>
  public static int LastIndexOfAny<T>(Span<T> span, T value0, T value1);

  /// <summary>Searches for the last index of any of the specified values.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to search for.</param>
  /// <param name="value1">The second value to search for.</param>
  /// <param name="value2">The third value to search for.</param>
  /// <returns>The index of the last occurrence of any of the values in the span. If not found, returns -1.</returns>
  public static int LastIndexOfAny<T>(Span<T> span, T value0, T value1, T value2);

  /// <summary>Searches for the last index of any value other than the specified `value`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The value to avoid.</param>
  /// <returns>The index in the span of the last occurrence of any value other than `value`. If all of the values are `value`, returns -1.</returns>
  public static int LastIndexOfAnyExcept<T>(Span<T> span, T value);

  /// <summary>Searches for the last index of any value other than the specified `value0` or `value1`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to avoid.</param>
  /// <param name="value1">The second value to avoid.</param>
  /// <returns>The index in the span of the last occurrence of any value other than `value0` and `value1`. If all of the values are `value0` or `value1`, returns -1.</returns>
  public static int LastIndexOfAnyExcept<T>(Span<T> span, T value0, T value1);

  /// <summary>Searches for the last index of any value other than the specified `value0`, `value1`, or `value2`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to avoid.</param>
  /// <param name="value1">The second value to avoid.</param>
  /// <param name="value2">The third value to avoid.</param>
  /// <returns>The index in the span of the last occurrence of any value other than `value0`, `value1`, and `value2`. If all of the values are `value0`, `value1`, and `value2`, returns -1.</returns>
  public static int LastIndexOfAnyExcept<T>(Span<T> span, T value0, T value1, T value2);

  /// <summary>Searches for the last index of any value other than the specified `values`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The values to exclude from the search.</param>
  /// <returns>The index in the span of the last occurrence of any value other than those in `values`. If all of the values are in `values`, returns -1.</returns>
  public static int LastIndexOfAnyExcept<T>(Span<T> span, SearchValues<T> values);

  /// <summary>Searches for the last index of any value other than the specified `values`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The values to avoid.</param>
  /// <returns>The index in the span of the last occurrence of any value other than those in `values`. If all of the values are in `values`, returns -1.</returns>
  public static int LastIndexOfAnyExcept<T>(Span<T> span, ReadOnlySpan<T> values);

  /// <summary>Searches for the last index of any value other than the specified `value`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The value to avoid.</param>
  /// <returns>The index in the span of the last occurrence of any value other than `value`. If all of the values are `value`, returns -1.</returns>
  public static int LastIndexOfAnyExcept<T>(ReadOnlySpan<T> span, T value);

  /// <summary>Searches for the last index of any value other than the specified `value`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The value to avoid.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>The index in the span of the last occurrence of any value other than `value`. If all of the values are `value`, returns -1.</returns>
  public static int LastIndexOfAnyExcept<T>(ReadOnlySpan<T> span, T value, IEqualityComparer<T> comparer = default);

  /// <summary>Searches for the last index of any value other than the specified `value0` or `value1`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to avoid.</param>
  /// <param name="value1">The second value to avoid.</param>
  /// <returns>The index in the span of the last occurrence of any value other than `value0` and `value1`. If all of the values are `value0` or `value1`, returns -1.</returns>
  public static int LastIndexOfAnyExcept<T>(ReadOnlySpan<T> span, T value0, T value1);

  /// <summary>Searches for the last index of any value other than the specified `value0` or `value1`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to avoid.</param>
  /// <param name="value1">The second value to avoid.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>The index in the span of the last occurrence of any value other than `value0` and `value1`. If all of the values are `value0` or `value1`, returns -1.</returns>
  public static int LastIndexOfAnyExcept<T>(ReadOnlySpan<T> span, T value0, T value1, IEqualityComparer<T> comparer = default);

  /// <summary>Searches for the last index of any value other than the specified `value0`, `value1`, or `value2`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to avoid.</param>
  /// <param name="value1">The second value to avoid.</param>
  /// <param name="value2">The third value to avoid.</param>
  /// <returns>The index in the span of the last occurrence of any value other than `value0`, `value1`, and `value2`. If all of the values are `value0`, `value1`, and `value2`, returns -1.</returns>
  public static int LastIndexOfAnyExcept<T>(ReadOnlySpan<T> span, T value0, T value1, T value2);

  /// <summary>Searches for the last index of any value other than the specified `value0`, `value1`, or `value2`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value0">The first value to avoid.</param>
  /// <param name="value1">The second value to avoid.</param>
  /// <param name="value2">The third value to avoid.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>The index in the span of the last occurrence of any value other than `value0`, `value1`, and `value2`. If all of the values are `value0`, `value1`, and `value2`, returns -1.</returns>
  public static int LastIndexOfAnyExcept<T>(ReadOnlySpan<T> span, T value0, T value1, T value2, IEqualityComparer<T> comparer = default);

  /// <summary>Searches for the last index of any value other than the specified `values`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The values to exclude from the search.</param>
  /// <returns>The index in the span of the last occurrence of any value other than those in `values`. If all of the values are in `values`, returns -1.</returns>
  public static int LastIndexOfAnyExcept<T>(ReadOnlySpan<T> span, SearchValues<T> values);

  /// <summary>Searches for the last index of any value other than the specified `values`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The values to avoid.</param>
  /// <returns>The index in the span of the first occurrence of any value other than those in `values`. If all of the values are in `values`, returns -1.</returns>
  public static int LastIndexOfAnyExcept<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> values);

  /// <summary>Searches for the last index of any value other than the specified `values`.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="values">The values to avoid.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>The index in the span of the first occurrence of any value other than those in `values`. If all of the values are in `values`, returns -1.</returns>
  public static int LastIndexOfAnyExcept<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> values, IEqualityComparer<T> comparer = default);

  /// <summary>Searches for the last index of any value outside of the range between `lowInclusive` and `highInclusive`, inclusive.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="lowInclusive">The lower bound, inclusive, of the excluded range.</param>
  /// <param name="highInclusive">The upper bound, inclusive, of the excluded range.</param>
  /// <returns>The index in the span of the last occurrence of any value outside of the specified range. If all of the values are inside of the specified range, returns -1.</returns>
  public static int LastIndexOfAnyExceptInRange<T>(ReadOnlySpan<T> span, T lowInclusive, T highInclusive);

  /// <summary>Searches for the last index of any value outside of the range between `lowInclusive` and `highInclusive`, inclusive.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="lowInclusive">The lower bound, inclusive, of the excluded range.</param>
  /// <param name="highInclusive">The upper bound, inclusive, of the excluded range.</param>
  /// <returns>The index in the span of the last occurrence of any value outside of the specified range. If all of the values are inside of the specified range, returns -1.</returns>
  public static int LastIndexOfAnyExceptInRange<T>(Span<T> span, T lowInclusive, T highInclusive);

  /// <summary>Call `MemoryExtensions.LastIndexOfAnyExceptWhiteSpace(span)` to obtain a `int` value.</summary>
  public static int LastIndexOfAnyExceptWhiteSpace(ReadOnlySpan<char> span);

  /// <summary>Searches for the specified sequence and returns the index of its last occurrence.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The sequence to search for.</param>
  /// <returns>The index of the last occurrence of the value in the span. If not found, returns -1.</returns>
  public static int LastIndexOf<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> value);

  /// <summary>Searches for the specified sequence and returns the index of its last occurrence. If not found, returns -1.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The sequence to search for.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  public static int LastIndexOf<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> value, IEqualityComparer<T> comparer = default);

  /// <summary>Searches for the specified value and returns the index of its last occurrence.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The value to search for.</param>
  /// <returns>The index of the last occurrence of the value in the span. If not found, returns -1.</returns>
  public static int LastIndexOf<T>(ReadOnlySpan<T> span, T value);

  /// <summary>Searches for the specified value and returns the index of its last occurrence. If not found, returns -1.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The value to search for.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  public static int LastIndexOf<T>(ReadOnlySpan<T> span, T value, IEqualityComparer<T> comparer = default);

  /// <summary>Searches for the specified sequence and returns the index of its last occurrence.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The sequence to search for.</param>
  /// <returns>The index of the last occurrence of the value in the span. If not found, returns -1.</returns>
  public static int LastIndexOf<T>(Span<T> span, ReadOnlySpan<T> value);

  /// <summary>Searches for the specified value and returns the index of its last occurrence.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The value to search for.</param>
  /// <returns>The index of the last occurrence of the value in the span. If not found, returns -1.</returns>
  public static int LastIndexOf<T>(Span<T> span, T value);

  /// <summary>Searches for the last index of any value in the range between `lowInclusive` and `highInclusive`, inclusive.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="lowInclusive">The lower bound, inclusive, of the range for which to search.</param>
  /// <param name="highInclusive">The upper bound, inclusive, of the range for which to search.</param>
  /// <returns>The index in the span of the last occurrence of any value in the specified range. If all of the values are outside of the specified range, returns -1.</returns>
  public static int LastIndexOfAnyInRange<T>(ReadOnlySpan<T> span, T lowInclusive, T highInclusive);

  /// <summary>Searches for the last index of any value in the range between `lowInclusive` and `highInclusive`, inclusive.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="lowInclusive">The lower bound, inclusive, of the range for which to search.</param>
  /// <param name="highInclusive">The upper bound, inclusive, of the range for which to search.</param>
  /// <returns>The index in the span of the last occurrence of any value in the specified range. If all of the values are outside of the specified range, returns -1.</returns>
  public static int LastIndexOfAnyInRange<T>(Span<T> span, T lowInclusive, T highInclusive);

  /// <summary>Call `MemoryExtensions.LastIndexOfAnyWhiteSpace(span)` to obtain a `int` value.</summary>
  public static int LastIndexOfAnyWhiteSpace(ReadOnlySpan<char> span);

  /// <summary>Call `MemoryExtensions.Max(span)` to obtain a `T` value.</summary>
  public static T Max<T>(ReadOnlySpan<T> span);

  /// <summary>Call `MemoryExtensions.Max(span, comparer)` to obtain a `T` value.</summary>
  public static T Max<T>(ReadOnlySpan<T> span, IComparer<T> comparer);

  /// <summary>Call `MemoryExtensions.Min(span)` to obtain a `T` value.</summary>
  public static T Min<T>(ReadOnlySpan<T> span);

  /// <summary>Call `MemoryExtensions.Min(span, comparer)` to obtain a `T` value.</summary>
  public static T Min<T>(ReadOnlySpan<T> span, IComparer<T> comparer);

  /// <summary>Determines whether two read-only sequences overlap in memory.</summary>
  /// <param name="span">The first sequence.</param>
  /// <param name="other">The second sequence.</param>
  /// <returns>`true` if the two sequences overlap; otherwise, `false`.</returns>
  public static bool Overlaps<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> other);

  /// <summary>Determines whether two read-only sequences overlap in memory and outputs the element offset.</summary>
  /// <param name="span">The first sequence.</param>
  /// <param name="other">The second sequence.</param>
  /// <param name="elementOffset">When the method returns, contains the offset between `span` and `other`.</param>
  /// <returns>`true` if the two sequences overlap; otherwise, `false`.</returns>
  public static bool Overlaps<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> other, out int elementOffset);

  /// <summary>Determines whether a span and a read-only span overlap in memory.</summary>
  /// <param name="span">The span to compare.</param>
  /// <param name="other">The read-only span to compare.</param>
  /// <returns>`true` if the two sequences overlap; otherwise, `false`.</returns>
  public static bool Overlaps<T>(Span<T> span, ReadOnlySpan<T> other);

  /// <summary>Determines whether a span and a read-only span overlap in memory and outputs the element offset.</summary>
  /// <param name="span">The first sequence to compare.</param>
  /// <param name="other">The second sequence to compare.</param>
  /// <param name="elementOffset">When the method returns, contains the offset between `span` and `other`.</param>
  /// <returns>`true` if the two sequences overlap; otherwise, `false`.</returns>
  public static bool Overlaps<T>(Span<T> span, ReadOnlySpan<T> other, out int elementOffset);

  /// <summary>Replaces all occurrences of `oldValue` with `newValue`.</summary>
  /// <param name="span">The span in which the elements should be replaced.</param>
  /// <param name="oldValue">The value to be replaced with `newValue`.</param>
  /// <param name="newValue">The value to replace all occurrences of `oldValue`.</param>
  public static void Replace<T>(Span<T> span, T oldValue, T newValue);

  /// <summary>Replaces all occurrences of `oldValue` with `newValue`.</summary>
  /// <param name="span">The span in which the elements should be replaced.</param>
  /// <param name="oldValue">The value to be replaced with `newValue`.</param>
  /// <param name="newValue">The value to replace all occurrences of `oldValue`.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  public static void Replace<T>(Span<T> span, T oldValue, T newValue, IEqualityComparer<T> comparer = default);

  /// <summary>Copies `source` to `destination`, replacing all occurrences of `oldValue` with `newValue`.</summary>
  /// <param name="source">The span to copy.</param>
  /// <param name="destination">The span into which the copied and replaced values should be written.</param>
  /// <param name="oldValue">The value to be replaced with `newValue`.</param>
  /// <param name="newValue">The value to replace all occurrences of `oldValue`.</param>
  /// <exception cref="T:System.ArgumentException">The `destination` span is shorter than the `source` span. -or- `source` and `destination` overlap but don't refer to the same starting location.</exception>
  public static void Replace<T>(ReadOnlySpan<T> source, Span<T> destination, T oldValue, T newValue);

  /// <summary>Copies `source` to `destination`, replacing all occurrences of `oldValue` with `newValue`.</summary>
  /// <param name="source">The span to copy.</param>
  /// <param name="destination">The span into which the copied and replaced values should be written.</param>
  /// <param name="oldValue">The value to be replaced with `newValue`.</param>
  /// <param name="newValue">The value to replace all occurrences of `oldValue`.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <exception cref="T:System.ArgumentException">The `destination` span is shorter than the `source` span.</exception>
  /// <exception cref="T:System.ArgumentException">`source` and `destination` overlap but don't refer to the same starting location.</exception>
  public static void Replace<T>(ReadOnlySpan<T> source, Span<T> destination, T oldValue, T newValue, IEqualityComparer<T> comparer = default);

  /// <summary>Copies `source` to `destination`, replacing all occurrences of any of the elements in `values` with `newValue`.</summary>
  /// <param name="source">The span to copy.</param>
  /// <param name="destination">The span into which the copied and replaced values should be written.</param>
  /// <param name="values">The values to be replaced with `newValue`.</param>
  /// <param name="newValue">The value to replace all occurrences of any of the elements in `values`.</param>
  /// <exception cref="T:System.ArgumentException">The `destination` span was shorter than the `source` span.</exception>
  /// <exception cref="T:System.ArgumentException">`source` and `destination` overlap but don't refer to the same starting location.</exception>
  /// <exception cref="T:System.ArgumentNullException">`values` is `null`.</exception>
  public static void ReplaceAny<T>(ReadOnlySpan<T> source, Span<T> destination, SearchValues<T> values, T newValue);

  /// <summary>Replaces in `span` all occurrences of any of the elements in `values` with `newValue`.</summary>
  /// <param name="span">The span to edit.</param>
  /// <param name="values">The values to be replaced with `newValue`.</param>
  /// <param name="newValue">The value to replace all occurrences of any of the elements in `values`.</param>
  /// <exception cref="T:System.ArgumentNullException">`values` is `null`.</exception>
  public static void ReplaceAny<T>(Span<T> span, SearchValues<T> values, T newValue);

  /// <summary>Copies `source` to `destination`, replacing all occurrences of any of the elements other than those in `values` with `newValue`.</summary>
  /// <param name="source">The span to copy.</param>
  /// <param name="destination">The span into which the copied and replaced values should be written.</param>
  /// <param name="values">The values to be excluded from replacement with `newValue`.</param>
  /// <param name="newValue">The value to replace all occurrences of any elements other than those in `values`.</param>
  /// <exception cref="T:System.ArgumentException">The `destination` span was shorter than the `source` span.</exception>
  /// <exception cref="T:System.ArgumentException">`source` and `destination` overlap but don't refer to the same starting location.</exception>
  /// <exception cref="T:System.ArgumentNullException">`values` is `null`.</exception>
  public static void ReplaceAnyExcept<T>(ReadOnlySpan<T> source, Span<T> destination, SearchValues<T> values, T newValue);

  /// <summary>Replaces in `span` all elements, other than those in `values`, with `newValue`.</summary>
  /// <param name="span">The span to edit.</param>
  /// <param name="values">The values to be excluded from replacement with `newValue`.</param>
  /// <param name="newValue">The value to replace all occurrences of any elements other than those in `values`.</param>
  /// <exception cref="T:System.ArgumentNullException">`values` is `null`.</exception>
  public static void ReplaceAnyExcept<T>(Span<T> span, SearchValues<T> values, T newValue);

  /// <summary>Reverses the sequence of the elements in the entire span.</summary>
  /// <param name="span">The span to reverse.</param>
  public static void Reverse<T>(Span<T> span);

  /// <summary>Determines the relative order of two read-only sequences by comparing their elements using IComparable{T}.CompareTo(T).</summary>
  /// <param name="span">The first sequence to compare.</param>
  /// <param name="other">The second sequence to compare.</param>
  /// <returns>A signed integer that indicates the relative order of `span` and `other`:`` - If less than 0, `span` precedes than `other`.`` - If 0, `span` equals `other`.`` - If greater than 0, `span` follows `other`.</returns>
  public static int SequenceCompareTo<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> other);

  /// <summary>Determines the relative order of the sequences being compared by comparing the elements using IComparable{T}.CompareTo(T).</summary>
  public static int SequenceCompareTo<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> other, IComparer<T> comparer = default);

  /// <summary>Determines the relative order of a span and a read-only span by comparing the elements using IComparable{T}.CompareTo(T).</summary>
  /// <param name="span">The span to compare.</param>
  /// <param name="other">The read-only span to compare.</param>
  /// <returns>A signed integer that indicates the relative order of `span` and `other`:`` - If less than 0, `span` precedes than `other`.`` - If 0, `span` equals `other`.`` - If greater than 0, `span` follows `other`.</returns>
  public static int SequenceCompareTo<T>(Span<T> span, ReadOnlySpan<T> other);

  /// <summary>Determines whether two read-only sequences are equal by comparing the elements using IEquatable{T}.Equals(T).</summary>
  /// <param name="span">The first sequence to compare.</param>
  /// <param name="other">The second sequence to compare.</param>
  /// <returns>`true` if the two sequences are equal; otherwise, `false`.</returns>
  public static bool SequenceEqual<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> other);

  /// <summary>Determines whether a span and a read-only span are equal by comparing the elements using IEquatable{T}.Equals(T).</summary>
  /// <param name="span">The span to compare.</param>
  /// <param name="other">The read-only span to compare.</param>
  /// <returns>`true` if the two sequences are equal; otherwise, `false`.</returns>
  public static bool SequenceEqual<T>(Span<T> span, ReadOnlySpan<T> other);

  /// <summary>Determines whether two sequences are equal by comparing the elements using an `System.Collections.Generic.IEqualityComparer`.</summary>
  /// <param name="span">The first sequence to compare.</param>
  /// <param name="other">The second sequence to compare.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>`true` if the two sequences are equal; otherwise, `false`.</returns>
  public static bool SequenceEqual<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> other, IEqualityComparer<T> comparer = default);

  /// <summary>Determines whether two sequences are equal by comparing the elements using an `System.Collections.Generic.IEqualityComparer`.</summary>
  /// <param name="span">The first sequence to compare.</param>
  /// <param name="other">The second sequence to compare.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>`true` if the two sequences are equal; otherwise, `false`.</returns>
  public static bool SequenceEqual<T>(Span<T> span, ReadOnlySpan<T> other, IEqualityComparer<T> comparer = default);

  /// <summary>Sorts the elements in the entire `System.Span` using the `System.IComparable` implementation of each element of the `System.Span`.</summary>
  /// <param name="span">The span of memory to sort.</param>
  /// <exception cref="T:System.InvalidOperationException">One or more elements in `span` do not implement the `System.IComparable` interface.</exception>
  public static void Sort<T>(Span<T> span);

  /// <summary>Sorts the elements in the entire `System.Span` using the specified `System.Comparison`.</summary>
  /// <param name="span">The span of memory to sort.</param>
  /// <param name="comparison">The method to use when comparing elements.</param>
  /// <exception cref="T:System.ArgumentNullException">`comparison` is `null`.</exception>
  public static void Sort<T>(Span<T> span, Comparison<T> comparison);

  /// <summary>Sorts a pair of spans (one containing the keys and the other containing the corresponding items) based on the keys in the first `System.Span` using the `System.IComparable` implementation of each key.</summary>
  /// <param name="keys">The span that contains the keys to sort.</param>
  /// <param name="items">The span that contains the items that correspond to the keys in `keys`.</param>
  /// <exception cref="T:System.ArgumentException">The length of `keys` isn't equal to the length of `items`.</exception>
  /// <exception cref="T:System.InvalidOperationException">One or more elements in `keys` do not implement the `System.IComparable` interface.</exception>
  public static void Sort<TKey,TValue>(Span<TKey> keys, Span<TValue> items);

  /// <summary>Sorts a pair of spans (one containing the keys and the other containing the corresponding items) based on the keys in the first `System.Span` using the specified comparison.</summary>
  /// <param name="keys">The span that contains the keys to sort.</param>
  /// <param name="items">The span that contains the items that correspond to the keys in `keys`.</param>
  /// <param name="comparison">The `System.Comparison` to use when comparing elements.</param>
  /// <exception cref="T:System.ArgumentNullException">`comparison` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The length of `keys` isn't equal to the length of `items`.</exception>
  public static void Sort<TKey,TValue>(Span<TKey> keys, Span<TValue> items, Comparison<TKey> comparison);

  /// <summary>Sorts the elements in the entire `System.Span` using the `TComparer`.</summary>
  /// <param name="span">The span of memory to sort.</param>
  /// <param name="comparer">The method to use when comparing elements, or `null` to use each element's `System.IComparable` interface implementation.</param>
  /// <exception cref="T:System.InvalidOperationException">`comparer` is `null`, and one or more elements in `span` do not implement the `System.IComparable` interface.</exception>
  /// <exception cref="T:System.ArgumentException">The implementation of `comparer` caused an error during the sort.</exception>
  public static void Sort<T,TComparer>(Span<T> span, TComparer comparer);

  /// <summary>Sorts a pair of spans (one containing the keys and the other containing the corresponding items) based on the keys in the first `System.Span` using the specified comparer.</summary>
  /// <param name="keys">The span that contains the keys to sort.</param>
  /// <param name="items">The span that contains the items that correspond to the keys in `keys`.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` implementation to use when comparing elements, or `null` to use the `System.IComparable` interface implementation of each element.</param>
  /// <exception cref="T:System.ArgumentException">The length of `keys` isn't equal to the length of `items`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`comparer` is `null`, and one or more elements in `keys` do not implement the `System.IComparable` interface.</exception>
  public static void Sort<TKey,TValue,TComparer>(Span<TKey> keys, Span<TValue> items, TComparer comparer);

  /// <summary>Returns a type that allows for enumeration of each element within a split span using the provided separator character.</summary>
  /// <param name="source">The source span to be enumerated.</param>
  /// <param name="separator">The separator character to be used to split the provided span.</param>
  /// <returns>An enumerator that can be used to enumerate each element in a split span using the provided separator character.</returns>
  public static SpanSplitEnumerator<T> Split<T>(ReadOnlySpan<T> source, T separator);

  /// <summary>Returns a type that allows for enumeration of each element within a split span using the provided separator span.</summary>
  /// <param name="source">The source span to be enumerated.</param>
  /// <param name="separator">The separator span to be used to split the provided span.</param>
  /// <returns>An enumerator that can be used to enumerate each element in a split span using the provided separator span.</returns>
  public static SpanSplitEnumerator<T> Split<T>(ReadOnlySpan<T> source, ReadOnlySpan<T> separator);

  /// <summary>Returns a type that allows for enumeration of each element within a split span using any of the provided elements.</summary>
  /// <param name="source">The source span to be enumerated.</param>
  /// <param name="separators">The separators to be used to split the provided span.</param>
  /// <returns>An enumerator that can be used to enumerate each element in a split span using the provided separator characters.</returns>
  public static SpanSplitEnumerator<T> SplitAny<T>(ReadOnlySpan<T> source, ReadOnlySpan<T> separators);

  /// <summary>Returns a type that allows for enumeration of each element within a split span using the provided separator characters.</summary>
  /// <param name="source">The source span to be enumerated.</param>
  /// <param name="separators">The `System.Buffers.SearchValues` to be used to split the provided span.</param>
  /// <returns>An enumerator that can be used to enumerate each element in a split span using the provided separator characters.</returns>
  public static SpanSplitEnumerator<T> SplitAny<T>(ReadOnlySpan<T> source, SearchValues<T> separators);

  /// <summary>Parses the source `System.ReadOnlySpan` for the specified `separator`, populating the `destination` span with `System.Range` instances representing the regions between the separators.</summary>
  /// <param name="source">The source span to parse.</param>
  /// <param name="destination">The destination span into which the resulting ranges are written.</param>
  /// <param name="separator">A character that delimits the regions in this instance.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specifies whether to trim whitespace and include empty ranges.</param>
  /// <returns>The number of ranges written into `destination`.</returns>
  public static int Split(ReadOnlySpan<char> source, Span<Range> destination, char separator, StringSplitOptions options = 0);

  /// <summary>Parses the source `System.ReadOnlySpan` for the specified `separator`, populating the `destination` span with `System.Range` instances representing the regions between the separators.</summary>
  /// <param name="source">The source span to parse.</param>
  /// <param name="destination">The destination span into which the resulting ranges are written.</param>
  /// <param name="separator">A character that delimits the regions in this instance.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specifies whether to trim whitespace and include empty ranges.</param>
  /// <returns>The number of ranges written into `destination`.</returns>
  public static int Split(ReadOnlySpan<char> source, Span<Range> destination, ReadOnlySpan<char> separator, StringSplitOptions options = 0);

  /// <summary>Parses the source `System.ReadOnlySpan` for one of the specified `separators`, populating the `destination` span with `System.Range` instances representing the regions between the separators.</summary>
  /// <param name="source">The source span to parse.</param>
  /// <param name="destination">The destination span into which the resulting ranges are written.</param>
  /// <param name="separators">Any number of characters that may delimit the regions in this instance. If empty, all Unicode whitespace characters are used as the separators.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specifies whether to trim whitespace and include empty ranges.</param>
  /// <returns>The number of ranges written into `destination`.</returns>
  public static int SplitAny(ReadOnlySpan<char> source, Span<Range> destination, ReadOnlySpan<char> separators, StringSplitOptions options = 0);

  /// <summary>Parses the source `System.ReadOnlySpan` for one of the specified `separators`, populating the `destination` span with `System.Range` instances representing the regions between the separators.</summary>
  /// <param name="source">The source span to parse.</param>
  /// <param name="destination">The destination span into which the resulting ranges are written.</param>
  /// <param name="separators">Any number of strings that may delimit the regions in this instance. If empty, all Unicode whitespace characters are used as the separators.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specifies whether to trim whitespace and include empty ranges.</param>
  /// <returns>The number of ranges written into `destination`.</returns>
  public static int SplitAny(ReadOnlySpan<char> source, Span<Range> destination, ReadOnlySpan<string> separators, StringSplitOptions options = 0);

  /// <summary>Determines whether a read-only character span begins with a specified value when compared using a specified `System.StringComparison` value.</summary>
  /// <param name="span">The source span.</param>
  /// <param name="value">The sequence to compare to the beginning of the source span.</param>
  /// <param name="comparisonType">An enumeration value that determines how `span` and `value` are compared.</param>
  /// <returns>`true` if `value` matches the beginning of `span`; otherwise, `false`.</returns>
  public static bool StartsWith(ReadOnlySpan<char> span, ReadOnlySpan<char> value, StringComparison comparisonType);

  /// <summary>Determines whether a specified sequence appears at the start of a read-only span.</summary>
  /// <param name="span">The read-only character span to search.</param>
  /// <param name="value">A sequence to search for at the start of `span`.</param>
  /// <returns>`true` if `value` matches the beginning of `span`; otherwise, `false`.</returns>
  public static bool StartsWith<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> value);

  /// <summary>Determines whether a specified sequence appears at the start of a read-only span.</summary>
  /// <param name="span">The source span.</param>
  /// <param name="value">The sequence to compare to the start of `span`.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  public static bool StartsWith<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> value, IEqualityComparer<T> comparer = default);

  /// <summary>Determines whether a specified sequence appears at the start of a span.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">A sequence to search for at the start of `span`.</param>
  /// <returns>`true` if `value` matches the beginning of `span`; otherwise, `false`.</returns>
  public static bool StartsWith<T>(Span<T> span, ReadOnlySpan<T> value);

  /// <summary>Determines whether the specified value appears at the start of the span.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The value to compare.</param>
  /// <returns>`true` if `value` matches the beginning of `span`; otherwise, `false`.</returns>
  public static bool StartsWith<T>(ReadOnlySpan<T> span, T value);

  /// <summary>Determines whether the specified value appears at the start of the span.</summary>
  /// <param name="span">The span to search.</param>
  /// <param name="value">The value to compare.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing elements, or `null` to use the default `System.Collections.Generic.IEqualityComparer` for the type of an element.</param>
  /// <returns>`true` if `value` matches the beginning of `span`; otherwise, `false`.</returns>
  public static bool StartsWith<T>(ReadOnlySpan<T> span, T value, IEqualityComparer<T> comparer = default);

  /// <summary>Copies the characters from the source span into the destination, converting each character to lowercase, using the casing rules of the specified culture.</summary>
  /// <param name="source">The source span.</param>
  /// <param name="destination">The destination span which contains the transformed characters.</param>
  /// <param name="culture">An object that supplies culture-specific casing rules.</param>
  /// <exception cref="T:System.InvalidOperationException">The source and destination buffers overlap.</exception>
  /// <returns>The number of characters written into the destination span. If the destination is too small, returns -1.</returns>
  public static int ToLower(ReadOnlySpan<char> source, Span<char> destination, CultureInfo culture);

  /// <summary>Copies the characters from the source span into the destination, converting each character to lowercase, using the casing rules of the invariant culture.</summary>
  /// <param name="source">The source span.</param>
  /// <param name="destination">The destination span which contains the transformed characters.</param>
  /// <exception cref="T:System.InvalidOperationException">The source and destination buffers overlap.</exception>
  /// <returns>The number of characters written into the destination span. If the destination is too small, returns -1.</returns>
  public static int ToLowerInvariant(ReadOnlySpan<char> source, Span<char> destination);

  /// <summary>Call `MemoryExtensions.ToLowerOrdinal(source, destination)` to obtain a `int` value.</summary>
  public static int ToLowerOrdinal(ReadOnlySpan<char> source, Span<char> destination);

  /// <summary>Copies the characters from the source span into the destination, converting each character to uppercase, using the casing rules of the specified culture.</summary>
  /// <param name="source">The source span.</param>
  /// <param name="destination">The destination span which contains the transformed characters.</param>
  /// <param name="culture">An object that supplies culture-specific casing rules.</param>
  /// <exception cref="T:System.InvalidOperationException">The source and destination buffers overlap.</exception>
  /// <returns>The number of characters written into the destination span. If the destination is too small, returns -1.</returns>
  public static int ToUpper(ReadOnlySpan<char> source, Span<char> destination, CultureInfo culture);

  /// <summary>Copies the characters from the source span into the destination, converting each character to uppercase using the casing rules of the invariant culture.</summary>
  /// <param name="source">The source span.</param>
  /// <param name="destination">The destination span which contains the transformed characters.</param>
  /// <exception cref="T:System.InvalidOperationException">The source and destination buffers overlap.</exception>
  /// <returns>The number of characters written into the destination span. If the destination is too small, returns -1.</returns>
  public static int ToUpperInvariant(ReadOnlySpan<char> source, Span<char> destination);

  /// <summary>Call `MemoryExtensions.ToUpperOrdinal(source, destination)` to obtain a `int` value.</summary>
  public static int ToUpperOrdinal(ReadOnlySpan<char> source, Span<char> destination);

  /// <summary>Removes all leading and trailing whitespace characters from a character memory region.</summary>
  /// <param name="memory">The source memory from which the characters are removed.</param>
  /// <returns>The trimmed character memory region.</returns>
  public static Memory<char> Trim(Memory<char> memory);

  /// <summary>Removes all leading and trailing whitespace characters from a read-only character memory region.</summary>
  /// <param name="memory">The source memory from which the characters are removed.</param>
  /// <returns>The trimmed character memory region.</returns>
  public static ReadOnlyMemory<char> Trim(ReadOnlyMemory<char> memory);

  /// <summary>Removes all leading and trailing whitespace characters from a read-only character span.</summary>
  /// <param name="span">The source span from which the characters are removed.</param>
  /// <returns>The trimmed read-only character span.</returns>
  public static ReadOnlySpan<char> Trim(ReadOnlySpan<char> span);

  /// <summary>Removes all leading and trailing occurrences of a specified character from a read-only character span.</summary>
  /// <param name="span">The source span from which the character is removed.</param>
  /// <param name="trimChar">The specified character to look for and remove.</param>
  /// <returns>The trimmed read-only character span.</returns>
  public static ReadOnlySpan<char> Trim(ReadOnlySpan<char> span, char trimChar);

  /// <summary>Removes all leading and trailing occurrences of a set of characters specified in a read-only span from a read-only character span.</summary>
  /// <param name="span">The source span from which the characters are removed.</param>
  /// <param name="trimChars">The span which contains the set of characters to remove.</param>
  /// <returns>The trimmed read-only character span.</returns>
  public static ReadOnlySpan<char> Trim(ReadOnlySpan<char> span, ReadOnlySpan<char> trimChars);

  /// <summary>Removes all leading and trailing whitespace characters from a character span.</summary>
  /// <param name="span">The source span from which the characters are removed.</param>
  /// <returns>The trimmed character span.</returns>
  public static Span<char> Trim(Span<char> span);

  /// <summary>Removes all trailing whitespace characters from a character memory region.</summary>
  /// <param name="memory">The source memory from which the characters are removed.</param>
  /// <returns>The trimmed character memory region.</returns>
  public static Memory<char> TrimEnd(Memory<char> memory);

  /// <summary>Removes all trailing whitespace characters from a read-only character memory region.</summary>
  /// <param name="memory">The source memory from which the characters are removed.</param>
  /// <returns>The trimmed read-only character span.</returns>
  public static ReadOnlyMemory<char> TrimEnd(ReadOnlyMemory<char> memory);

  /// <summary>Removes all trailing whitespace characters from a read-only character span.</summary>
  /// <param name="span">The source span from which the characters are removed.</param>
  /// <returns>The trimmed read-only character span.</returns>
  public static ReadOnlySpan<char> TrimEnd(ReadOnlySpan<char> span);

  /// <summary>Removes all trailing occurrences of a specified character from a read-only span.</summary>
  /// <param name="span">The source span from which the character is removed.</param>
  /// <param name="trimChar">The specified character to look for and remove.</param>
  /// <returns>The trimmed read-only character span.</returns>
  public static ReadOnlySpan<char> TrimEnd(ReadOnlySpan<char> span, char trimChar);

  /// <summary>Removes all trailing occurrences of a set of characters specified in a read-only span from a read-only character span.</summary>
  /// <param name="span">The source span from which the characters are removed.</param>
  /// <param name="trimChars">The span which contains the set of characters to remove.</param>
  /// <returns>The trimmed read-only character span.</returns>
  public static ReadOnlySpan<char> TrimEnd(ReadOnlySpan<char> span, ReadOnlySpan<char> trimChars);

  /// <summary>Removes all trailing whitespace characters from a character span.</summary>
  /// <param name="span">The source span from which the characters are removed.</param>
  /// <returns>The trimmed character span.</returns>
  public static Span<char> TrimEnd(Span<char> span);

  /// <summary>Removes all trailing occurrences of a set of elements specified in a read-only span from a memory region.</summary>
  /// <param name="memory">The source memory from which the elements are removed.</param>
  /// <param name="trimElements">The span which contains the set of elements to remove.</param>
  /// <returns>The trimmed memory region.</returns>
  public static Memory<T> TrimEnd<T>(Memory<T> memory, ReadOnlySpan<T> trimElements);

  /// <summary>Removes all trailing occurrences of a specified element from a character memory region.</summary>
  /// <param name="memory">The source memory from which the element is removed.</param>
  /// <param name="trimElement">The specified element to look for and remove.</param>
  /// <returns>The trimmed memory region.</returns>
  public static Memory<T> TrimEnd<T>(Memory<T> memory, T trimElement);

  /// <summary>Removes all trailing occurrences of a set of elements specified in a read-only span from a read-only memory region.</summary>
  /// <param name="memory">The source memory from which the elements are removed.</param>
  /// <param name="trimElements">The span which contains the set of elements to remove.</param>
  /// <returns>The trimmed read-only memory region.</returns>
  public static ReadOnlyMemory<T> TrimEnd<T>(ReadOnlyMemory<T> memory, ReadOnlySpan<T> trimElements);

  /// <summary>Removes all trailing occurrences of a specified element from a read-only memory region.</summary>
  /// <param name="memory">The source memory from which the element is removed.</param>
  /// <param name="trimElement">The specified element to look for and remove.</param>
  /// <returns>The trimmed read-only memory region.</returns>
  public static ReadOnlyMemory<T> TrimEnd<T>(ReadOnlyMemory<T> memory, T trimElement);

  /// <summary>Removes all trailing occurrences of a set of elements specified in a read-only span from a read-only span.</summary>
  /// <param name="span">The source span from which the elements are removed.</param>
  /// <param name="trimElements">The span which contains the set of elements to remove.</param>
  /// <returns>The trimmed read-only span.</returns>
  public static ReadOnlySpan<T> TrimEnd<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> trimElements);

  /// <summary>Removes all trailing occurrences of a specified element from a read-only span.</summary>
  /// <param name="span">The source span from which the element is removed.</param>
  /// <param name="trimElement">The specified element to look for and remove.</param>
  /// <returns>The trimmed read-only span.</returns>
  public static ReadOnlySpan<T> TrimEnd<T>(ReadOnlySpan<T> span, T trimElement);

  /// <summary>Removes all trailing occurrences of a set of elements specified in a read-only span from a span.</summary>
  /// <param name="span">The source span from which the elements are removed.</param>
  /// <param name="trimElements">The span which contains the set of elements to remove.</param>
  /// <returns>The trimmed span.</returns>
  public static Span<T> TrimEnd<T>(Span<T> span, ReadOnlySpan<T> trimElements);

  /// <summary>Removes all trailing occurrences of a specified element from a span.</summary>
  /// <param name="span">The source span from which the element is removed.</param>
  /// <param name="trimElement">The specified element to look for and remove.</param>
  /// <returns>The trimmed span.</returns>
  public static Span<T> TrimEnd<T>(Span<T> span, T trimElement);

  /// <summary>Removes all leading whitespace characters from a memory region.</summary>
  /// <param name="memory">The source memory from which the characters are removed.</param>
  /// <returns>The trimmed character memory region.</returns>
  public static Memory<char> TrimStart(Memory<char> memory);

  /// <summary>Removes all leading whitespace characters from a read-only memory region.</summary>
  /// <param name="memory">The source memory from which the characters are removed.</param>
  /// <returns>The trimmed read-only character memory region.</returns>
  public static ReadOnlyMemory<char> TrimStart(ReadOnlyMemory<char> memory);

  /// <summary>Removes all leading whitespace characters from a read-only span.</summary>
  /// <param name="span">The source span from which the characters are removed.</param>
  /// <returns>The trimmed read-only character span.</returns>
  public static ReadOnlySpan<char> TrimStart(ReadOnlySpan<char> span);

  /// <summary>Removes all leading occurrences of a specified character from the span.</summary>
  /// <param name="span">The source span from which the character is removed.</param>
  /// <param name="trimChar">The specified character to look for and remove.</param>
  /// <returns>The trimmed read-only character span.</returns>
  public static ReadOnlySpan<char> TrimStart(ReadOnlySpan<char> span, char trimChar);

  /// <summary>Removes all leading occurrences of a set of characters specified in a read-only span from the span.</summary>
  /// <param name="span">The source span from which the characters are removed.</param>
  /// <param name="trimChars">The span which contains the set of characters to remove.</param>
  /// <returns>The trimmed read-only character span.</returns>
  public static ReadOnlySpan<char> TrimStart(ReadOnlySpan<char> span, ReadOnlySpan<char> trimChars);

  /// <summary>Removes all leading whitespace characters from a span.</summary>
  /// <param name="span">The source span from which the characters are removed.</param>
  /// <returns>The trimmed character span.</returns>
  public static Span<char> TrimStart(Span<char> span);

  /// <summary>Removes all leading occurrences of a set of elements specified in a read-only span from a memory region.</summary>
  /// <param name="memory">The source memory from which the elements are removed.</param>
  /// <param name="trimElements">The span which contains the set of elements to remove.</param>
  /// <returns>The trimmed memory region.</returns>
  public static Memory<T> TrimStart<T>(Memory<T> memory, ReadOnlySpan<T> trimElements);

  /// <summary>Removes all leading occurrences of a specified element from a memory region.</summary>
  /// <param name="memory">The source memory region from which the element is removed.</param>
  /// <param name="trimElement">The specified element to look for and remove.</param>
  /// <returns>The trimmed memory region.</returns>
  public static Memory<T> TrimStart<T>(Memory<T> memory, T trimElement);

  /// <summary>Removes all leading occurrences of a set of elements specified in a read-only span from a memory region.</summary>
  /// <param name="memory">The source memory from which the elements are removed.</param>
  /// <param name="trimElements">The span which contains the set of elements to remove.</param>
  /// <returns>The trimmed read-only memory region.</returns>
  public static ReadOnlyMemory<T> TrimStart<T>(ReadOnlyMemory<T> memory, ReadOnlySpan<T> trimElements);

  /// <summary>Removes all leading occurrences of a specified element from a memory region.</summary>
  /// <param name="memory">The source memory from which the element is removed.</param>
  /// <param name="trimElement">The specified element to look for and remove.</param>
  /// <returns>The trimmed read-only memory region.</returns>
  public static ReadOnlyMemory<T> TrimStart<T>(ReadOnlyMemory<T> memory, T trimElement);

  /// <summary>Removes all leading occurrences of a set of elements specified in a read-only span from the span.</summary>
  /// <param name="span">The source span from which the elements are removed.</param>
  /// <param name="trimElements">The span which contains the set of elements to remove.</param>
  /// <returns>The trimmed read-only span.</returns>
  public static ReadOnlySpan<T> TrimStart<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> trimElements);

  /// <summary>Removes all leading occurrences of a specified element from the span.</summary>
  /// <param name="span">The source span from which the element is removed.</param>
  /// <param name="trimElement">The specified element to look for and remove.</param>
  /// <returns>The trimmed read-only span.</returns>
  public static ReadOnlySpan<T> TrimStart<T>(ReadOnlySpan<T> span, T trimElement);

  /// <summary>Removes all leading occurrences of a set of elements specified in a read-only span from the span.</summary>
  /// <param name="span">The source span from which the elements are removed.</param>
  /// <param name="trimElements">The span which contains the set of elements to remove.</param>
  /// <returns>The trimmed span.</returns>
  public static Span<T> TrimStart<T>(Span<T> span, ReadOnlySpan<T> trimElements);

  /// <summary>Removes all leading occurrences of a specified element from the span.</summary>
  /// <param name="span">The source span from which the element is removed.</param>
  /// <param name="trimElement">The specified element to look for and remove.</param>
  /// <returns>The trimmed span.</returns>
  public static Span<T> TrimStart<T>(Span<T> span, T trimElement);

  /// <summary>Removes all leading and trailing occurrences of a set of elements specified in a read-only span from a memory region.</summary>
  /// <param name="memory">The source memory from which the elements are removed.</param>
  /// <param name="trimElements">The span which contains the set of elements to remove.</param>
  /// <returns>The trimmed memory region.</returns>
  public static Memory<T> Trim<T>(Memory<T> memory, ReadOnlySpan<T> trimElements);

  /// <summary>Removes all leading and trailing occurrences of a specified element from a memory region.</summary>
  /// <param name="memory">The source memory from which the element is removed.</param>
  /// <param name="trimElement">The specified element to look for and remove.</param>
  /// <returns>The trimmed memory region.</returns>
  public static Memory<T> Trim<T>(Memory<T> memory, T trimElement);

  /// <summary>Removes all leading and trailing occurrences of a set of elements specified in a read-only span from a read-only memory region.</summary>
  /// <param name="memory">The source memory from which the elements are removed.</param>
  /// <param name="trimElements">The span which contains the set of elements to remove.</param>
  /// <returns>The trimmed read-only memory region.</returns>
  public static ReadOnlyMemory<T> Trim<T>(ReadOnlyMemory<T> memory, ReadOnlySpan<T> trimElements);

  /// <summary>Removes all leading and trailing occurrences of a specified element from a read-only memory region.</summary>
  /// <param name="memory">The source memory from which the element is removed.</param>
  /// <param name="trimElement">The specified element to look for and remove.</param>
  /// <returns>The trimmed read-only memory region.</returns>
  public static ReadOnlyMemory<T> Trim<T>(ReadOnlyMemory<T> memory, T trimElement);

  /// <summary>Removes all leading and trailing occurrences of a set of elements specified in a read-only span from a read-only span.</summary>
  /// <param name="span">The source span from which the elements are removed.</param>
  /// <param name="trimElements">The span which contains the set of elements to remove.</param>
  /// <returns>The trimmed read-only span.</returns>
  public static ReadOnlySpan<T> Trim<T>(ReadOnlySpan<T> span, ReadOnlySpan<T> trimElements);

  /// <summary>Removes all leading and trailing occurrences of a specified element from a read-only span.</summary>
  /// <param name="span">The source span from which the element is removed.</param>
  /// <param name="trimElement">The specified element to look for and remove.</param>
  /// <returns>The trimmed read-only span.</returns>
  public static ReadOnlySpan<T> Trim<T>(ReadOnlySpan<T> span, T trimElement);

  /// <summary>Removes all leading and trailing occurrences of a set of elements specified in a read-only span from a span.</summary>
  /// <param name="span">The source span from which the elements are removed.</param>
  /// <param name="trimElements">The span which contains the set of elements to remove.</param>
  /// <returns>The trimmed span.</returns>
  public static Span<T> Trim<T>(Span<T> span, ReadOnlySpan<T> trimElements);

  /// <summary>Removes all leading and trailing occurrences of a specified element from a span.</summary>
  /// <param name="span">The source span from which the element is removed.</param>
  /// <param name="trimElement">The specified element to look for and remove.</param>
  /// <returns>The trimmed span.</returns>
  public static Span<T> Trim<T>(Span<T> span, T trimElement);

  /// <summary>Writes the specified interpolated string to the character span.</summary>
  /// <param name="destination">The span to which the interpolated string should be formatted.</param>
  /// <param name="handler">The interpolated string, passed by reference.</param>
  /// <param name="charsWritten">When this method returns, contains the number of characters written to the span.</param>
  /// <returns>`true` if the entire interpolated string could be formatted successfully; otherwise, `false`.</returns>
  public static bool TryWrite(Span<char> destination, ref TryWriteInterpolatedStringHandler handler, out int charsWritten);

  /// <summary>Writes the specified interpolated string to the character span.</summary>
  /// <param name="destination">The span to which the interpolated string should be formatted.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="handler">The interpolated string, passed by reference.</param>
  /// <param name="charsWritten">When this method returns, contains the number of characters written to the span.</param>
  /// <returns>`true` if the entire interpolated string could be formatted successfully; otherwise, `false`.</returns>
  public static bool TryWrite(Span<char> destination, IFormatProvider provider, ref TryWriteInterpolatedStringHandler handler, out int charsWritten);

  /// <summary>Writes the `System.Text.CompositeFormat` string to the character span, substituting the format item or items with the string representation of the corresponding arguments.</summary>
  /// <param name="destination">The span to which the string should be formatted.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="format">A `System.Text.CompositeFormat`.</param>
  /// <param name="charsWritten">When this method returns, contains the number of characters written to the span.</param>
  /// <param name="arg0">The object to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">The index of a format item is greater than or equal to the number of supplied arguments.</exception>
  /// <returns>`true` if the entire interpolated string could be formatted successfully; otherwise, `false`.</returns>
  public static bool TryWrite<TArg0>(Span<char> destination, IFormatProvider provider, CompositeFormat format, out int charsWritten, TArg0 arg0);

  /// <summary>Writes the `System.Text.CompositeFormat` string to the character span, substituting the format item or items with the string representation of the corresponding arguments.</summary>
  /// <param name="destination">The span to which the string should be formatted.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="format">A `System.Text.CompositeFormat`.</param>
  /// <param name="charsWritten">When this method returns, contains the number of characters written to the span.</param>
  /// <param name="arg0">The first object to format.</param>
  /// <param name="arg1">The second object to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">The index of a format item is greater than or equal to the number of supplied arguments.</exception>
  /// <returns>`true` if the entire interpolated string could be formatted successfully; otherwise, `false`.</returns>
  public static bool TryWrite<TArg0,TArg1>(Span<char> destination, IFormatProvider provider, CompositeFormat format, out int charsWritten, TArg0 arg0, TArg1 arg1);

  /// <summary>Writes the `System.Text.CompositeFormat` string to the character span, substituting the format item or items with the string representation of the corresponding arguments.</summary>
  /// <param name="destination">The span to which the string should be formatted.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="format">A `System.Text.CompositeFormat`.</param>
  /// <param name="charsWritten">When this method returns, contains the number of characters written to the span.</param>
  /// <param name="arg0">The first object to format.</param>
  /// <param name="arg1">The second object to format.</param>
  /// <param name="arg2">The third object to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">The index of a format item is greater than or equal to the number of supplied arguments.</exception>
  /// <returns>`true` if the entire interpolated string could be formatted successfully; otherwise, `false`.</returns>
  public static bool TryWrite<TArg0,TArg1,TArg2>(Span<char> destination, IFormatProvider provider, CompositeFormat format, out int charsWritten, TArg0 arg0, TArg1 arg1, TArg2 arg2);

  /// <summary>Writes the `System.Text.CompositeFormat` string to the character span, substituting the format item or items with the string representation of the corresponding arguments.</summary>
  /// <param name="destination">The span to which the string should be formatted.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="format">A `System.Text.CompositeFormat`.</param>
  /// <param name="charsWritten">When this method returns, contains the number of characters written to the span.</param>
  /// <param name="args">An array of objects to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` or `args` is `null`.</exception>
  /// <exception cref="T:System.FormatException">The index of a format item is greater than or equal to the number of supplied arguments.</exception>
  /// <returns>`true` if the entire interpolated string could be formatted successfully; otherwise, `false`.</returns>
  public static bool TryWrite(Span<char> destination, IFormatProvider provider, CompositeFormat format, out int charsWritten, params object[] args);

  /// <summary>Writes the `System.Text.CompositeFormat` string to the character span, substituting the format item or items with the string representation of the corresponding arguments.</summary>
  /// <param name="destination">The span to which the string should be formatted.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="format">A `System.Text.CompositeFormat`.</param>
  /// <param name="charsWritten">When this method returns, contains the number of characters written to the span.</param>
  /// <param name="args">A span of objects to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">The index of a format item is greater than or equal to the number of supplied arguments.</exception>
  /// <returns>`true` if the entire interpolated string could be formatted successfully; otherwise, `false`.</returns>
  public static bool TryWrite(Span<char> destination, IFormatProvider provider, CompositeFormat format, out int charsWritten, ReadOnlySpan<object> args);

  /// <summary>Enables enumerating each split within a `System.ReadOnlySpan` that has been divided using one or more separators.</summary>
  public struct SpanSplitEnumerator<T> {

    /// <summary>Gets the current element of the enumeration.</summary>
    /// <returns>A `System.Range` instance that indicates the bounds of the current element withing the source span.</returns>
    public Range Current { get; }

    /// <summary>Gets the source span being enumerated.</summary>
    /// <returns>The `System.ReadOnlySpan` that was provided when creating this enumerator.</returns>
    public ReadOnlySpan<T> Source { get; }

    /// <summary>Gets an enumerator that allows for iteration over the split span.</summary>
    /// <returns>A `System.MemoryExtensions.SpanSplitEnumerator` that can be used to iterate over the split span.</returns>
    public SpanSplitEnumerator<T> GetEnumerator();

    /// <summary>Advances the enumerator to the next element of the enumeration.</summary>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the enumeration.</returns>
    public bool MoveNext();
  }

  /// <summary>Provides a handler used by the language compiler to format interpolated strings into character spans.</summary>
  public struct TryWriteInterpolatedStringHandler {

    /// <summary>Creates a handler used to write an interpolated string into a span of characters.</summary>
    /// <param name="literalLength">The number of constant characters outside of interpolation expressions in the interpolated string.</param>
    /// <param name="formattedCount">The number of interpolation expressions in the interpolated string.</param>
    /// <param name="destination">The destination buffer.</param>
    /// <param name="shouldAppend">When this method returns, contains `true` if the destination may be long enough to support the formatting, or `false` if it won't be.</param>
    public TryWriteInterpolatedStringHandler(int literalLength, int formattedCount, Span<char> destination, out bool shouldAppend);

    /// <summary>Creates a handler used to write an interpolated string into a span of characters.</summary>
    /// <param name="literalLength">The number of constant characters outside of interpolation expressions in the interpolated string.</param>
    /// <param name="formattedCount">The number of interpolation expressions in the interpolated string.</param>
    /// <param name="destination">The destination buffer.</param>
    /// <param name="provider">An object that supplies culture-specific formatting information.</param>
    /// <param name="shouldAppend">When this method returns, contains `true` if the destination may be long enough to support the formatting, or `false` if it won't be.</param>
    public TryWriteInterpolatedStringHandler(int literalLength, int formattedCount, Span<char> destination, IFormatProvider provider, out bool shouldAppend);

    /// <summary>Writes the specified string to the handler.</summary>
    /// <param name="value">The string to write.</param>
    /// <returns>`true` if the value could be formatted to the span; otherwise, `false`.</returns>
    public bool AppendLiteral(string value);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    /// <returns>`false` if the operation failed; `true` otherwise.</returns>
    public bool AppendFormatted(ReadOnlySpan<char> value);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    /// <param name="alignment">&gt;The minimum number of characters that should be written for this value. If the value is negative, it indicates left-aligned and the required minimum is the absolute value.</param>
    /// <param name="format">The format string.</param>
    /// <returns>`false` if the operation failed; `true` otherwise.</returns>
    public bool AppendFormatted(ReadOnlySpan<char> value, int alignment = 0, string format = default);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    /// <returns>`true` on success; `false` otherwise.</returns>
    public bool AppendFormatted<T>(T value);

    /// <summary>Writes a specified value to the handler using a specified format string.</summary>
    /// <param name="value">The value to write.</param>
    /// <param name="format">The format string.</param>
    /// <returns>`true` on success; `false` otherwise.</returns>
    public bool AppendFormatted<T>(T value, string format);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    /// <param name="alignment">The minimum number of characters that should be written for this value.A negative value indicates left-aligned, and the required minimum is the absolute value.</param>
    /// <returns>`false` if the operation failed; `true` otherwise.</returns>
    public bool AppendFormatted<T>(T value, int alignment);

    /// <summary>Writes a specified value to the handler using a specified format string.</summary>
    /// <param name="value">The value to write.</param>
    /// <param name="alignment">The minimum number of characters that should be written for this value. A negative value indicates left-aligned, and the required minimum is the absolute value.</param>
    /// <param name="format">The format string.</param>
    /// <returns>`true` on success; `false` otherwise.</returns>
    public bool AppendFormatted<T>(T value, int alignment, string format);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    /// <param name="alignment">The minimum number of characters that should be written for this value. A negative value indicates left-aligned, and the required minimum is the absolute value.</param>
    /// <param name="format">The format string.</param>
    /// <returns>`true` on success; `false` otherwise.</returns>
    public bool AppendFormatted(object value, int alignment = 0, string format = default);

    /// <summary>Writes the specified value to the handler.</summary>
    /// <param name="value">The value to write.</param>
    /// <returns>`true` on success; `false` otherwise.</returns>
    public bool AppendFormatted(string value);

    /// <summary>Writes a specified value to the handler using a specified format string.</summary>
    /// <param name="value">The value to write.</param>
    /// <param name="alignment">The minimum number of characters that should be written for this value. A negative value indicates left-aligned, and the required minimum is the absolute value.</param>
    /// <param name="format">The format string.</param>
    /// <returns>`true` on success; `false` otherwise.</returns>
    public bool AppendFormatted(string value, int alignment = 0, string format = default);
  }
}
