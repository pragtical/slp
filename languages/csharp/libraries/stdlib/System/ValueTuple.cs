using System;

/// <summary>Provides static methods for creating value tuples.</summary>
public struct ValueTuple {

  /// <summary>Compares the current `System.ValueTuple` instance to a specified `System.ValueTuple` instance.</summary>
  /// <param name="other">The object to compare with the current instance.</param>
  /// <exception cref="T:System.ArgumentException">`other` is not a `System.ValueTuple` instance.</exception>
  /// <returns>This method always returns 0.</returns>
  public int CompareTo(ValueTuple other);

  /// <summary>Creates a new value tuple with zero components.</summary>
  /// <returns>A new value tuple with no components.</returns>
  public static ValueTuple Create();

  /// <summary>Creates a new value tuple with 1 component (a singleton).</summary>
  /// <param name="item1">The value of the value tuple's only component.</param>
  /// <returns>A value tuple with 1 component.</returns>
  public static ValueTuple<T1> Create<T1>(T1 item1);

  /// <summary>Creates a new value tuple with 2 components (a pair).</summary>
  /// <param name="item1">The value of the value tuple's first component.</param>
  /// <param name="item2">The value of the value tuple's second component.</param>
  /// <returns>A value tuple with 2 components.</returns>
  public static ValueTuple<T1,T2> Create<T1,T2>(T1 item1, T2 item2);

  /// <summary>Creates a new value tuple with 3 components (a triple).</summary>
  /// <param name="item1">The value of the value tuple's first component.</param>
  /// <param name="item2">The value of the value tuple's second component.</param>
  /// <param name="item3">The value of the value tuple's third component.</param>
  /// <returns>A value tuple with 3 components.</returns>
  public static ValueTuple<T1,T2,T3> Create<T1,T2,T3>(T1 item1, T2 item2, T3 item3);

  /// <summary>Creates a new value tuple with 4 components (a quadruple).</summary>
  /// <param name="item1">The value of the value tuple's first component.</param>
  /// <param name="item2">The value of the value tuple's second component.</param>
  /// <param name="item3">The value of the value tuple's third component.</param>
  /// <param name="item4">The value of the value tuple's fourth component.</param>
  /// <returns>A value tuple with 4 components.</returns>
  public static ValueTuple<T1,T2,T3,T4> Create<T1,T2,T3,T4>(T1 item1, T2 item2, T3 item3, T4 item4);

  /// <summary>Creates a new value tuple with 5 components (a quintuple).</summary>
  /// <param name="item1">The value of the value tuple's first component.</param>
  /// <param name="item2">The value of the value tuple's second component.</param>
  /// <param name="item3">The value of the value tuple's third component.</param>
  /// <param name="item4">The value of the value tuple's fourth component.</param>
  /// <param name="item5">The value of the value tuple's fifth component.</param>
  /// <returns>A value tuple with 5 components.</returns>
  public static ValueTuple<T1,T2,T3,T4,T5> Create<T1,T2,T3,T4,T5>(T1 item1, T2 item2, T3 item3, T4 item4, T5 item5);

  /// <summary>Creates a new value tuple with 6 components (a sexuple).</summary>
  /// <param name="item1">The value of the value tuple's first component.</param>
  /// <param name="item2">The value of the value tuple's second component.</param>
  /// <param name="item3">The value of the value tuple's third component.</param>
  /// <param name="item4">The value of the value tuple's fourth component.</param>
  /// <param name="item5">The value of the value tuple's fifth component.</param>
  /// <param name="item6">The value of the value tuple's sixth component.</param>
  /// <returns>A value tuple with 6 components.</returns>
  public static ValueTuple<T1,T2,T3,T4,T5,T6> Create<T1,T2,T3,T4,T5,T6>(T1 item1, T2 item2, T3 item3, T4 item4, T5 item5, T6 item6);

  /// <summary>Creates a new value tuple with 7 components (a septuple).</summary>
  /// <param name="item1">The value of the value tuple's first component.</param>
  /// <param name="item2">The value of the value tuple's second component.</param>
  /// <param name="item3">The value of the value tuple's third component.</param>
  /// <param name="item4">The value of the value tuple's fourth component.</param>
  /// <param name="item5">The value of the value tuple's fifth component.</param>
  /// <param name="item6">The value of the value tuple's sixth component.</param>
  /// <param name="item7">The value of the value tuple's seventh component.</param>
  /// <returns>A value tuple with 7 components.</returns>
  public static ValueTuple<T1,T2,T3,T4,T5,T6,T7> Create<T1,T2,T3,T4,T5,T6,T7>(T1 item1, T2 item2, T3 item3, T4 item4, T5 item5, T6 item6, T7 item7);

  /// <summary>Creates a new value tuple with 8 components (an octuple).</summary>
  /// <param name="item1">The value of the value tuple's first component.</param>
  /// <param name="item2">The value of the value tuple's second component.</param>
  /// <param name="item3">The value of the value tuple's third component.</param>
  /// <param name="item4">The value of the value tuple's fourth component.</param>
  /// <param name="item5">The value of the value tuple's fifth component.</param>
  /// <param name="item6">The value of the value tuple's sixth component.</param>
  /// <param name="item7">The value of the value tuple's seventh component.</param>
  /// <param name="item8">The value of the value tuple's eighth component.</param>
  /// <returns>A value tuple with 8 components.</returns>
  public static ValueTuple<T1,T2,T3,T4,T5,T6,T7,ValueTuple<T8>> Create<T1,T2,T3,T4,T5,T6,T7,T8>(T1 item1, T2 item2, T3 item3, T4 item4, T5 item5, T6 item6, T7 item7, T8 item8);

  /// <summary>Returns a value that indicates whether the current `System.ValueTuple` instance is equal to a specified object.</summary>
  /// <param name="obj">The object to compare to the current instance.</param>
  /// <returns>`true` if `obj` is a `System.ValueTuple` instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Determines whether two `System.ValueTuple` instances are equal. This method always returns `true`.</summary>
  /// <param name="other">The value tuple to compare with the current instance.</param>
  /// <returns>This method always returns `true`.</returns>
  public bool Equals(ValueTuple other);

  /// <summary>Returns the hash code for the current `System.ValueTuple` instance.</summary>
  /// <returns>This method always return 0.</returns>
  public int GetHashCode();

  /// <summary>Returns the string representation of this `System.ValueTuple` instance.</summary>
  /// <returns>This method always returns "()".</returns>
  public string ToString();
}
