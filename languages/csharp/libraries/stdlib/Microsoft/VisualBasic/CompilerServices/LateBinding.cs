using Microsoft.VisualBasic.CompilerServices;

/// <summary>This class has been deprecated since Visual Basic 2005.</summary>
public class LateBinding {

  /// <summary>Performs a late-bound call to an object method.</summary>
  /// <param name="o">The object to call a method on.</param>
  /// <param name="objType">The type of the object.</param>
  /// <param name="name">The method name of `o` to call.</param>
  /// <param name="args">An array of parameter values to pass to the method.</param>
  /// <param name="paramnames">An array that contains the names of the parameters to which the values in the `args` array are passed.</param>
  /// <param name="CopyBack">An array of `Boolean` values, where `True` indicates that the associated parameter is passed `ByRef`.</param>
  public static void LateCall(object o, Type objType, string name, object[] args, string[] paramnames, bool[] CopyBack);

  /// <summary>Returns a late-bound value from an object.</summary>
  /// <param name="o">The object to return the value from.</param>
  /// <param name="objType">The type of the object.</param>
  /// <param name="name">The member name of `o` to retrieve a value from.</param>
  /// <param name="args">An array of one or more index values that specify the location in `o` if `o` is a one-dimensional or multi-dimensional array, or argument values to pass to the object `o`.</param>
  /// <param name="paramnames">An array that contains the names of the parameters to which the values in the `args` array are passed.</param>
  /// <param name="CopyBack">An array of `Boolean` values, where `True` indicates that the associated parameter is passed `ByRef`.</param>
  /// <returns>If `o` is an array, the value from `o` at the location specified by `args`. If `o` is an object, the return value of `o` invoked by using the named parameters in `paramnames` and their associated values in `args`.</returns>
  public static object LateGet(object o, Type objType, string name, object[] args, string[] paramnames, bool[] CopyBack);

  /// <summary>Returns a late-bound value from an object, using the specified index or parameters.</summary>
  /// <param name="o">The object to return the value from.</param>
  /// <param name="args">An array of one or more index values that specify the location in `o` if `o` is a one-dimensional or multi-dimensional array, or argument values to pass to the object `o`.</param>
  /// <param name="paramnames">An array that contains the names of the parameters to which the values in the `args` array are passed.</param>
  /// <returns>If `o` is an array, the value from `o` at the location specified by `args`. If `o` is an object, the return value of `o` invoked by using the named parameters in `paramnames` and their associated values in `args`.</returns>
  public static object LateIndexGet(object o, object[] args, string[] paramnames);

  /// <summary>Sets a late-bound value of an object, using the specified parameters.</summary>
  /// <param name="o">The object to set the value for.</param>
  /// <param name="args">An array of one or more index values that specify the location in `o` if `o` is a one-dimensional or multi-dimensional array, or argument values to pass to the object `o`.</param>
  /// <param name="paramnames">An array that contains the names of the parameters to which the values in the `args` array are passed.</param>
  public static void LateIndexSet(object o, object[] args, string[] paramnames);

  /// <summary>Sets a late-bound value of an object, using the specified parameters.</summary>
  /// <param name="o">The object to set the value for.</param>
  /// <param name="args">An array of one or more parameter values to pass to the object `o`.</param>
  /// <param name="paramnames">An array that contains the names of the parameters to which the values in the `args` array are passed.</param>
  /// <param name="OptimisticSet">`True` to suppress the exception thrown when the set member is not found.</param>
  /// <param name="RValueBase">`True` to identify `o` as the result of a late-bound expression.</param>
  public static void LateIndexSetComplex(object o, object[] args, string[] paramnames, bool OptimisticSet, bool RValueBase);

  /// <summary>Sets a late-bound value of a member of an object, using the specified parameters.</summary>
  /// <param name="o">The object to set the member value for.</param>
  /// <param name="objType">The type of the object.</param>
  /// <param name="name">The member name to set.</param>
  /// <param name="args">An array of one or parameter values to pass to the member of `o`.</param>
  /// <param name="paramnames">An array that contains the names of the parameters to which the values in the `args` array are passed.</param>
  public static void LateSet(object o, Type objType, string name, object[] args, string[] paramnames);

  /// <summary>Sets a late-bound value of a member of an object, using the specified parameters.</summary>
  /// <param name="o">The object to set the member value for.</param>
  /// <param name="objType">The type of the object.</param>
  /// <param name="name">The member name to set.</param>
  /// <param name="args">An array of one or more parameter values to pass to the member of `o`.</param>
  /// <param name="paramnames">An array that contains the names of the parameters to which the values in the `args` array are passed.</param>
  /// <param name="OptimisticSet">`True` to suppress the exception thrown when the set member is not found.</param>
  /// <param name="RValueBase">`True` to identify `o` as the result of a late-bound expression.</param>
  public static void LateSetComplex(object o, Type objType, string name, object[] args, string[] paramnames, bool OptimisticSet, bool RValueBase);
}
