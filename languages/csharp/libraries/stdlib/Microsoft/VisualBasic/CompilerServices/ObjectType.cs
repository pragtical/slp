using Microsoft.VisualBasic.CompilerServices;

/// <summary>This class has been deprecated as of Visual Basic 2005.</summary>
public class ObjectType {

  /// <summary>Initializes a new instance of the `Microsoft.VisualBasic.CompilerServices.ObjectType` class.</summary>
  public ObjectType();

  /// <summary>Performs an addition (+) operation.</summary>
  /// <param name="o1">Required. Any numeric expression.</param>
  /// <param name="o2">Required. Any numeric expression.</param>
  /// <returns>The sum of `o1` and `o2`.</returns>
  public static object AddObj(object o1, object o2);

  /// <summary>Performs a bitwise `And` operation.</summary>
  /// <param name="obj1">Required. Any `Boolean` or numeric expression.</param>
  /// <param name="obj2">Required. Any `Boolean` or numeric expression.</param>
  /// <returns>1 if both `obj1` and `obj2` evaluate to 1; otherwise, 0.</returns>
  public static object BitAndObj(object obj1, object obj2);

  /// <summary>Performs a bitwise `Or` operation.</summary>
  /// <param name="obj1">Required. Any `Boolean` or numeric expression.</param>
  /// <param name="obj2">Required. Any `Boolean` or numeric expression.</param>
  /// <returns>0 if both `obj1` and `obj2` evaluate to 0; otherwise, 1.</returns>
  public static object BitOrObj(object obj1, object obj2);

  /// <summary>Performs an `Xor` operation.</summary>
  /// <param name="obj1">Required. Any `Boolean` or numeric expression.</param>
  /// <param name="obj2">Required. Any `Boolean` or numeric expression.</param>
  /// <returns>A numeric value that represents the bitwise exclusion (exclusive bitwise disjunction) of two numeric bit patterns. For more information, see Xor Operator.</returns>
  public static object BitXorObj(object obj1, object obj2);

  /// <summary>Performs a division (/) operation.</summary>
  /// <param name="o1">Required. Any numeric expression.</param>
  /// <param name="o2">Required. Any numeric expression.</param>
  /// <returns>The full quotient of `o1` divided by `o2`, including any remainder.</returns>
  public static object DivObj(object o1, object o2);

  /// <summary>Returns a boxed primitive value. This method is used to prevent copying structures multiple times.</summary>
  /// <param name="o">Required. Any expression.</param>
  /// <returns>The primitive value of `o` typed as object.</returns>
  public static object GetObjectValuePrimitive(object o);

  /// <summary>Performs an integer division (\) operation.</summary>
  /// <param name="o1">Required. Any numeric expression.</param>
  /// <param name="o2">Required. Any numeric expression.</param>
  /// <returns>The integer quotient of `o1` divided by `o2`, which discards any remainder and retains only the integer portion.</returns>
  public static object IDivObj(object o1, object o2);

  /// <summary>Performs a `Like` comparison.</summary>
  /// <param name="vLeft">Required. Any expression.</param>
  /// <param name="vRight">Required. Any string expression conforming to the pattern-matching conventions described in Like Operator.</param>
  /// <param name="CompareOption">Required. A `Microsoft.VisualBasic.CompareMethod` value that specifies that the operation use either text or binary comparison.</param>
  /// <returns>`True` if the string representation of the value in `vLeft` satisfies the pattern that is contained in `vRight`; otherwise, `False`. `True` if both `vLeft` and `vRight` are `Nothing`.</returns>
  public static bool LikeObj(object vLeft, object vRight, CompareMethod CompareOption);

  /// <summary>Performs a modulus (`Mod`) operation.</summary>
  /// <param name="o1">Required. Any numeric expression.</param>
  /// <param name="o2">Required. Any numeric expression.</param>
  /// <returns>The remainder after `o1` is divided by `o2`.</returns>
  public static object ModObj(object o1, object o2);

  /// <summary>Performs a multiplication (*) operation.</summary>
  /// <param name="o1">Required. Any numeric expression.</param>
  /// <param name="o2">Required. Any numeric expression.</param>
  /// <returns>The product of `o1` and `o2`.</returns>
  public static object MulObj(object o1, object o2);

  /// <summary>Performs a unary minus (-) operation.</summary>
  /// <param name="obj">Required. Any numeric expression.</param>
  /// <returns>The negative value of `obj`.</returns>
  public static object NegObj(object obj);

  /// <summary>Performs a `Not` operation.</summary>
  /// <param name="obj">Required. Any `Boolean` or numeric expression.</param>
  /// <returns>For `Boolean` operations, `False` if `obj` is `True`; otherwise, `True`. For bitwise operations, 1 if `obj` is 0; otherwise, 0.</returns>
  public static object NotObj(object obj);

  /// <summary>Performs binary or text string comparison when given two objects.</summary>
  /// <param name="o1">Required. Any expression.</param>
  /// <param name="o2">Required. Any expression.</param>
  /// <param name="TextCompare">Required. `True` to perform a case-insensitive string comparison; otherwise, `False`.</param>
  /// <returns>``` Value`` Condition```` -1```o1` is less than `o2`.```` 0```o1` is equal to `o2`.```` 1```o1` is greater than `o2`.```</returns>
  public static int ObjTst(object o1, object o2, bool TextCompare);

  /// <summary>Performs a unary plus (+) operation.</summary>
  /// <param name="obj">Required. Any numeric expression.</param>
  /// <returns>The value of `obj`. (The sign of the `obj` is unchanged.)</returns>
  public static object PlusObj(object obj);

  /// <summary>Performs an exponent (^) operation.</summary>
  /// <param name="obj1">Required. Any numeric expression.</param>
  /// <param name="obj2">Required. Any numeric expression.</param>
  /// <returns>The result of `obj1` raised to the power of `obj2`.</returns>
  public static object PowObj(object obj1, object obj2);

  /// <summary>Performs an arithmetic left shift (&lt;&lt;) operation.</summary>
  /// <param name="o1">Required. Integral numeric expression. The bit pattern to be shifted. The data type must be an integral type (`SByte`, `Byte`, `Short`, `UShort`, `Integer`, `UInteger`, `Long`, or `ULong`).</param>
  /// <param name="amount">Required. Numeric expression. The number of bits to shift the bit pattern. The data type must be `Integer` or widen to `Integer`.</param>
  /// <returns>An integral numeric value. The result of shifting the bit pattern. The data type is the same as that of `o1`.</returns>
  public static object ShiftLeftObj(object o1, int amount);

  /// <summary>Performs an arithmetic right shift (&gt;&gt;) operation.</summary>
  /// <param name="o1">Required. Integral numeric expression. The bit pattern to be shifted. The data type must be an integral type (`SByte`, `Byte`, `Short`, `UShort`, `Integer`, `UInteger`, `Long`, or `ULong`).</param>
  /// <param name="amount">Required. Numeric expression. The number of bits to shift the bit pattern. The data type must be `Integer` or widen to `Integer`.</param>
  /// <returns>An integral numeric value. The result of shifting the bit pattern. The data type is the same as that of `o1`.</returns>
  public static object ShiftRightObj(object o1, int amount);

  /// <summary>Performs a string concatenation (&amp;) operation.</summary>
  /// <param name="vLeft">Required. Any expression.</param>
  /// <param name="vRight">Required. Any expression.</param>
  /// <returns>A string representing the concatenation of `vLeft` and `vRight`.</returns>
  public static object StrCatObj(object vLeft, object vRight);

  /// <summary>Performs a subtraction (-) operation.</summary>
  /// <param name="o1">Required. Any numeric expression.</param>
  /// <param name="o2">Required. Any numeric expression.</param>
  /// <returns>The difference between `o1` and `o2`.</returns>
  public static object SubObj(object o1, object o2);

  /// <summary>Performs an `Xor` comparison.</summary>
  /// <param name="obj1">Required. Any `Boolean` or numeric expression.</param>
  /// <param name="obj2">Required. Any `Boolean` or numeric expression.</param>
  /// <returns>A `Boolean` or numeric value. For a `Boolean` comparison, the return value is the logical exclusion (exclusive logical disjunction) of two `Boolean` values. For bitwise (numeric) operations, the return value is a numeric value that represents the bitwise exclusion (exclusive bitwise disjunction) of two numeric bit patterns. For more information, see Xor Operator.</returns>
  public static object XorObj(object obj1, object obj2);
}
