using System.Runtime.CompilerServices;

/// <summary>Defines a general-purpose Tuple implementation that allows access to Tuple instance members without knowing the underlying Tuple type.</summary>
public interface ITuple {

  /// <summary>Returns the value of the specified `Tuple` element.</summary>
  /// <param name="index">The index of the specified `Tuple` element. `index` can range from 0 for `Item1` of the `Tuple` to one less than the number of elements in the `Tuple`.</param>
  /// <returns>The value of the specified `Tuple` element.</returns>
  public object Item { get; }

  /// <summary>Gets the number of elements in this `Tuple` instance.</summary>
  /// <returns>The number of elements in this `Tuple` instance.</returns>
  public int Length { get; }
}
