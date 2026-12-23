using System;

/// <summary>Provides extension methods for tuples to interoperate with language support for tuples in C#.</summary>
public class TupleExtensions {

  /// <summary>Deconstructs a tuple with 1 element into a separate variable.</summary>
  /// <param name="value">The 1-element tuple to deconstruct into a separate variable.</param>
  /// <param name="item1">When this method returns, contains the value of the single element.</param>
  public static void Deconstruct<T1>(Tuple<T1> value, out T1 item1);

  /// <summary>Deconstructs a tuple with 10 elements into separate variables.</summary>
  /// <param name="value">The 10-element tuple to deconstruct into 10 separate variables.</param>
  /// <param name="item1">When this method returns, contains the value of the first element.</param>
  /// <param name="item2">When this method returns, contains the value of the second element.</param>
  /// <param name="item3">When this method returns, contains the value of the third element.</param>
  /// <param name="item4">When this method returns, contains the value of the fourth element.</param>
  /// <param name="item5">When this method returns, contains the value of the fifth element.</param>
  /// <param name="item6">When this method returns, contains the value of the sixth element.</param>
  /// <param name="item7">When this method returns, contains the value of the seventh element.</param>
  /// <param name="item8">When this method returns, contains the value of the eighth element, or `value``.Rest.Item1`.</param>
  /// <param name="item9">When this method returns, contains the value of the ninth element, or `value``.Rest.Item2`.</param>
  /// <param name="item10">When this method returns, contains the value of the tenth element, or `value``.Rest.Item3`.</param>
  public static void Deconstruct<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10>(Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10>> value, out T1 item1, out T2 item2, out T3 item3, out T4 item4, out T5 item5, out T6 item6, out T7 item7, out T8 item8, out T9 item9, out T10 item10);

  /// <summary>Deconstructs a tuple with 11 elements into separate variables.</summary>
  /// <param name="value">The 11-element tuple to deconstruct into 11 separate variables.</param>
  /// <param name="item1">When this method returns, contains the value of the first element.</param>
  /// <param name="item2">When this method returns, contains the value of the second element.</param>
  /// <param name="item3">When this method returns, contains the value of the third element.</param>
  /// <param name="item4">When this method returns, contains the value of the fourth element.</param>
  /// <param name="item5">When this method returns, contains the value of the fifth element.</param>
  /// <param name="item6">When this method returns, contains the value of the sixth element.</param>
  /// <param name="item7">When this method returns, contains the value of the seventh element.</param>
  /// <param name="item8">When this method returns, contains the value of the eighth element, or `value``.Rest.Item1`.</param>
  /// <param name="item9">When this method returns, contains the value of the ninth element, or `value``.Rest.Item2`.</param>
  /// <param name="item10">When this method returns, contains the value of the tenth element, or `value``.Rest.Item3`.</param>
  /// <param name="item11">When this method returns, contains the value of the eleventh element, or `value``.Rest.Item4`.</param>
  public static void Deconstruct<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11>(Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11>> value, out T1 item1, out T2 item2, out T3 item3, out T4 item4, out T5 item5, out T6 item6, out T7 item7, out T8 item8, out T9 item9, out T10 item10, out T11 item11);

  /// <summary>Deconstructs a tuple with 12 elements into separate variables.</summary>
  /// <param name="value">The 12-element tuple to deconstruct into 12 separate variables.</param>
  /// <param name="item1">When this method returns, contains the value of the first element.</param>
  /// <param name="item2">When this method returns, contains the value of the second element.</param>
  /// <param name="item3">When this method returns, contains the value of the third element.</param>
  /// <param name="item4">When this method returns, contains the value of the fourth element.</param>
  /// <param name="item5">When this method returns, contains the value of the fifth element.</param>
  /// <param name="item6">When this method returns, contains the value of the sixth element.</param>
  /// <param name="item7">When this method returns, contains the value of the seventh element.</param>
  /// <param name="item8">When this method returns, contains the value of the eighth element, or `value``.Rest.Item1`.</param>
  /// <param name="item9">When this method returns, contains the value of the ninth element, or `value``.Rest.Item2`.</param>
  /// <param name="item10">When this method returns, contains the value of the tenth element, or `value``.Rest.Item3`.</param>
  /// <param name="item11">When this method returns, contains the value of the eleventh element, or `value``.Rest.Item4`.</param>
  /// <param name="item12">When this method returns, contains the value of the twelfth element, or `value``.Rest.Item5`.</param>
  public static void Deconstruct<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11,T12>(Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11,T12>> value, out T1 item1, out T2 item2, out T3 item3, out T4 item4, out T5 item5, out T6 item6, out T7 item7, out T8 item8, out T9 item9, out T10 item10, out T11 item11, out T12 item12);

  /// <summary>Deconstructs a tuple with 13 elements into separate variables.</summary>
  /// <param name="value">The 13-element tuple to deconstruct into 13 separate variables.</param>
  /// <param name="item1">When this method returns, contains the value of the first element.</param>
  /// <param name="item2">When this method returns, contains the value of the second element.</param>
  /// <param name="item3">When this method returns, contains the value of the third element.</param>
  /// <param name="item4">When this method returns, contains the value of the fourth element.</param>
  /// <param name="item5">When this method returns, contains the value of the fifth element.</param>
  /// <param name="item6">When this method returns, contains the value of the sixth element.</param>
  /// <param name="item7">When this method returns, contains the value of the seventh element.</param>
  /// <param name="item8">When this method returns, contains the value of the eighth element, or `value``.Rest.Item1`.</param>
  /// <param name="item9">When this method returns, contains the value of the ninth element, or `value``.Rest.Item2`.</param>
  /// <param name="item10">When this method returns, contains the value of the tenth element, or `value``.Rest.Item3`.</param>
  /// <param name="item11">When this method returns, contains the value of the eleventh element, or `value``.Rest.Item4`.</param>
  /// <param name="item12">When this method returns, contains the value of the twelfth element, or `value``.Rest.Item5`.</param>
  /// <param name="item13">When this method returns, contains the value of the thirteenth element, or `value``.Rest.Item6`.</param>
  public static void Deconstruct<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11,T12,T13>(Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11,T12,T13>> value, out T1 item1, out T2 item2, out T3 item3, out T4 item4, out T5 item5, out T6 item6, out T7 item7, out T8 item8, out T9 item9, out T10 item10, out T11 item11, out T12 item12, out T13 item13);

  /// <summary>Deconstructs a tuple with 14 elements into separate variables.</summary>
  /// <param name="value">The 14-element tuple to deconstruct into 14 separate variables.</param>
  /// <param name="item1">When this method returns, contains the value of the first element.</param>
  /// <param name="item2">When this method returns, contains the value of the second element.</param>
  /// <param name="item3">When this method returns, contains the value of the third element.</param>
  /// <param name="item4">When this method returns, contains the value of the fourth element.</param>
  /// <param name="item5">When this method returns, contains the value of the fifth element.</param>
  /// <param name="item6">When this method returns, contains the value of the sixth element.</param>
  /// <param name="item7">When this method returns, contains the value of the seventh element.</param>
  /// <param name="item8">When this method returns, contains the value of the eighth element, or `value``.Rest.Item1`.</param>
  /// <param name="item9">When this method returns, contains the value of the ninth element, or `value``.Rest.Item2`.</param>
  /// <param name="item10">When this method returns, contains the value of the tenth element, or `value``.Rest.Item3`.</param>
  /// <param name="item11">When this method returns, contains the value of the eleventh element, or `value``.Rest.Item4`.</param>
  /// <param name="item12">When this method returns, contains the value of the twelfth element, or `value``.Rest.Item5`.</param>
  /// <param name="item13">When this method returns, contains the value of the thirteenth element, or `value``.Rest.Item6`.</param>
  /// <param name="item14">When this method returns, contains the value of the fourteenth element, or `value``.Rest.Item7`.</param>
  public static void Deconstruct<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11,T12,T13,T14>(Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11,T12,T13,T14>> value, out T1 item1, out T2 item2, out T3 item3, out T4 item4, out T5 item5, out T6 item6, out T7 item7, out T8 item8, out T9 item9, out T10 item10, out T11 item11, out T12 item12, out T13 item13, out T14 item14);

  /// <summary>Deconstructs a tuple with 15 elements into separate variables.</summary>
  /// <param name="value">The 15-element tuple to deconstruct into 15 separate variables.</param>
  /// <param name="item1">When this method returns, contains the value of the first element.</param>
  /// <param name="item2">When this method returns, contains the value of the second element.</param>
  /// <param name="item3">When this method returns, contains the value of the third element.</param>
  /// <param name="item4">When this method returns, contains the value of the fourth element.</param>
  /// <param name="item5">When this method returns, contains the value of the fifth element.</param>
  /// <param name="item6">When this method returns, contains the value of the sixth element.</param>
  /// <param name="item7">When this method returns, contains the value of the seventh element.</param>
  /// <param name="item8">When this method returns, contains the value of the eighth element, or `value``.Rest.Item1`.</param>
  /// <param name="item9">When this method returns, contains the value of the ninth element, or `value``.Rest.Item2`.</param>
  /// <param name="item10">When this method returns, contains the value of the tenth element, or `value``.Rest.Item3`.</param>
  /// <param name="item11">When this method returns, contains the value of the eleventh element, or `value``.Rest.Item4`.</param>
  /// <param name="item12">When this method returns, contains the value of the twelfth element, or `value``.Rest.Item5`.</param>
  /// <param name="item13">When this method returns, contains the value of the thirteenth element, or `value``.Rest.Item6`.</param>
  /// <param name="item14">When this method returns, contains the value of the fourteenth element, or `value``.Rest.Item7`.</param>
  /// <param name="item15">When this method returns, contains the value of the fifteenth element, or `value``.Rest.Rest.Item1`.</param>
  public static void Deconstruct<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11,T12,T13,T14,T15>(Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11,T12,T13,T14,Tuple<T15>>> value, out T1 item1, out T2 item2, out T3 item3, out T4 item4, out T5 item5, out T6 item6, out T7 item7, out T8 item8, out T9 item9, out T10 item10, out T11 item11, out T12 item12, out T13 item13, out T14 item14, out T15 item15);

  /// <summary>Deconstructs a tuple with 16 elements into separate variables.</summary>
  /// <param name="value">The 16-element tuple to deconstruct into 16 separate variables.</param>
  /// <param name="item1">When this method returns, contains the value of the first element.</param>
  /// <param name="item2">When this method returns, contains the value of the second element.</param>
  /// <param name="item3">When this method returns, contains the value of the third element.</param>
  /// <param name="item4">When this method returns, contains the value of the fourth element.</param>
  /// <param name="item5">When this method returns, contains the value of the fifth element.</param>
  /// <param name="item6">When this method returns, contains the value of the sixth element.</param>
  /// <param name="item7">When this method returns, contains the value of the seventh element.</param>
  /// <param name="item8">When this method returns, contains the value of the eighth element, or `value``.Rest.Item1`.</param>
  /// <param name="item9">When this method returns, contains the value of the ninth element, or `value``.Rest.Item2`.</param>
  /// <param name="item10">When this method returns, contains the value of the tenth element, or `value``.Rest.Item3`.</param>
  /// <param name="item11">When this method returns, contains the value of the eleventh element, or `value``.Rest.Item4`.</param>
  /// <param name="item12">When this method returns, contains the value of the twelfth element, or `value``.Rest.Item5`.</param>
  /// <param name="item13">When this method returns, contains the value of the thirteenth element, or `value``.Rest.Item6`.</param>
  /// <param name="item14">When this method returns, contains the value of the fourteenth element, or `value``.Rest.Item7`.</param>
  /// <param name="item15">When this method returns, contains the value of the fifteenth element, or `value``.Rest.Rest.Item1`.</param>
  /// <param name="item16">When this method returns, contains the value of the sixteenth element, or `value``.Rest.Rest.Item2`.</param>
  public static void Deconstruct<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11,T12,T13,T14,T15,T16>(Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11,T12,T13,T14,Tuple<T15,T16>>> value, out T1 item1, out T2 item2, out T3 item3, out T4 item4, out T5 item5, out T6 item6, out T7 item7, out T8 item8, out T9 item9, out T10 item10, out T11 item11, out T12 item12, out T13 item13, out T14 item14, out T15 item15, out T16 item16);

  /// <summary>Deconstructs a tuple with 17 elements into separate variables.</summary>
  /// <param name="value">The 17-element tuple to deconstruct into 17 separate variables.</param>
  /// <param name="item1">When this method returns, contains the value of the first element.</param>
  /// <param name="item2">When this method returns, contains the value of the second element.</param>
  /// <param name="item3">When this method returns, contains the value of the third element.</param>
  /// <param name="item4">When this method returns, contains the value of the fourth element.</param>
  /// <param name="item5">When this method returns, contains the value of the fifth element.</param>
  /// <param name="item6">When this method returns, contains the value of the sixth element.</param>
  /// <param name="item7">When this method returns, contains the value of the seventh element.</param>
  /// <param name="item8">When this method returns, contains the value of the eighth element, or `value``.Rest.Item1`.</param>
  /// <param name="item9">When this method returns, contains the value of the ninth element, or `value``.Rest.Item2`.</param>
  /// <param name="item10">When this method returns, contains the value of the tenth element, or `value``.Rest.Item3`.</param>
  /// <param name="item11">When this method returns, contains the value of the eleventh element, or `value``.Rest.Item4`.</param>
  /// <param name="item12">When this method returns, contains the value of the twelfth element, or `value``.Rest.Item5`.</param>
  /// <param name="item13">When this method returns, contains the value of the thirteenth element, or `value``.Rest.Item6`.</param>
  /// <param name="item14">When this method returns, contains the value of the fourteenth element, or `value``.Rest.Item7`.</param>
  /// <param name="item15">When this method returns, contains the value of the fifteenth element, or `value``.Rest.Rest.Item1`.</param>
  /// <param name="item16">When this method returns, contains the value of the sixteenth element, or `value``.Rest.Rest.Item2`.</param>
  /// <param name="item17">When this method returns, contains the value of the seventeenth element, or `value``.Rest.Rest.Item3`.</param>
  public static void Deconstruct<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11,T12,T13,T14,T15,T16,T17>(Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11,T12,T13,T14,Tuple<T15,T16,T17>>> value, out T1 item1, out T2 item2, out T3 item3, out T4 item4, out T5 item5, out T6 item6, out T7 item7, out T8 item8, out T9 item9, out T10 item10, out T11 item11, out T12 item12, out T13 item13, out T14 item14, out T15 item15, out T16 item16, out T17 item17);

  /// <summary>Deconstructs a tuple with 18 elements into separate variables.</summary>
  /// <param name="value">The 18-element tuple to deconstruct into 18 separate variables.</param>
  /// <param name="item1">When this method returns, contains the value of the first element.</param>
  /// <param name="item2">When this method returns, contains the value of the second element.</param>
  /// <param name="item3">When this method returns, contains the value of the third element.</param>
  /// <param name="item4">When this method returns, contains the value of the fourth element.</param>
  /// <param name="item5">When this method returns, contains the value of the fifth element.</param>
  /// <param name="item6">When this method returns, contains the value of the sixth element.</param>
  /// <param name="item7">When this method returns, contains the value of the seventh element.</param>
  /// <param name="item8">When this method returns, contains the value of the eighth element, or `value``.Rest.Item1`.</param>
  /// <param name="item9">When this method returns, contains the value of the ninth element, or `value``.Rest.Item2`.</param>
  /// <param name="item10">When this method returns, contains the value of the tenth element, or `value``.Rest.Item3`.</param>
  /// <param name="item11">When this method returns, contains the value of the eleventh element, or `value``.Rest.Item4`.</param>
  /// <param name="item12">When this method returns, contains the value of the twelfth element, or `value``.Rest.Item5`.</param>
  /// <param name="item13">When this method returns, contains the value of the thirteenth element, or `value``.Rest.Item6`.</param>
  /// <param name="item14">When this method returns, contains the value of the fourteenth element, or `value``.Rest.Item7`.</param>
  /// <param name="item15">When this method returns, contains the value of the fifteenth element, or `value``.Rest.Rest.Item1`.</param>
  /// <param name="item16">When this method returns, contains the value of the sixteenth element, or `value``.Rest.Rest.Item2`.</param>
  /// <param name="item17">When this method returns, contains the value of the seventeenth element, or `value``.Rest.Rest.Item3`.</param>
  /// <param name="item18">When this method returns, contains the value of the eighteenth element, or `value``.Rest.Rest.Item4`.</param>
  public static void Deconstruct<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11,T12,T13,T14,T15,T16,T17,T18>(Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11,T12,T13,T14,Tuple<T15,T16,T17,T18>>> value, out T1 item1, out T2 item2, out T3 item3, out T4 item4, out T5 item5, out T6 item6, out T7 item7, out T8 item8, out T9 item9, out T10 item10, out T11 item11, out T12 item12, out T13 item13, out T14 item14, out T15 item15, out T16 item16, out T17 item17, out T18 item18);

  /// <summary>Deconstructs a tuple with 19 elements into separate variables.</summary>
  /// <param name="value">The 19-element tuple to deconstruct into 19 separate variables.</param>
  /// <param name="item1">When this method returns, contains the value of the first element.</param>
  /// <param name="item2">When this method returns, contains the value of the second element.</param>
  /// <param name="item3">When this method returns, contains the value of the third element.</param>
  /// <param name="item4">When this method returns, contains the value of the fourth element.</param>
  /// <param name="item5">When this method returns, contains the value of the fifth element.</param>
  /// <param name="item6">When this method returns, contains the value of the sixth element.</param>
  /// <param name="item7">When this method returns, contains the value of the seventh element.</param>
  /// <param name="item8">When this method returns, contains the value of the eighth element, or `value``.Rest.Item1`.</param>
  /// <param name="item9">When this method returns, contains the value of the ninth element, or `value``.Rest.Item2`.</param>
  /// <param name="item10">When this method returns, contains the value of the tenth element, or `value``.Rest.Item3`.</param>
  /// <param name="item11">When this method returns, contains the value of the eleventh element, or `value``.Rest.Item4`.</param>
  /// <param name="item12">When this method returns, contains the value of the twelfth element, or `value``.Rest.Item5`.</param>
  /// <param name="item13">When this method returns, contains the value of the thirteenth element, or `value``.Rest.Item6`.</param>
  /// <param name="item14">When this method returns, contains the value of the fourteenth element, or `value``.Rest.Item7`.</param>
  /// <param name="item15">When this method returns, contains the value of the fifteenth element, or `value``.Rest.Rest.Item1`.</param>
  /// <param name="item16">When this method returns, contains the value of the sixteenth element, or `value``.Rest.Rest.Item2`.</param>
  /// <param name="item17">When this method returns, contains the value of the seventeenth element, or `value``.Rest.Rest.Item3`.</param>
  /// <param name="item18">When this method returns, contains the value of the eighteenth element, or `value``.Rest.Rest.Item4`.</param>
  /// <param name="item19">When this method returns, contains the value of the nineteenth element, or `value``.Rest.Rest.Item5`.</param>
  public static void Deconstruct<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11,T12,T13,T14,T15,T16,T17,T18,T19>(Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11,T12,T13,T14,Tuple<T15,T16,T17,T18,T19>>> value, out T1 item1, out T2 item2, out T3 item3, out T4 item4, out T5 item5, out T6 item6, out T7 item7, out T8 item8, out T9 item9, out T10 item10, out T11 item11, out T12 item12, out T13 item13, out T14 item14, out T15 item15, out T16 item16, out T17 item17, out T18 item18, out T19 item19);

  /// <summary>Deconstructs a tuple with 2 elements into separate variables.</summary>
  /// <param name="value">The 2-element tuple to deconstruct into 2 separate variables.</param>
  /// <param name="item1">When this method returns, contains the value of the first element.</param>
  /// <param name="item2">When this method returns, contains the value of the second element.</param>
  public static void Deconstruct<T1,T2>(Tuple<T1,T2> value, out T1 item1, out T2 item2);

  /// <summary>Deconstructs a tuple with 20 elements into separate variables.</summary>
  /// <param name="value">The 20-element tuple to deconstruct into 20 separate variables.</param>
  /// <param name="item1">When this method returns, contains the value of the first element.</param>
  /// <param name="item2">When this method returns, contains the value of the second element.</param>
  /// <param name="item3">When this method returns, contains the value of the third element.</param>
  /// <param name="item4">When this method returns, contains the value of the fourth element.</param>
  /// <param name="item5">When this method returns, contains the value of the fifth element.</param>
  /// <param name="item6">When this method returns, contains the value of the sixth element.</param>
  /// <param name="item7">When this method returns, contains the value of the seventh element.</param>
  /// <param name="item8">When this method returns, contains the value of the eighth element, or `value``.Rest.Item1`.</param>
  /// <param name="item9">When this method returns, contains the value of the ninth element, or `value``.Rest.Item2`.</param>
  /// <param name="item10">When this method returns, contains the value of the tenth element, or `value``.Rest.Item3`.</param>
  /// <param name="item11">When this method returns, contains the value of the eleventh element, or `value``.Rest.Item4`.</param>
  /// <param name="item12">When this method returns, contains the value of the twelfth element, or `value``.Rest.Item5`.</param>
  /// <param name="item13">When this method returns, contains the value of the thirteenth element, or `value``.Rest.Item6`.</param>
  /// <param name="item14">When this method returns, contains the value of the fourteenth element, or `value``.Rest.Item7`.</param>
  /// <param name="item15">When this method returns, contains the value of the fifteenth element, or `value``.Rest.Rest.Item1`.</param>
  /// <param name="item16">When this method returns, contains the value of the sixteenth element, or `value``.Rest.Rest.Item2`.</param>
  /// <param name="item17">When this method returns, contains the value of the seventeenth element, or `value``.Rest.Rest.Item3`.</param>
  /// <param name="item18">When this method returns, contains the value of the eighteenth element, or `value``.Rest.Rest.Item4`.</param>
  /// <param name="item19">When this method returns, contains the value of the nineteenth element, or `value``.Rest.Rest.Item5`.</param>
  /// <param name="item20">When this method returns, contains the value of the twentieth element, or `value``.Rest.Rest.Item6`.</param>
  public static void Deconstruct<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11,T12,T13,T14,T15,T16,T17,T18,T19,T20>(Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11,T12,T13,T14,Tuple<T15,T16,T17,T18,T19,T20>>> value, out T1 item1, out T2 item2, out T3 item3, out T4 item4, out T5 item5, out T6 item6, out T7 item7, out T8 item8, out T9 item9, out T10 item10, out T11 item11, out T12 item12, out T13 item13, out T14 item14, out T15 item15, out T16 item16, out T17 item17, out T18 item18, out T19 item19, out T20 item20);

  /// <summary>Deconstructs a tuple with 21 elements into separate variables.</summary>
  /// <param name="value">The 21-element tuple to deconstruct into 21 separate variables.</param>
  /// <param name="item1">When this method returns, contains the value of the first element.</param>
  /// <param name="item2">When this method returns, contains the value of the second element.</param>
  /// <param name="item3">When this method returns, contains the value of the third element.</param>
  /// <param name="item4">When this method returns, contains the value of the fourth element.</param>
  /// <param name="item5">When this method returns, contains the value of the fifth element.</param>
  /// <param name="item6">When this method returns, contains the value of the sixth element.</param>
  /// <param name="item7">When this method returns, contains the value of the seventh element.</param>
  /// <param name="item8">When this method returns, contains the value of the eighth element, or `value``.Rest.Item1`.</param>
  /// <param name="item9">When this method returns, contains the value of the ninth element, or `value``.Rest.Item2`.</param>
  /// <param name="item10">When this method returns, contains the value of the tenth element, or `value``.Rest.Item3`.</param>
  /// <param name="item11">When this method returns, contains the value of the eleventh element, or `value``.Rest.Item4`.</param>
  /// <param name="item12">When this method returns, contains the value of the twelfth element, or `value``.Rest.Item5`.</param>
  /// <param name="item13">When this method returns, contains the value of the thirteenth element, or `value``.Rest.Item6`.</param>
  /// <param name="item14">When this method returns, contains the value of the fourteenth element, or `value``.Rest.Item7`.</param>
  /// <param name="item15">When this method returns, contains the value of the fifteenth element, or `value``.Rest.Rest.Item1`.</param>
  /// <param name="item16">When this method returns, contains the value of the sixteenth element, or `value``.Rest.Rest.Item2`.</param>
  /// <param name="item17">When this method returns, contains the value of the seventeenth element, or `value``.Rest.Rest.Item3`.</param>
  /// <param name="item18">When this method returns, contains the value of the eighteenth element, or `value``.Rest.Rest.Item4`.</param>
  /// <param name="item19">When this method returns, contains the value of the nineteenth element, or `value``.Rest.Rest.Item5`.</param>
  /// <param name="item20">When this method returns, contains the value of the twentieth element, or `value``.Rest.Rest.Item6`.</param>
  /// <param name="item21">When this method returns, contains the value of the twenty-first element, or `value``.Rest.Rest.Item7`.</param>
  public static void Deconstruct<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11,T12,T13,T14,T15,T16,T17,T18,T19,T20,T21>(Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11,T12,T13,T14,Tuple<T15,T16,T17,T18,T19,T20,T21>>> value, out T1 item1, out T2 item2, out T3 item3, out T4 item4, out T5 item5, out T6 item6, out T7 item7, out T8 item8, out T9 item9, out T10 item10, out T11 item11, out T12 item12, out T13 item13, out T14 item14, out T15 item15, out T16 item16, out T17 item17, out T18 item18, out T19 item19, out T20 item20, out T21 item21);

  /// <summary>Deconstructs a tuple with 3 elements into separate variables.</summary>
  /// <param name="value">The 3-element tuple to deconstruct into 3 separate variables.</param>
  /// <param name="item1">When this method returns, contains the value of the first element.</param>
  /// <param name="item2">When this method returns, contains the value of the second element.</param>
  /// <param name="item3">When this method returns, contains the value of the third element.</param>
  public static void Deconstruct<T1,T2,T3>(Tuple<T1,T2,T3> value, out T1 item1, out T2 item2, out T3 item3);

  /// <summary>Deconstructs a tuple with 4 elements into separate variables.</summary>
  /// <param name="value">The 4-element tuple to deconstruct into 4 separate variables.</param>
  /// <param name="item1">When this method returns, contains the value of the first element.</param>
  /// <param name="item2">When this method returns, contains the value of the second element.</param>
  /// <param name="item3">When this method returns, contains the value of the third element.</param>
  /// <param name="item4">When this method returns, contains the value of the fourth element.</param>
  public static void Deconstruct<T1,T2,T3,T4>(Tuple<T1,T2,T3,T4> value, out T1 item1, out T2 item2, out T3 item3, out T4 item4);

  /// <summary>Deconstructs a tuple with 5 elements into separate variables.</summary>
  /// <param name="value">The 5-element tuple to deconstruct into 5 separate variables.</param>
  /// <param name="item1">When this method returns, contains the value of the first element.</param>
  /// <param name="item2">When this method returns, contains the value of the second element.</param>
  /// <param name="item3">When this method returns, contains the value of the third element.</param>
  /// <param name="item4">When this method returns, contains the value of the fourth element.</param>
  /// <param name="item5">When this method returns, contains the value of the fifth element.</param>
  public static void Deconstruct<T1,T2,T3,T4,T5>(Tuple<T1,T2,T3,T4,T5> value, out T1 item1, out T2 item2, out T3 item3, out T4 item4, out T5 item5);

  /// <summary>Deconstructs a tuple with 6 elements into separate variables.</summary>
  /// <param name="value">The 6-element tuple to deconstruct into 6 separate variables.</param>
  /// <param name="item1">When this method returns, contains the value of the first element.</param>
  /// <param name="item2">When this method returns, contains the value of the second element.</param>
  /// <param name="item3">When this method returns, contains the value of the third element.</param>
  /// <param name="item4">When this method returns, contains the value of the fourth element.</param>
  /// <param name="item5">When this method returns, contains the value of the fifth element.</param>
  /// <param name="item6">When this method returns, contains the value of the sixth element.</param>
  public static void Deconstruct<T1,T2,T3,T4,T5,T6>(Tuple<T1,T2,T3,T4,T5,T6> value, out T1 item1, out T2 item2, out T3 item3, out T4 item4, out T5 item5, out T6 item6);

  /// <summary>Deconstructs a tuple with 7 elements into separate variables.</summary>
  /// <param name="value">The 7-element tuple to deconstruct into 7 separate variables.</param>
  /// <param name="item1">When this method returns, contains the value of the first element.</param>
  /// <param name="item2">When this method returns, contains the value of the second element.</param>
  /// <param name="item3">When this method returns, contains the value of the third element.</param>
  /// <param name="item4">When this method returns, contains the value of the fourth element.</param>
  /// <param name="item5">When this method returns, contains the value of the fifth element.</param>
  /// <param name="item6">When this method returns, contains the value of the sixth element.</param>
  /// <param name="item7">When this method returns, contains the value of the seventh element.</param>
  public static void Deconstruct<T1,T2,T3,T4,T5,T6,T7>(Tuple<T1,T2,T3,T4,T5,T6,T7> value, out T1 item1, out T2 item2, out T3 item3, out T4 item4, out T5 item5, out T6 item6, out T7 item7);

  /// <summary>Deconstructs a tuple with 8 elements into separate variables.</summary>
  /// <param name="value">The 8-element tuple to deconstruct into 8 separate variables.</param>
  /// <param name="item1">When this method returns, contains the value of the first element.</param>
  /// <param name="item2">When this method returns, contains the value of the second element.</param>
  /// <param name="item3">When this method returns, contains the value of the third element.</param>
  /// <param name="item4">When this method returns, contains the value of the fourth element.</param>
  /// <param name="item5">When this method returns, contains the value of the fifth element.</param>
  /// <param name="item6">When this method returns, contains the value of the sixth element.</param>
  /// <param name="item7">When this method returns, contains the value of the seventh element.</param>
  /// <param name="item8">When this method returns, contains the value of the eighth element, or `value``.Rest.Item1`.</param>
  public static void Deconstruct<T1,T2,T3,T4,T5,T6,T7,T8>(Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8>> value, out T1 item1, out T2 item2, out T3 item3, out T4 item4, out T5 item5, out T6 item6, out T7 item7, out T8 item8);

  /// <summary>Deconstructs a tuple with 9 elements into separate variables.</summary>
  /// <param name="value">The 9-element tuple to deconstruct into 9 separate variables.</param>
  /// <param name="item1">When this method returns, contains the value of the first element.</param>
  /// <param name="item2">When this method returns, contains the value of the second element.</param>
  /// <param name="item3">When this method returns, contains the value of the third element.</param>
  /// <param name="item4">When this method returns, contains the value of the fourth element.</param>
  /// <param name="item5">When this method returns, contains the value of the fifth element.</param>
  /// <param name="item6">When this method returns, contains the value of the sixth element.</param>
  /// <param name="item7">When this method returns, contains the value of the seventh element.</param>
  /// <param name="item8">When this method returns, contains the value of the eighth element, or `value``.Rest.Item1`.</param>
  /// <param name="item9">When this method returns, contains the value of the ninth element, or `value``.Rest.Item2`.</param>
  public static void Deconstruct<T1,T2,T3,T4,T5,T6,T7,T8,T9>(Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9>> value, out T1 item1, out T2 item2, out T3 item3, out T4 item4, out T5 item5, out T6 item6, out T7 item7, out T8 item8, out T9 item9);

  /// <summary>Converts an instance of the `ValueTuple` structure to an instance of the `Tuple` class.</summary>
  /// <param name="value">The value tuple instance to convert to a tuple.</param>
  /// <returns>The converted tuple.</returns>
  public static Tuple<T1> ToTuple<T1>(ValueTuple<T1> value);

  /// <summary>Converts an instance of the `ValueTuple` structure to an instance of the `Tuple` class.</summary>
  /// <param name="value">The value tuple instance to convert to a tuple.</param>
  /// <returns>The converted tuple.</returns>
  public static Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10>> ToTuple<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10>(ValueTuple<T1,T2,T3,T4,T5,T6,T7,ValueTuple<T8,T9,T10>> value);

  /// <summary>Converts an instance of the `ValueTuple` structure to an instance of the `Tuple` class.</summary>
  /// <param name="value">The value tuple instance to convert to a tuple.</param>
  /// <returns>The converted tuple.</returns>
  public static Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11>> ToTuple<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11>(ValueTuple<T1,T2,T3,T4,T5,T6,T7,ValueTuple<T8,T9,T10,T11>> value);

  /// <summary>Converts an instance of the `ValueTuple` structure to an instance of the `Tuple` class.</summary>
  /// <param name="value">The value tuple instance to convert to a tuple.</param>
  /// <returns>The converted tuple.</returns>
  public static Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11,T12>> ToTuple<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11,T12>(ValueTuple<T1,T2,T3,T4,T5,T6,T7,ValueTuple<T8,T9,T10,T11,T12>> value);

  /// <summary>Converts an instance of the `ValueTuple` structure to an instance of the `Tuple` class.</summary>
  /// <param name="value">The value tuple instance to convert to a tuple.</param>
  /// <returns>The converted tuple.</returns>
  public static Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11,T12,T13>> ToTuple<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11,T12,T13>(ValueTuple<T1,T2,T3,T4,T5,T6,T7,ValueTuple<T8,T9,T10,T11,T12,T13>> value);

  /// <summary>Converts an instance of the `ValueTuple` structure to an instance of the `Tuple` class.</summary>
  /// <param name="value">The value tuple instance to convert to a tuple.</param>
  /// <returns>The converted tuple.</returns>
  public static Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11,T12,T13,T14>> ToTuple<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11,T12,T13,T14>(ValueTuple<T1,T2,T3,T4,T5,T6,T7,ValueTuple<T8,T9,T10,T11,T12,T13,T14>> value);

  /// <summary>Converts an instance of the `ValueTuple` structure to an instance of the `Tuple` class.</summary>
  /// <param name="value">The value tuple instance to convert to a tuple.</param>
  /// <returns>The converted tuple.</returns>
  public static Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11,T12,T13,T14,Tuple<T15>>> ToTuple<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11,T12,T13,T14,T15>(ValueTuple<T1,T2,T3,T4,T5,T6,T7,ValueTuple<T8,T9,T10,T11,T12,T13,T14,ValueTuple<T15>>> value);

  /// <summary>Converts an instance of the `ValueTuple` structure to an instance of the `Tuple` class.</summary>
  /// <param name="value">The value tuple instance to convert to a tuple.</param>
  /// <returns>The converted tuple.</returns>
  public static Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11,T12,T13,T14,Tuple<T15,T16>>> ToTuple<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11,T12,T13,T14,T15,T16>(ValueTuple<T1,T2,T3,T4,T5,T6,T7,ValueTuple<T8,T9,T10,T11,T12,T13,T14,ValueTuple<T15,T16>>> value);

  /// <summary>Converts an instance of the `ValueTuple` structure to an instance of the `Tuple` class.</summary>
  /// <param name="value">The value tuple instance to convert to a tuple.</param>
  /// <returns>The converted tuple.</returns>
  public static Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11,T12,T13,T14,Tuple<T15,T16,T17>>> ToTuple<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11,T12,T13,T14,T15,T16,T17>(ValueTuple<T1,T2,T3,T4,T5,T6,T7,ValueTuple<T8,T9,T10,T11,T12,T13,T14,ValueTuple<T15,T16,T17>>> value);

  /// <summary>Converts an instance of the `ValueTuple` structure to an instance of the `Tuple` class.</summary>
  /// <param name="value">The value tuple instance to convert to a tuple.</param>
  /// <returns>The converted tuple.</returns>
  public static Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11,T12,T13,T14,Tuple<T15,T16,T17,T18>>> ToTuple<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11,T12,T13,T14,T15,T16,T17,T18>(ValueTuple<T1,T2,T3,T4,T5,T6,T7,ValueTuple<T8,T9,T10,T11,T12,T13,T14,ValueTuple<T15,T16,T17,T18>>> value);

  /// <summary>Converts an instance of the `ValueTuple` structure to an instance of the `Tuple` class.</summary>
  /// <param name="value">The value tuple instance to convert to a tuple.</param>
  /// <returns>The converted tuple.</returns>
  public static Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11,T12,T13,T14,Tuple<T15,T16,T17,T18,T19>>> ToTuple<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11,T12,T13,T14,T15,T16,T17,T18,T19>(ValueTuple<T1,T2,T3,T4,T5,T6,T7,ValueTuple<T8,T9,T10,T11,T12,T13,T14,ValueTuple<T15,T16,T17,T18,T19>>> value);

  /// <summary>Converts an instance of the `ValueTuple` structure to an instance of the `Tuple` class.</summary>
  /// <param name="value">The value tuple instance to convert to a tuple.</param>
  /// <returns>The converted tuple.</returns>
  public static Tuple<T1,T2> ToTuple<T1,T2>(ValueTuple<T1,T2> value);

  /// <summary>Converts an instance of the `ValueTuple` structure to an instance of the `Tuple` class.</summary>
  /// <param name="value">The value tuple instance to convert to a tuple.</param>
  /// <returns>The converted tuple.</returns>
  public static Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11,T12,T13,T14,Tuple<T15,T16,T17,T18,T19,T20>>> ToTuple<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11,T12,T13,T14,T15,T16,T17,T18,T19,T20>(ValueTuple<T1,T2,T3,T4,T5,T6,T7,ValueTuple<T8,T9,T10,T11,T12,T13,T14,ValueTuple<T15,T16,T17,T18,T19,T20>>> value);

  /// <summary>Converts an instance of the `ValueTuple` structure to an instance of the `Tuple` class.</summary>
  /// <param name="value">The value tuple instance to convert to a tuple.</param>
  /// <returns>The converted tuple.</returns>
  public static Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11,T12,T13,T14,Tuple<T15,T16,T17,T18,T19,T20,T21>>> ToTuple<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11,T12,T13,T14,T15,T16,T17,T18,T19,T20,T21>(ValueTuple<T1,T2,T3,T4,T5,T6,T7,ValueTuple<T8,T9,T10,T11,T12,T13,T14,ValueTuple<T15,T16,T17,T18,T19,T20,T21>>> value);

  /// <summary>Converts an instance of the `ValueTuple` structure to an instance of the `Tuple` class.</summary>
  /// <param name="value">The value tuple instance to convert to a tuple.</param>
  /// <returns>The converted tuple.</returns>
  public static Tuple<T1,T2,T3> ToTuple<T1,T2,T3>(ValueTuple<T1,T2,T3> value);

  /// <summary>Converts an instance of the `ValueTuple` structure to an instance of the `Tuple` class.</summary>
  /// <param name="value">The value tuple instance to convert to a tuple.</param>
  /// <returns>The converted tuple.</returns>
  public static Tuple<T1,T2,T3,T4> ToTuple<T1,T2,T3,T4>(ValueTuple<T1,T2,T3,T4> value);

  /// <summary>Converts an instance of the `ValueTuple` structure to an instance of the `Tuple` class.</summary>
  /// <param name="value">The value tuple instance to convert to a tuple.</param>
  /// <returns>The converted tuple.</returns>
  public static Tuple<T1,T2,T3,T4,T5> ToTuple<T1,T2,T3,T4,T5>(ValueTuple<T1,T2,T3,T4,T5> value);

  /// <summary>Converts an instance of the `ValueTuple` structure to an instance of the `Tuple` class.</summary>
  /// <param name="value">The value tuple instance to convert to a tuple.</param>
  /// <returns>The converted tuple.</returns>
  public static Tuple<T1,T2,T3,T4,T5,T6> ToTuple<T1,T2,T3,T4,T5,T6>(ValueTuple<T1,T2,T3,T4,T5,T6> value);

  /// <summary>Converts an instance of the `ValueTuple` structure to an instance of the `Tuple` class.</summary>
  /// <param name="value">The value tuple instance to convert to a tuple.</param>
  /// <returns>The converted tuple.</returns>
  public static Tuple<T1,T2,T3,T4,T5,T6,T7> ToTuple<T1,T2,T3,T4,T5,T6,T7>(ValueTuple<T1,T2,T3,T4,T5,T6,T7> value);

  /// <summary>Converts an instance of the `ValueTuple` structure to an instance of the `Tuple` class.</summary>
  /// <param name="value">The value tuple instance to convert to a tuple.</param>
  /// <returns>The converted tuple.</returns>
  public static Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8>> ToTuple<T1,T2,T3,T4,T5,T6,T7,T8>(ValueTuple<T1,T2,T3,T4,T5,T6,T7,ValueTuple<T8>> value);

  /// <summary>Converts an instance of the `ValueTuple` structure to an instance of the `Tuple` class.</summary>
  /// <param name="value">The value tuple instance to convert to a tuple.</param>
  /// <returns>The converted tuple.</returns>
  public static Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9>> ToTuple<T1,T2,T3,T4,T5,T6,T7,T8,T9>(ValueTuple<T1,T2,T3,T4,T5,T6,T7,ValueTuple<T8,T9>> value);

  /// <summary>Converts an instance of the `Tuple` class to an instance of the `ValueTuple` structure.</summary>
  /// <param name="value">The tuple object to convert to a value tuple.</param>
  /// <returns>The converted value tuple instance.</returns>
  public static ValueTuple<T1> ToValueTuple<T1>(Tuple<T1> value);

  /// <summary>Converts an instance of the `Tuple` class to an instance of the `ValueTuple` structure.</summary>
  /// <param name="value">The tuple object to convert to a value tuple.</param>
  /// <returns>The converted value tuple instance.</returns>
  public static ValueTuple<T1,T2,T3,T4,T5,T6,T7,ValueTuple<T8,T9,T10>> ToValueTuple<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10>(Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10>> value);

  /// <summary>Converts an instance of the `Tuple` class to an instance of the `ValueTuple` structure.</summary>
  /// <param name="value">The tuple object to convert to a value tuple.</param>
  /// <returns>The converted value tuple instance.</returns>
  public static ValueTuple<T1,T2,T3,T4,T5,T6,T7,ValueTuple<T8,T9,T10,T11>> ToValueTuple<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11>(Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11>> value);

  /// <summary>Converts an instance of the `Tuple` class to an instance of the `ValueTuple` structure.</summary>
  /// <param name="value">The tuple object to convert to a value tuple.</param>
  /// <returns>The converted value tuple instance.</returns>
  public static ValueTuple<T1,T2,T3,T4,T5,T6,T7,ValueTuple<T8,T9,T10,T11,T12>> ToValueTuple<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11,T12>(Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11,T12>> value);

  /// <summary>Converts an instance of the `Tuple` class to an instance of the `ValueTuple` structure.</summary>
  /// <param name="value">The tuple object to convert to a value tuple.</param>
  /// <returns>The converted value tuple instance.</returns>
  public static ValueTuple<T1,T2,T3,T4,T5,T6,T7,ValueTuple<T8,T9,T10,T11,T12,T13>> ToValueTuple<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11,T12,T13>(Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11,T12,T13>> value);

  /// <summary>Converts an instance of the `Tuple` class to an instance of the `ValueTuple` structure.</summary>
  /// <param name="value">The tuple object to convert to a value tuple.</param>
  /// <returns>The converted value tuple instance.</returns>
  public static ValueTuple<T1,T2,T3,T4,T5,T6,T7,ValueTuple<T8,T9,T10,T11,T12,T13,T14>> ToValueTuple<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11,T12,T13,T14>(Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11,T12,T13,T14>> value);

  /// <summary>Converts an instance of the `Tuple` class to an instance of the `ValueTuple` structure.</summary>
  /// <param name="value">The tuple object to convert to a value tuple.</param>
  /// <returns>The converted value tuple instance.</returns>
  public static ValueTuple<T1,T2,T3,T4,T5,T6,T7,ValueTuple<T8,T9,T10,T11,T12,T13,T14,ValueTuple<T15>>> ToValueTuple<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11,T12,T13,T14,T15>(Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11,T12,T13,T14,Tuple<T15>>> value);

  /// <summary>Converts an instance of the `Tuple` class to an instance of the `ValueTuple` structure.</summary>
  /// <param name="value">The tuple object to convert to a value tuple.</param>
  /// <returns>The converted value tuple instance.</returns>
  public static ValueTuple<T1,T2,T3,T4,T5,T6,T7,ValueTuple<T8,T9,T10,T11,T12,T13,T14,ValueTuple<T15,T16>>> ToValueTuple<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11,T12,T13,T14,T15,T16>(Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11,T12,T13,T14,Tuple<T15,T16>>> value);

  /// <summary>Converts an instance of the `Tuple` class to an instance of the `ValueTuple` structure.</summary>
  /// <param name="value">The tuple object to convert to a value tuple.</param>
  /// <returns>The converted value tuple instance.</returns>
  public static ValueTuple<T1,T2,T3,T4,T5,T6,T7,ValueTuple<T8,T9,T10,T11,T12,T13,T14,ValueTuple<T15,T16,T17>>> ToValueTuple<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11,T12,T13,T14,T15,T16,T17>(Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11,T12,T13,T14,Tuple<T15,T16,T17>>> value);

  /// <summary>Converts an instance of the `Tuple` class to an instance of the `ValueTuple` structure.</summary>
  /// <param name="value">The tuple object to convert to a value tuple.</param>
  /// <returns>The converted value tuple instance.</returns>
  public static ValueTuple<T1,T2,T3,T4,T5,T6,T7,ValueTuple<T8,T9,T10,T11,T12,T13,T14,ValueTuple<T15,T16,T17,T18>>> ToValueTuple<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11,T12,T13,T14,T15,T16,T17,T18>(Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11,T12,T13,T14,Tuple<T15,T16,T17,T18>>> value);

  /// <summary>Converts an instance of the `Tuple` class to an instance of the `ValueTuple` structure.</summary>
  /// <param name="value">The tuple object to convert to a value tuple.</param>
  /// <returns>The converted value tuple instance.</returns>
  public static ValueTuple<T1,T2,T3,T4,T5,T6,T7,ValueTuple<T8,T9,T10,T11,T12,T13,T14,ValueTuple<T15,T16,T17,T18,T19>>> ToValueTuple<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11,T12,T13,T14,T15,T16,T17,T18,T19>(Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11,T12,T13,T14,Tuple<T15,T16,T17,T18,T19>>> value);

  /// <summary>Converts an instance of the `Tuple` class to an instance of the `ValueTuple` structure.</summary>
  /// <param name="value">The tuple object to convert to a value tuple.</param>
  /// <returns>The converted value tuple instance.</returns>
  public static ValueTuple<T1,T2> ToValueTuple<T1,T2>(Tuple<T1,T2> value);

  /// <summary>Converts an instance of the `Tuple` class to an instance of the `ValueTuple` structure.</summary>
  /// <param name="value">The tuple object to convert to a value tuple.</param>
  /// <returns>The converted value tuple instance.</returns>
  public static ValueTuple<T1,T2,T3,T4,T5,T6,T7,ValueTuple<T8,T9,T10,T11,T12,T13,T14,ValueTuple<T15,T16,T17,T18,T19,T20>>> ToValueTuple<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11,T12,T13,T14,T15,T16,T17,T18,T19,T20>(Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11,T12,T13,T14,Tuple<T15,T16,T17,T18,T19,T20>>> value);

  /// <summary>Converts an instance of the `Tuple` class to an instance of the `ValueTuple` structure.</summary>
  /// <param name="value">The tuple object to convert to a value tuple.</param>
  /// <returns>The converted value tuple instance.</returns>
  public static ValueTuple<T1,T2,T3,T4,T5,T6,T7,ValueTuple<T8,T9,T10,T11,T12,T13,T14,ValueTuple<T15,T16,T17,T18,T19,T20,T21>>> ToValueTuple<T1,T2,T3,T4,T5,T6,T7,T8,T9,T10,T11,T12,T13,T14,T15,T16,T17,T18,T19,T20,T21>(Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9,T10,T11,T12,T13,T14,Tuple<T15,T16,T17,T18,T19,T20,T21>>> value);

  /// <summary>Converts an instance of the `Tuple` class to an instance of the `ValueTuple` structure.</summary>
  /// <param name="value">The tuple object to convert to a value tuple.</param>
  /// <returns>The converted value tuple instance.</returns>
  public static ValueTuple<T1,T2,T3> ToValueTuple<T1,T2,T3>(Tuple<T1,T2,T3> value);

  /// <summary>Converts an instance of the `Tuple` class to an instance of the `ValueTuple` structure.</summary>
  /// <param name="value">The tuple object to convert to a value tuple.</param>
  /// <returns>The converted value tuple instance.</returns>
  public static ValueTuple<T1,T2,T3,T4> ToValueTuple<T1,T2,T3,T4>(Tuple<T1,T2,T3,T4> value);

  /// <summary>Converts an instance of the `Tuple` class to an instance of the `ValueTuple` structure.</summary>
  /// <param name="value">The tuple object to convert to a value tuple.</param>
  /// <returns>The converted value tuple instance.</returns>
  public static ValueTuple<T1,T2,T3,T4,T5> ToValueTuple<T1,T2,T3,T4,T5>(Tuple<T1,T2,T3,T4,T5> value);

  /// <summary>Converts an instance of the `Tuple` class to an instance of the `ValueTuple` structure.</summary>
  /// <param name="value">The tuple object to convert to a value tuple.</param>
  /// <returns>The converted value tuple instance.</returns>
  public static ValueTuple<T1,T2,T3,T4,T5,T6> ToValueTuple<T1,T2,T3,T4,T5,T6>(Tuple<T1,T2,T3,T4,T5,T6> value);

  /// <summary>Converts an instance of the `Tuple` class to an instance of the `ValueTuple` structure.</summary>
  /// <param name="value">The tuple object to convert to a value tuple.</param>
  /// <returns>The converted value tuple instance.</returns>
  public static ValueTuple<T1,T2,T3,T4,T5,T6,T7> ToValueTuple<T1,T2,T3,T4,T5,T6,T7>(Tuple<T1,T2,T3,T4,T5,T6,T7> value);

  /// <summary>Converts an instance of the `Tuple` class to an instance of the `ValueTuple` structure.</summary>
  /// <param name="value">The tuple object to convert to a value tuple.</param>
  /// <returns>The converted value tuple instance.</returns>
  public static ValueTuple<T1,T2,T3,T4,T5,T6,T7,ValueTuple<T8>> ToValueTuple<T1,T2,T3,T4,T5,T6,T7,T8>(Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8>> value);

  /// <summary>Converts an instance of the `Tuple` class to an instance of the `ValueTuple` structure.</summary>
  /// <param name="value">The tuple object to convert to a value tuple.</param>
  /// <returns>The converted value tuple instance.</returns>
  public static ValueTuple<T1,T2,T3,T4,T5,T6,T7,ValueTuple<T8,T9>> ToValueTuple<T1,T2,T3,T4,T5,T6,T7,T8,T9>(Tuple<T1,T2,T3,T4,T5,T6,T7,Tuple<T8,T9>> value);
}
