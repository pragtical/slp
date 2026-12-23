using System.Runtime.InteropServices;

/// <summary>An unsafe class that provides a set of methods to access the underlying data representations of immutable collections.</summary>
public class ImmutableCollectionsMarshal {

  /// <summary>Gets an `System.Collections.Immutable.ImmutableArray` value wrapping the input `T` array.</summary>
  /// <param name="array">The input array to wrap in the returned `System.Collections.Immutable.ImmutableArray` value.</param>
  /// <returns>An `System.Collections.Immutable.ImmutableArray` value wrapping `array`.</returns>
  public static ImmutableArray<T> AsImmutableArray<T>(T[] array);

  /// <summary>Gets the underlying `T` array for an input `System.Collections.Immutable.ImmutableArray` value.</summary>
  /// <param name="array">The input `System.Collections.Immutable.ImmutableArray` value to get the underlying `T` array from.</param>
  /// <returns>The underlying `T` array for `array`, if present.</returns>
  public static T[] AsArray<T>(ImmutableArray<T> array);

  /// <summary>Call `ImmutableCollectionsMarshal.AsMemory(builder)` to obtain a `Memory&lt;T&gt;` value.</summary>
  public static Memory<T> AsMemory<T>(Builder<T> builder);
}
