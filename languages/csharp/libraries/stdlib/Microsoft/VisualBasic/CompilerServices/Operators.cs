using Microsoft.VisualBasic.CompilerServices;

/// <summary>Provides late-bound math operators, such as `Microsoft.VisualBasic.CompilerServices.Operators.AddObject(System.Object,System.Object)` and `Microsoft.VisualBasic.CompilerServices.Operators.CompareObject(System.Object,System.Object,System.Boolean)`, which the Visual Basic compiler uses internally.</summary>
public class Operators {

  /// <summary>Represents the Visual Basic addition (+) operator.</summary>
  /// <param name="Left">Required. Any numeric expression.</param>
  /// <param name="Right">Required. Any numeric expression.</param>
  /// <returns>The sum of `Left` and `Right`.</returns>
  public static object AddObject(object Left, object Right);

  /// <summary>Represents the Visual Basic `And` operator.</summary>
  /// <param name="Left">Required. Any `Boolean` or numeric expression.</param>
  /// <param name="Right">Required. Any `Boolean` or numeric expression.</param>
  /// <returns>For `Boolean` operations, `True` if both `Left` and `Right` evaluate to `True`; otherwise, `False`. For bitwise operations, 1 if both `Left` and `Right` evaluate to 1; otherwise, 0.</returns>
  public static object AndObject(object Left, object Right);

  /// <summary>Represents the Visual Basic equal (=) operator.</summary>
  /// <param name="Left">Required. Any expression.</param>
  /// <param name="Right">Required. Any expression.</param>
  /// <param name="TextCompare">Required. `True` to perform a case-insensitive string comparison; otherwise, `False`.</param>
  /// <returns>`True` if `Left` and `Right` are equal; otherwise, `False`.</returns>
  public static object CompareObjectEqual(object Left, object Right, bool TextCompare);

  /// <summary>Represents the Visual Basic greater-than (&gt;) operator.</summary>
  /// <param name="Left">Required. Any expression.</param>
  /// <param name="Right">Required. Any expression.</param>
  /// <param name="TextCompare">Required. `True` to perform a case-insensitive string comparison; otherwise, `False`.</param>
  /// <returns>`True` if `Left` is greater than `Right`; otherwise, `False`.</returns>
  public static object CompareObjectGreater(object Left, object Right, bool TextCompare);

  /// <summary>Represents the Visual Basic greater-than or equal-to (&gt;=) operator.</summary>
  /// <param name="Left">Required. Any expression.</param>
  /// <param name="Right">Required. Any expression.</param>
  /// <param name="TextCompare">Required. `True` to perform a case-insensitive string comparison; otherwise, `False`.</param>
  /// <returns>`True` if `Left` is greater than or equal to `Right`; otherwise, `False`.</returns>
  public static object CompareObjectGreaterEqual(object Left, object Right, bool TextCompare);

  /// <summary>Represents the Visual Basic less-than (&lt;) operator.</summary>
  /// <param name="Left">Required. Any expression.</param>
  /// <param name="Right">Required. Any expression.</param>
  /// <param name="TextCompare">Required. `True` to perform a case-insensitive string comparison; otherwise, `False`.</param>
  /// <returns>`True` if `Left` is less than `Right`; otherwise, `False`.</returns>
  public static object CompareObjectLess(object Left, object Right, bool TextCompare);

  /// <summary>Represents the Visual Basic less-than or equal-to (&lt;=) operator.</summary>
  /// <param name="Left">Required. Any expression.</param>
  /// <param name="Right">Required. Any expression.</param>
  /// <param name="TextCompare">Required. `True` to perform a case-insensitive string comparison; otherwise, `False`.</param>
  /// <returns>`True` if `Left` is less than or equal to `Right`; otherwise, `False`.</returns>
  public static object CompareObjectLessEqual(object Left, object Right, bool TextCompare);

  /// <summary>Represents the Visual Basic not-equal (&lt;&gt;) operator.</summary>
  /// <param name="Left">Required. Any expression.</param>
  /// <param name="Right">Required. Any expression.</param>
  /// <param name="TextCompare">Required. `True` to perform a case-insensitive string comparison; otherwise, `False`.</param>
  /// <returns>`True` if `Left` is not equal to `Right`; otherwise, `False`.</returns>
  public static object CompareObjectNotEqual(object Left, object Right, bool TextCompare);

  /// <summary>Performs binary or text string comparison when given two strings.</summary>
  /// <param name="Left">Required. Any `String` expression.</param>
  /// <param name="Right">Required. Any `String` expression.</param>
  /// <param name="TextCompare">Required. `True` to perform a case-insensitive string comparison; otherwise, `False`.</param>
  /// <returns>``` Value`` Condition```` -1```Left` is less than `Right`.```` 0```Left` is equal to `Right`.```` 1```Left` is greater than `Right`.```</returns>
  public static int CompareString(string Left, string Right, bool TextCompare);

  /// <summary>Represents the Visual Basic concatenation (&amp;) operator.</summary>
  /// <param name="Left">Required. Any expression.</param>
  /// <param name="Right">Required. Any expression.</param>
  /// <returns>A string representing the concatenation of `Left` and `Right`.</returns>
  public static object ConcatenateObject(object Left, object Right);

  /// <summary>Represents the overloaded Visual Basic equals (=) operator.</summary>
  /// <param name="Left">Required. Any expression.</param>
  /// <param name="Right">Required. Any expression.</param>
  /// <param name="TextCompare">Required. `True` to perform a case-insensitive string comparison; otherwise, `False`.</param>
  /// <returns>The result of the overloaded equals operator. `False` if operator overloading is not supported.</returns>
  public static bool ConditionalCompareObjectEqual(object Left, object Right, bool TextCompare);

  /// <summary>Represents the overloaded Visual Basic greater-than (&gt;) operator.</summary>
  /// <param name="Left">Required. Any expression.</param>
  /// <param name="Right">Required. Any expression.</param>
  /// <param name="TextCompare">Required. `True` to perform a case-insensitive string comparison; otherwise, `False`.</param>
  /// <returns>The result of the overloaded greater-than operator. `False` if operator overloading is not supported.</returns>
  public static bool ConditionalCompareObjectGreater(object Left, object Right, bool TextCompare);

  /// <summary>Represents the overloaded Visual Basic greater-than or equal-to (&gt;=) operator.</summary>
  /// <param name="Left">Required. Any expression.</param>
  /// <param name="Right">Required. Any expression.</param>
  /// <param name="TextCompare">Required. `True` to perform a case-insensitive string comparison; otherwise, `False`.</param>
  /// <returns>The result of the overloaded greater-than or equal-to operator. `False` if operator overloading is not supported.</returns>
  public static bool ConditionalCompareObjectGreaterEqual(object Left, object Right, bool TextCompare);

  /// <summary>Represents the overloaded Visual Basic less-than (&lt;) operator.</summary>
  /// <param name="Left">Required. Any expression.</param>
  /// <param name="Right">Required. Any expression.</param>
  /// <param name="TextCompare">Required. `True` to perform a case-insensitive string comparison; otherwise, `False`.</param>
  /// <returns>The result of the overloaded less-than operator. `False` if operator overloading is not supported.</returns>
  public static bool ConditionalCompareObjectLess(object Left, object Right, bool TextCompare);

  /// <summary>Represents the overloaded Visual Basic less-than or equal-to (&lt;=) operator.</summary>
  /// <param name="Left">Required. Any expression.</param>
  /// <param name="Right">Required. Any expression.</param>
  /// <param name="TextCompare">Required. `True` to perform a case-insensitive string comparison; otherwise, `False`.</param>
  /// <returns>The result of the overloaded less-than or equal-to operator. `False` if operator overloading is not supported.</returns>
  public static bool ConditionalCompareObjectLessEqual(object Left, object Right, bool TextCompare);

  /// <summary>Represents the overloaded Visual Basic not-equal (&lt;&gt;) operator.</summary>
  /// <param name="Left">Required. Any expression.</param>
  /// <param name="Right">Required. Any expression.</param>
  /// <param name="TextCompare">Required. `True` to perform a case-insensitive string comparison; otherwise, `False`.</param>
  /// <returns>The result of the overloaded not-equal operator. `False` if operator overloading is not supported.</returns>
  public static bool ConditionalCompareObjectNotEqual(object Left, object Right, bool TextCompare);

  /// <summary>Represents the Visual Basic division (/) operator.</summary>
  /// <param name="Left">Required. Any numeric expression.</param>
  /// <param name="Right">Required. Any numeric expression.</param>
  /// <returns>The full quotient of `Left` divided by `Right`, including any remainder.</returns>
  public static object DivideObject(object Left, object Right);

  /// <summary>Represents the Visual Basic exponent (^) operator.</summary>
  /// <param name="Left">Required. Any numeric expression.</param>
  /// <param name="Right">Required. Any numeric expression.</param>
  /// <returns>The result of `Left` raised to the power of `Right`.</returns>
  public static object ExponentObject(object Left, object Right);

  /// <summary>Executes a late-bound evaluation of a user-defined operator. This helper method is not meant to be called directly from your code.</summary>
  /// <param name="vbOp">The user-defined operator.</param>
  /// <returns>The result returned from the user-defined operator.</returns>
  public static object FallbackInvokeUserDefinedOperator(object vbOp, object[] arguments);

  /// <summary>Represents the Visual Basic integer division (\) operator.</summary>
  /// <param name="Left">Required. Any numeric expression.</param>
  /// <param name="Right">Required. Any numeric expression.</param>
  /// <returns>The integer quotient of `Left` divided by `Right`, which discards any remainder and retains only the integer portion.</returns>
  public static object IntDivideObject(object Left, object Right);

  /// <summary>Represents the Visual Basic arithmetic left shift (&lt;&lt;) operator.</summary>
  /// <param name="Operand">Required. Integral numeric expression. The bit pattern to be shifted. The data type must be an integral type (`SByte`, `Byte`, `Short`, `UShort`, `Integer`, `UInteger`, `Long`, or `ULong`).</param>
  /// <param name="Amount">Required. Numeric expression. The number of bits to shift the bit pattern. The data type must be `Integer` or widen to `Integer`.</param>
  /// <returns>An integral numeric value. The result of shifting the bit pattern. The data type is the same as that of `Operand`.</returns>
  public static object LeftShiftObject(object Operand, object Amount);

  /// <summary>Represents the Visual Basic `Mod` operator.</summary>
  /// <param name="Left">Required. Any numeric expression.</param>
  /// <param name="Right">Required. Any numeric expression.</param>
  /// <returns>The remainder after `Left` is divided by `Right`.</returns>
  public static object ModObject(object Left, object Right);

  /// <summary>Represents the Visual Basic multiply (*) operator.</summary>
  /// <param name="Left">Required. Any numeric expression.</param>
  /// <param name="Right">Required. Any numeric expression.</param>
  /// <returns>The product of `Left` and `Right`.</returns>
  public static object MultiplyObject(object Left, object Right);

  /// <summary>Represents the Visual Basic unary minus (-) operator.</summary>
  /// <param name="Operand">Required. Any numeric expression.</param>
  /// <returns>The negative value of `Operand`.</returns>
  public static object NegateObject(object Operand);

  /// <summary>Represents the Visual Basic `Not` operator.</summary>
  /// <param name="Operand">Required. Any `Boolean` or numeric expression.</param>
  /// <returns>For `Boolean` operations, `False` if `Operand` is `True`; otherwise, `True`. For bitwise operations, 1 if `Operand` is 0; otherwise, 0.</returns>
  public static object NotObject(object Operand);

  /// <summary>Represents the Visual Basic `Or` operator.</summary>
  /// <param name="Left">Required. Any `Boolean` or numeric expression.</param>
  /// <param name="Right">Required. Any `Boolean` or numeric expression.</param>
  /// <returns>For `Boolean` operations, `False` if both `Left` and `Right` evaluate to `False`; otherwise, `True`. For bitwise operations, 0 if both `Left` and `Right` evaluate to 0; otherwise, 1.</returns>
  public static object OrObject(object Left, object Right);

  /// <summary>Represents the Visual Basic unary plus (+) operator.</summary>
  /// <param name="Operand">Required. Any numeric expression.</param>
  /// <returns>The value of `Operand`. (The sign of the `Operand` is unchanged.)</returns>
  public static object PlusObject(object Operand);

  /// <summary>Represents the Visual Basic arithmetic right shift (&gt;&gt;) operator.</summary>
  /// <param name="Operand">Required. Integral numeric expression. The bit pattern to be shifted. The data type must be an integral type (`SByte`, `Byte`, `Short`, `UShort`, `Integer`, `UInteger`, `Long`, or `ULong`).</param>
  /// <param name="Amount">Required. Numeric expression. The number of bits to shift the bit pattern. The data type must be `Integer` or widen to `Integer`.</param>
  /// <returns>An integral numeric value. The result of shifting the bit pattern. The data type is the same as that of `Operand`.</returns>
  public static object RightShiftObject(object Operand, object Amount);

  /// <summary>Represents the Visual Basic subtraction (-) operator.</summary>
  /// <param name="Left">Required. Any numeric expression.</param>
  /// <param name="Right">Required. Any numeric expression.</param>
  /// <returns>The difference between `Left` and `Right`.</returns>
  public static object SubtractObject(object Left, object Right);

  /// <summary>Represents the Visual Basic `Xor` operator.</summary>
  /// <param name="Left">Required. Any `Boolean` or numeric expression.</param>
  /// <param name="Right">Required. Any `Boolean` or numeric expression.</param>
  /// <returns>A `Boolean` or numeric value. For a `Boolean` comparison, the return value is the logical exclusion (exclusive logical disjunction) of two `Boolean` values. For bitwise (numeric) operations, the return value is a numeric value that represents the bitwise exclusion (exclusive bitwise disjunction) of two numeric bit patterns. For more information, see Xor Operator.</returns>
  public static object XorObject(object Left, object Right);
}
