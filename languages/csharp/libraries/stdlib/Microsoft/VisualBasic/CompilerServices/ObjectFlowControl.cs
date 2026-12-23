using Microsoft.VisualBasic.CompilerServices;

/// <summary>The Visual Basic compiler uses this class for object flow control; it is not meant to be called directly from your code.</summary>
public class ObjectFlowControl {

  /// <summary>Checks for a synchronization lock on the specified type.</summary>
  /// <param name="Expression">The data type for which to check for synchronization lock.</param>
  public static void CheckForSyncLockOnValueType(object Expression);

  /// <summary>Provides services to the Visual Basic compiler for compiling `For...Next` loops.</summary>
  public class ForLoopControl {

    /// <summary>Initializes a `For...Next` loop.</summary>
    /// <param name="Counter">The loop counter variable.</param>
    /// <param name="Start">The initial value of the loop counter.</param>
    /// <param name="Limit">The value of the `To` option.</param>
    /// <param name="StepValue">The value of the `Step` option.</param>
    /// <param name="LoopForResult">An object that contains verified values for loop values.</param>
    /// <param name="CounterResult">The counter value for the next loop iteration.</param>
    /// <returns>`False` if the loop has terminated; otherwise, `True`.</returns>
    public static bool ForLoopInitObj(object Counter, object Start, object Limit, object StepValue, ref object LoopForResult, ref object CounterResult);

    /// <summary>Checks for valid values for the loop counter, `Step`, and `To` values.</summary>
    /// <param name="count">Required. A `Decimal` value that represents the initial value passed for the loop counter variable.</param>
    /// <param name="limit">Required. A `Decimal` value that represents the value passed by using the `To` keyword.</param>
    /// <param name="StepValue">Required. A `Decimal` value that represents the value passed by using the `Step` keyword.</param>
    /// <returns>`True` if `StepValue` is greater than zero and `count` is less than or equal to `limit` or `StepValue` is less than or equal to zero and `count` is greater than or equal to `limit`; otherwise, `False`.</returns>
    public static bool ForNextCheckDec(decimal count, decimal limit, decimal StepValue);

    /// <summary>Increments a `For...Next` loop.</summary>
    /// <param name="Counter">The loop counter variable.</param>
    /// <param name="LoopObj">An object that contains verified values for loop values.</param>
    /// <param name="CounterResult">The counter value for the next loop iteration.</param>
    /// <returns>`False` if the loop has terminated; otherwise, `True`.</returns>
    public static bool ForNextCheckObj(object Counter, object LoopObj, ref object CounterResult);

    /// <summary>Checks for valid values for the loop counter, `Step`, and `To` values.</summary>
    /// <param name="count">Required. A `System.Single` value that represents the initial value passed for the loop counter variable.</param>
    /// <param name="limit">Required. A `System.Single` value that represents the value passed by using the `To` keyword.</param>
    /// <param name="StepValue">Required. A `System.Single` value that represents the value passed by using the `Step` keyword.</param>
    /// <returns>`True` if `StepValue` is greater than zero and `count` is less than or equal to `limit`, or if `StepValue` is less than or equal to zero and `count` is greater than or equal to `limit`; otherwise, `False`.</returns>
    public static bool ForNextCheckR4(float count, float limit, float StepValue);

    /// <summary>Checks for valid values for the loop counter, `Step`, and `To` values.</summary>
    /// <param name="count">Required. A `System.Double` value that represents the initial value passed for the loop counter variable.</param>
    /// <param name="limit">Required. A `System.Double` value that represents the value passed by using the `To` keyword.</param>
    /// <param name="StepValue">Required. A `System.Double` value that represents the value passed by using the `Step` keyword.</param>
    /// <returns>`True` if `StepValue` is greater than zero and `count` is less than or equal to `limit`, or if `StepValue` is less than or equal to zero and `count` is greater than or equal to `limit`; otherwise, `False`.</returns>
    public static bool ForNextCheckR8(double count, double limit, double StepValue);
  }
}
