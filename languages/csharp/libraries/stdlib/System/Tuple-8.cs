using System;

/// <summary>Represents an n-tuple, where n is 8 or greater.</summary>
public class Tuple<T1,T2,T3,T4,T5,T6,T7,TRest> {

  /// <summary>Gets the value of the current `System.Tuple` object's first component.</summary>
  /// <returns>The value of the current `System.Tuple` object's first component.</returns>
  public T1 Item1 { get; }

  /// <summary>Gets the value of the current `System.Tuple` object's second component.</summary>
  /// <returns>The value of the current `System.Tuple` object's second component.</returns>
  public T2 Item2 { get; }

  /// <summary>Gets the value of the current `System.Tuple` object's third component.</summary>
  /// <returns>The value of the current `System.Tuple` object's third component.</returns>
  public T3 Item3 { get; }

  /// <summary>Gets the value of the current `System.Tuple` object's fourth component.</summary>
  /// <returns>The value of the current `System.Tuple` object's fourth component.</returns>
  public T4 Item4 { get; }

  /// <summary>Gets the value of the current `System.Tuple` object's fifth component.</summary>
  /// <returns>The value of the current `System.Tuple` object's fifth component.</returns>
  public T5 Item5 { get; }

  /// <summary>Gets the value of the current `System.Tuple` object's sixth component.</summary>
  /// <returns>The value of the current `System.Tuple` object's sixth component.</returns>
  public T6 Item6 { get; }

  /// <summary>Gets the value of the current `System.Tuple` object's seventh component.</summary>
  /// <returns>The value of the current `System.Tuple` object's seventh component.</returns>
  public T7 Item7 { get; }

  /// <summary>Gets the current `System.Tuple` object's remaining components.</summary>
  /// <returns>The value of the current `System.Tuple` object's remaining components.</returns>
  public TRest Rest { get; }

  /// <summary>Initializes a new instance of the `System.Tuple` class.</summary>
  /// <param name="item1">The value of the tuple's first component.</param>
  /// <param name="item2">The value of the tuple's second component.</param>
  /// <param name="item3">The value of the tuple's third component.</param>
  /// <param name="item4">The value of the tuple's fourth component.</param>
  /// <param name="item5">The value of the tuple's fifth component.</param>
  /// <param name="item6">The value of the tuple's sixth component.</param>
  /// <param name="item7">The value of the tuple's seventh component.</param>
  /// <param name="rest">Any generic `Tuple` object that contains the values of the tuple's remaining components.</param>
  /// <exception cref="T:System.ArgumentException">`rest` is not a generic `Tuple` object.</exception>
  public Tuple(T1 item1, T2 item2, T3 item3, T4 item4, T5 item5, T6 item6, T7 item7, TRest rest);

  /// <summary>Returns a value that indicates whether the current `System.Tuple` object is equal to a specified object.</summary>
  /// <param name="obj">The object to compare with this instance.</param>
  /// <returns>`true` if the current instance is equal to the specified object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Calculates the hash code for the current `System.Tuple` object.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Returns a string that represents the value of this `System.Tuple` instance.</summary>
  /// <returns>The string representation of this `System.Tuple` object.</returns>
  public string ToString();
}
