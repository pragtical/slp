import java.lang.runtime.SwitchBootstraps;

/**
 * Bootstrap methods for linking `invokedynamic` call sites that implement the selection functionality of the `switch` statement.
 */
public class SwitchBootstraps {

  /**
   * Bootstrap method for linking an `invokedynamic` call site that implements a `switch` over a target value.
   * @param lookup the full-privilege lookup context of the caller
   * @param invocationName unused, `null` is permitted
   * @param invocationType The invocation type of the `CallSite` with two parameters, a target type, an `int`, and `int` as a return type.
   * @param labels case labels as described above
   * @return a `CallSite` returning the first matching element as described above
   * @throws IllegalArgumentException if any element in the labels array is null
   * @throws IllegalArgumentException if the invocation type is not a method type of first parameter of a target type, second parameter of type `int` and with `int` as its return type
   * @throws IllegalArgumentException if `labels` contains an element that is not of type `String`, `Integer`, `Long`, `Float`, `Double`, `Boolean`, `Class` or `EnumDesc`
   * @throws IllegalArgumentException if preview features are disabled and if `labels` contains an element that is of type `Long`, `Float`, `Double`, or `Boolean`
   */
  public static CallSite typeSwitch(MethodHandles.Lookup lookup, String invocationName, MethodType invocationType, Object... labels);

  /**
   * Bootstrap method for linking an `invokedynamic` call site that implements a `switch` on a target of an enum type.
   * @param lookup the full-privilege lookup context of the caller
   * @param invocationName unused, `null` is permitted
   * @param invocationType The invocation type of the `CallSite` with two parameters, an enum type, an `int`, and `int` as a return type.
   * @param labels case labels - `String` constants and `Class` instances, in any combination
   * @return a `CallSite` returning the first matching element as described above
   * @throws IllegalArgumentException if any element in the labels array is null
   * @throws IllegalArgumentException if any element in the labels array is an empty `String`
   * @throws IllegalArgumentException if the invocation type is not a method type whose first parameter type is an enum type, second parameter of type `int` and whose return type is `int`
   * @throws IllegalArgumentException if `labels` contains an element that is not of type `String` or `Class` equal to the target enum type
   */
  public static CallSite enumSwitch(MethodHandles.Lookup lookup, String invocationName, MethodType invocationType, Object... labels);
}
