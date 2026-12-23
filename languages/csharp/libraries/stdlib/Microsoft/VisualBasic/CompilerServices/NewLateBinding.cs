using Microsoft.VisualBasic.CompilerServices;

/// <summary>This class provides helpers that the Visual Basic compiler uses for late binding calls; it is not meant to be called directly from your code.</summary>
public class NewLateBinding {

  /// <summary>Executes a late-bound method or function call. This helper method is not meant to be called directly from your code.</summary>
  /// <param name="Instance">An instance of the call object exposing the property or method.</param>
  /// <param name="MemberName">The name of the property or method on the call object.</param>
  /// <param name="Arguments">An array containing the arguments to be passed to the property or method being called.</param>
  /// <param name="ArgumentNames">An array of argument names.</param>
  /// <param name="IgnoreReturn">A `Boolean` value indicating whether or not the return value can be ignored.</param>
  /// <returns>An instance of the call object.</returns>
  public static object FallbackCall(object Instance, string MemberName, object[] Arguments, string[] ArgumentNames, bool IgnoreReturn);

  /// <summary>Executes a late-bound property get or field access call. This helper method is not meant to be called directly from your code.</summary>
  /// <param name="Instance">An instance of the call object exposing the property or method.</param>
  /// <param name="MemberName">The name of the property or method on the call object.</param>
  /// <param name="Arguments">An array containing the arguments to be passed to the property or method being called.</param>
  /// <param name="ArgumentNames">An array of argument names.</param>
  /// <returns>An instance of the call object.</returns>
  public static object FallbackGet(object Instance, string MemberName, object[] Arguments, string[] ArgumentNames);

  /// <summary>Executes a late-bound property set or field write call. This helper method is not meant to be called directly from your code.</summary>
  /// <param name="Instance">An instance of the call object exposing the property or method.</param>
  /// <param name="Arguments">An array containing the arguments to be passed to the property or method being called.</param>
  /// <param name="ArgumentNames">An array of argument names.</param>
  public static void FallbackIndexSet(object Instance, object[] Arguments, string[] ArgumentNames);

  /// <summary>Executes a late-bound property set or field write call. This helper method is not meant to be called directly from your code.</summary>
  /// <param name="Instance">An instance of the call object exposing the property or method.</param>
  /// <param name="Arguments">An array containing the arguments to be passed to the property or method being called.</param>
  /// <param name="ArgumentNames">An array of argument names.</param>
  /// <param name="OptimisticSet">A `Boolean` value used to determine whether the set operation will work. Set to `True` when you believe that an intermediate value has been set in the property or field; otherwise `False`.</param>
  /// <param name="RValueBase">A `Boolean` value that specifies when the base reference of the late reference is an `RValue`. Set to `True` when the base reference of the late reference is an `RValue`; this allows you to generate a run-time exception for late assignments to fields of `RValues` of value types. Otherwise, set to `False`.</param>
  public static void FallbackIndexSetComplex(object Instance, object[] Arguments, string[] ArgumentNames, bool OptimisticSet, bool RValueBase);

  /// <summary>Executes a late-bound get of the default property or field, or call to the default method or function. This helper method is not meant to be called directly from your code.</summary>
  /// <param name="Instance">An instance of the call object exposing the property or method. If `Instance` is of type `System.Dynamic.IDynamicMetaObjectProvider`, then bind using the Dynamic Language Runtime; otherwise perform standard late-binding.</param>
  /// <param name="Arguments">An array containing the arguments to be passed to the property or method being called.</param>
  /// <param name="ArgumentNames">An array of argument names.</param>
  /// <param name="ReportErrors">A `Boolean` value used to specify whether to throw exceptions when an error is encountered. Set to `True` to throw exceptions. Set to `False` to return `Nothing` when an error is encountered.</param>
  /// <returns>An instance of the call object.</returns>
  public static object FallbackInvokeDefault1(object Instance, object[] Arguments, string[] ArgumentNames, bool ReportErrors);

  /// <summary>Executes a late-bound get of the default property or field, or call to the default method or function. This helper method is not meant to be called directly from your code.</summary>
  /// <param name="Instance">An instance of the call object exposing the property or method.</param>
  /// <param name="Arguments">An array containing the arguments to be passed to the property or method being called.</param>
  /// <param name="ArgumentNames">An array of argument names.</param>
  /// <param name="ReportErrors">A `Boolean` value used to specify whether to throw exceptions when an error is encountered. Set to `True` to throw exceptions. Set to `False` to return `Nothing` when an error is encountered.</param>
  /// <returns>An instance of the call object.</returns>
  public static object FallbackInvokeDefault2(object Instance, object[] Arguments, string[] ArgumentNames, bool ReportErrors);

  /// <summary>Executes a late-bound property set or field write call. This helper method is not meant to be called directly from your code.</summary>
  /// <param name="Instance">An instance of the call object exposing the property or method.</param>
  /// <param name="MemberName">The name of the property or method on the call object.</param>
  /// <param name="Arguments">An array containing the arguments to be passed to the property or method being called.</param>
  public static void FallbackSet(object Instance, string MemberName, object[] Arguments);

  /// <summary>Executes a late-bound property set or field write call. This helper method is not meant to be called directly from your code.</summary>
  /// <param name="Instance">An instance of the call object exposing the property or method.</param>
  /// <param name="MemberName">The name of the property or method on the call object.</param>
  /// <param name="Arguments">An array containing the arguments to be passed to the property or method being called.</param>
  /// <param name="OptimisticSet">A `Boolean` value used to determine whether the set operation will work. Set to `True` when you believe that an intermediate value has been set in the property or field; otherwise `False`.</param>
  /// <param name="RValueBase">A `Boolean` value that specifies when the base reference of the late reference is an `RValue`. Set to `True` when the base reference of the late reference is an `RValue`; this allows you to generate a run-time exception for late assignments to fields of `RValues` of value types. Otherwise, set to `False`.</param>
  public static void FallbackSetComplex(object Instance, string MemberName, object[] Arguments, bool OptimisticSet, bool RValueBase);

  /// <summary>Executes a late-bound method or function call. This helper method is not meant to be called directly from your code.</summary>
  /// <param name="Instance">An instance of the call object exposing the property or method.</param>
  /// <param name="Type">The type of the call object.</param>
  /// <param name="MemberName">The name of the property or method on the call object.</param>
  /// <param name="Arguments">An array containing the arguments to be passed to the property or method being called.</param>
  /// <param name="ArgumentNames">An array of argument names.</param>
  /// <param name="TypeArguments">An array of argument types; used only for generic calls to pass argument types.</param>
  /// <param name="CopyBack">An array of `Boolean` values that the late binder uses to communicate back to the call site which arguments match `ByRef` parameters. Each `True` value indicates that the arguments matched and should be copied out after the call to `LateCall` is complete.</param>
  /// <param name="IgnoreReturn">A `Boolean` value indicating whether or not the return value can be ignored.</param>
  /// <returns>An instance of the call object.</returns>
  public static object LateCall(object Instance, Type Type, string MemberName, object[] Arguments, string[] ArgumentNames, Type[] TypeArguments, bool[] CopyBack, bool IgnoreReturn);

  /// <summary>Executes a late-bound call to the default method or function. This helper method is not meant to be called directly from your code.</summary>
  /// <param name="Instance">An instance of the call object exposing the property or method.</param>
  /// <param name="Arguments">An array containing the arguments to be passed to the property or method being called.</param>
  /// <param name="ArgumentNames">An array of argument names.</param>
  /// <param name="ReportErrors">A `Boolean` value used to specify whether to throw exceptions when an error is encountered. Set to `True` to throw exceptions. Set to `False` to return `Nothing` when an error is encountered.</param>
  /// <returns>An instance of the call object.</returns>
  public static object LateCallInvokeDefault(object Instance, object[] Arguments, string[] ArgumentNames, bool ReportErrors);

  /// <summary>Executes a late-bound property get or field access call. This helper method is not meant to be called directly from your code.</summary>
  /// <param name="Instance">An instance of the call object exposing the property or method.</param>
  /// <param name="Type">The type of the call object.</param>
  /// <param name="MemberName">The name of the property or method on the call object.</param>
  /// <param name="Arguments">An array containing the arguments to be passed to the property or method being called.</param>
  /// <param name="ArgumentNames">An array of argument names.</param>
  /// <param name="TypeArguments">An array of argument types; used only for generic calls to pass argument types.</param>
  /// <param name="CopyBack">An array of `Boolean` values that the late binder uses to communicate back to the call site which arguments match `ByRef` parameters. Each `True` value indicates that the arguments matched and should be copied out after the call to `LateCall` is complete.</param>
  /// <returns>An instance of the call object.</returns>
  public static object LateGet(object Instance, Type Type, string MemberName, object[] Arguments, string[] ArgumentNames, Type[] TypeArguments, bool[] CopyBack);

  /// <summary>Executes a late-bound get of the default property or field. This helper method is not meant to be called directly from your code.</summary>
  /// <param name="Instance">An instance of the call object exposing the property or method.</param>
  /// <param name="Arguments">An array containing the arguments to be passed to the property or method being called.</param>
  /// <param name="ArgumentNames">An array of argument names.</param>
  /// <param name="ReportErrors">A `Boolean` value used to specify whether to throw exceptions when an error is encountered. Set to `True` to throw exceptions. Set to `False` to return `Nothing` when an error is encountered.</param>
  /// <returns>An instance of the call object.</returns>
  public static object LateGetInvokeDefault(object Instance, object[] Arguments, string[] ArgumentNames, bool ReportErrors);

  /// <summary>Executes a late-bound property get or field access call. This helper method is not meant to be called directly from your code.</summary>
  /// <param name="Instance">An instance of the call object exposing the property or method.</param>
  /// <param name="Arguments">An array containing the arguments to be passed to the property or method being called.</param>
  /// <param name="ArgumentNames">An array of argument names.</param>
  /// <returns>An instance of the call object.</returns>
  public static object LateIndexGet(object Instance, object[] Arguments, string[] ArgumentNames);

  /// <summary>Executes a late-bound property set or field write call. This helper method is not meant to be called directly from your code.</summary>
  /// <param name="Instance">An instance of the call object exposing the property or method.</param>
  /// <param name="Arguments">An array containing the arguments to be passed to the property or method being called.</param>
  /// <param name="ArgumentNames">An array of argument names.</param>
  public static void LateIndexSet(object Instance, object[] Arguments, string[] ArgumentNames);

  /// <summary>Executes a late-bound property set or field write call. This helper method is not meant to be called directly from your code.</summary>
  /// <param name="Instance">An instance of the call object exposing the property or method.</param>
  /// <param name="Arguments">An array containing the arguments to be passed to the property or method being called.</param>
  /// <param name="ArgumentNames">An array of argument names.</param>
  /// <param name="OptimisticSet">A `Boolean` value used to determine whether the set operation will work. Set to `True` when you believe that an intermediate value has been set in the property or field; otherwise `False`.</param>
  /// <param name="RValueBase">A `Boolean` value that specifies when the base reference of the late reference is an `RValue`. Set to `True` when the base reference of the late reference is an `RValue`; this allows you to generate a run-time exception for late assignments to fields of `RValues` of value types. Otherwise, set to `False`.</param>
  public static void LateIndexSetComplex(object Instance, object[] Arguments, string[] ArgumentNames, bool OptimisticSet, bool RValueBase);

  /// <summary>Executes a late-bound property set or field write call. This helper method is not meant to be called directly from your code.</summary>
  /// <param name="Instance">An instance of the call object exposing the property or method.</param>
  /// <param name="Type">The type of the call object.</param>
  /// <param name="MemberName">The name of the property or method on the call object.</param>
  /// <param name="Arguments">An array containing the arguments to be passed to the property or method being called.</param>
  /// <param name="ArgumentNames">An array of argument names.</param>
  /// <param name="TypeArguments">An array of argument types; used only for generic calls to pass argument types.</param>
  public static void LateSet(object Instance, Type Type, string MemberName, object[] Arguments, string[] ArgumentNames, Type[] TypeArguments);

  /// <summary>Executes a late-bound property set or field write call. This helper method is not meant to be called directly from your code.</summary>
  /// <param name="Instance">An instance of the call object exposing the property or method.</param>
  /// <param name="Type">The type of the call object.</param>
  /// <param name="MemberName">The name of the property or method on the call object.</param>
  /// <param name="Arguments">An array containing the arguments to be passed to the property or method being called.</param>
  /// <param name="ArgumentNames">An array of argument names.</param>
  /// <param name="TypeArguments">An array of argument types; used only for generic calls to pass argument types.</param>
  /// <param name="OptimisticSet">A `Boolean` value used to determine whether the set operation will work. Set to `True` when you believe that an intermediate value has been set in the property or field; otherwise `False`.</param>
  /// <param name="RValueBase">A `Boolean` value that specifies when the base reference of the late reference is an `RValue`. Set to `True` when the base reference of the late reference is an `RValue`; this allows you to generate a run-time exception for late assignments to fields of `RValues` of value types. Otherwise, set to `False`.</param>
  /// <param name="CallType">An enumeration member of type `Microsoft.VisualBasic.CallType` representing the type of procedure being called. The value of CallType can be `Method`, `Get`, or `Set`. Only `Set` is used.</param>
  public static void LateSet(object Instance, Type Type, string MemberName, object[] Arguments, string[] ArgumentNames, Type[] TypeArguments, bool OptimisticSet, bool RValueBase, CallType CallType);

  /// <summary>Executes a late-bound property set or field write call. This helper method is not meant to be called directly from your code.</summary>
  /// <param name="Instance">An instance of the call object exposing the property or method.</param>
  /// <param name="Type">The type of the call object.</param>
  /// <param name="MemberName">The name of the property or method on the call object.</param>
  /// <param name="Arguments">An array containing the arguments to be passed to the property or method being called.</param>
  /// <param name="ArgumentNames">An array of argument names.</param>
  /// <param name="TypeArguments">An array of argument types; used only for generic calls to pass argument types.</param>
  /// <param name="OptimisticSet">A `Boolean` value used to determine whether the set operation will work. Set to `True` when you believe that an intermediate value has been set in the property or field; otherwise `False`.</param>
  /// <param name="RValueBase">A `Boolean` value that specifies when the base reference of the late reference is an `RValue`. Set to `True` when the base reference of the late reference is an `RValue`; this allows you to generate a run-time exception for late assignments to fields of `RValues` of value types. Otherwise, set to `False`.</param>
  public static void LateSetComplex(object Instance, Type Type, string MemberName, object[] Arguments, string[] ArgumentNames, Type[] TypeArguments, bool OptimisticSet, bool RValueBase);
}
