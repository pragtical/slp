using System;

/// <summary>Represents an n-value tuple, where n is 8 or greater.</summary>
public struct ValueTuple<T1,T2,T3,T4,T5,T6,T7,TRest> {

  /// <summary>Gets the value of the current `System.ValueTuple` instance's first element.</summary>
  public T1 Item1;

  /// <summary>Gets the value of the current `System.ValueTuple` instance's second element.</summary>
  public T2 Item2;

  /// <summary>Gets the value of the current `System.ValueTuple` instance's third element.</summary>
  public T3 Item3;

  /// <summary>Gets the value of the current `System.ValueTuple` instance's fourth element.</summary>
  public T4 Item4;

  /// <summary>Gets the value of the current `System.ValueTuple` instance's fifth element.</summary>
  public T5 Item5;

  /// <summary>Gets the value of the current `System.ValueTuple` instance's sixth element.</summary>
  public T6 Item6;

  /// <summary>Gets the value of the current `System.ValueTuple` instance's seventh element.</summary>
  public T7 Item7;

  /// <summary>Gets the current `System.ValueTuple` instance's remaining elements.</summary>
  public TRest Rest;

  /// <summary>Initializes a new `System.ValueTuple` instance.</summary>
  /// <param name="item1">The value tuple's first element.</param>
  /// <param name="item2">The value tuple's second element.</param>
  /// <param name="item3">The value tuple's third element.</param>
  /// <param name="item4">The value tuple's fourth element.</param>
  /// <param name="item5">The value tuple's fifth element.</param>
  /// <param name="item6">The value tuple's sixth element.</param>
  /// <param name="item7">The value tuple's seventh element.</param>
  /// <param name="rest">An instance of any value tuple type that contains the values of the value's tuple's remaining elements.</param>
  /// <exception cref="T:System.ArgumentException">`rest` is not a generic value tuple type.</exception>
  public ValueTuple(T1 item1, T2 item2, T3 item3, T4 item4, T5 item5, T6 item6, T7 item7, TRest rest);

  /// <summary>Compares the current `System.ValueTuple` instance to a specified `System.ValueTuple` instance.</summary>
  /// <param name="other">The tuple to compare with this instance.</param>
  /// <returns>A signed integer that indicates the relative position of this instance and `other` in the sort order, as shown in the following table. ``` Value`` Description```` A negative integer`` This instance precedes `other`.```` Zero`` This instance and `other` have the same position in the sort order.```` A positive integer`` This instance follows `other`.```</returns>
  public int CompareTo(ValueTuple<T1,T2,T3,T4,T5,T6,T7,TRest> other);

  /// <summary>Returns a value that indicates whether the current `System.ValueTuple` instance is equal to a specified object.</summary>
  /// <param name="obj">The object to compare with this instance.</param>
  /// <returns>`true` if the current instance is equal to the specified object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns a value that indicates whether the current `System.ValueTuple` instance is equal to a specified `System.ValueTuple` instance.</summary>
  /// <param name="other">The value tuple to compare with this instance.</param>
  /// <returns>`true` if the current instance is equal to the specified tuple; otherwise, `false`.</returns>
  public bool Equals(ValueTuple<T1,T2,T3,T4,T5,T6,T7,TRest> other);

  /// <summary>Calculates the hash code for the current `System.ValueTuple` instance.</summary>
  /// <returns>The hash code for the current `System.ValueTuple` instance.</returns>
  public int GetHashCode();

  /// <summary>Returns a string that represents the value of this `System.ValueTuple` instance.</summary>
  /// <returns>The string representation of this `System.ValueTuple` instance.</returns>
  public string ToString();
}
