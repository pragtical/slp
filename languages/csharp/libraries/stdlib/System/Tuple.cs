using System;

/// <summary>Provides static methods for creating tuple objects.</summary>
public class Tuple {

  /// <summary>Creates a new 1-tuple, or singleton.</summary>
  /// <param name="item1">The value of the only component of the tuple.</param>
  /// <returns>A tuple whose value is (`item1`).</returns>
  public static Tuple<T1> Create<T1>(T1 item1);

  /// <summary>Creates a new 2-tuple, or pair.</summary>
  /// <param name="item1">The value of the first component of the tuple.</param>
  /// <param name="item2">The value of the second component of the tuple.</param>
  /// <returns>A 2-tuple whose value is (`item1`, `item2`).</returns>
  public static Tuple<T1,T2> Create<T1,T2>(T1 item1, T2 item2);

  /// <summary>Creates a new 3-tuple, or triple.</summary>
  /// <param name="item1">The value of the first component of the tuple.</param>
  /// <param name="item2">The value of the second component of the tuple.</param>
  /// <param name="item3">The value of the third component of the tuple.</param>
  /// <returns>A 3-tuple whose value is (`item1`, `item2`, `item3`).</returns>
  public static Tuple<T1,T2,T3> Create<T1,T2,T3>(T1 item1, T2 item2, T3 item3);

  /// <summary>Creates a new 4-tuple, or quadruple.</summary>
  /// <param name="item1">The value of the first component of the tuple.</param>
  /// <param name="item2">The value of the second component of the tuple.</param>
  /// <param name="item3">The value of the third component of the tuple.</param>
  /// <param name="item4">The value of the fourth component of the tuple.</param>
  /// <returns>A 4-tuple whose value is (`item1`, `item2`, `item3`, `item4`).</returns>
  public static Tuple<T1,T2,T3,T4> Create<T1,T2,T3,T4>(T1 item1, T2 item2, T3 item3, T4 item4);

  /// <summary>Creates a new 5-tuple, or quintuple.</summary>
  /// <param name="item1">The value of the first component of the tuple.</param>
  /// <param name="item2">The value of the second component of the tuple.</param>
  /// <param name="item3">The value of the third component of the tuple.</param>
  /// <param name="item4">The value of the fourth component of the tuple.</param>
  /// <param name="item5">The value of the fifth component of the tuple.</param>
  /// <returns>A 5-tuple whose value is (`item1`, `item2`, `item3`, `item4`, `item5`).</returns>
  public static Tuple<T1,T2,T3,T4,T5> Create<T1,T2,T3,T4,T5>(T1 item1, T2 item2, T3 item3, T4 item4, T5 item5);

  /// <summary>Creates a new 6-tuple, or sextuple.</summary>
  /// <param name="item1">The value of the first component of the tuple.</param>
  /// <param name="item2">The value of the second component of the tuple.</param>
  /// <param name="item3">The value of the third component of the tuple.</param>
  /// <param name="item4">The value of the fourth component of the tuple.</param>
  /// <param name="item5">The value of the fifth component of the tuple.</param>
  /// <param name="item6">The value of the sixth component of the tuple.</param>
  /// <returns>A 6-tuple whose value is (`item1`, `item2`, `item3`, `item4`, `item5`, `item6`).</returns>
  public static Tuple<T1,T2,T3,T4,T5,T6> Create<T1,T2,T3,T4,T5,T6>(T1 item1, T2 item2, T3 item3, T4 item4, T5 item5, T6 item6);

  /// <summary>Creates a new 7-tuple, or septuple.</summary>
  /// <param name="item1">The value of the first component of the tuple.</param>
  /// <param name="item2">The value of the second component of the tuple.</param>
  /// <param name="item3">The value of the third component of the tuple.</param>
  /// <param name="item4">The value of the fourth component of the tuple.</param>
  /// <param name="item5">The value of the fifth component of the tuple.</param>
  /// <param name="item6">The value of the sixth component of the tuple.</param>
  /// <param name="item7">The value of the seventh component of the tuple.</param>
  /// <returns>A 7-tuple whose value is (`item1`, `item2`, `item3`, `item4`, `item5`, `item6`, `item7`).</returns>
  public static Tuple<T1,T2,T3,T4,T5,T6,T7> Create<T1,T2,T3,T4,T5,T6,T7>(T1 item1, T2 item2, T3 item3, T4 item4, T5 item5, T6 item6, T7 item7);

  /// <summary>Creates a new 8-tuple, or octuple.</summary>
  /// <param name="item1">The value of the first component of the tuple.</param>
  /// <param name="item2">The value of the second component of the tuple.</param>
  /// <param name="item3">The value of the third component of the tuple.</param>
  /// <param name="item4">The value of the fourth component of the tuple.</param>
  /// <param name="item5">The value of the fifth component of the tuple.</param>
  /// <param name="item6">The value of the sixth component of the tuple.</param>
  /// <param name="item7">The value of the seventh component of the tuple.</param>
  /// <param name="item8">The value of the eighth component of the tuple.</param>
  /// <returns>An 8-tuple (octuple) whose value is (`item1`, `item2`, `item3`, `item4`, `item5`, `item6`, `item7`, `item8`).</returns>
  public static Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8>> Create<T1,T2,T3,T4,T5,T6,T7,T8>(T1 item1, T2 item2, T3 item3, T4 item4, T5 item5, T6 item6, T7 item7, T8 item8);
}
