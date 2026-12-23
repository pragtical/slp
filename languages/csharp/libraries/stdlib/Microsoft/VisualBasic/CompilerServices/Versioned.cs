using Microsoft.VisualBasic.CompilerServices;

/// <summary>The `Microsoft.VisualBasic.CompilerServices.Versioned` module contains procedures used to interact with objects, applications, and systems.</summary>
public class Versioned {

  /// <summary>Executes a method on an object, or sets or returns a property on an object.</summary>
  /// <param name="Instance">Required. `Object`. A pointer to the object exposing the property or method.</param>
  /// <param name="MethodName">Required. `String`. A string expression containing the name of the property or method on the object.</param>
  /// <param name="UseCallType">Required. An enumeration member of type `Microsoft.VisualBasic.CallType` representing the type of procedure being called. The value of `CallType` can be `Method`, `Get`, or `Set`.</param>
  /// <param name="Arguments">Optional. `ParamArray`. A parameter array containing the arguments to be passed to the property or method being called.</param>
  /// <returns>Executes a method on an object, or sets or returns a property on an object.</returns>
  public static object CallByName(object Instance, string MethodName, CallType UseCallType, params object[] Arguments);

  /// <summary>Returns a Boolean value indicating whether an expression can be evaluated as a number.</summary>
  /// <param name="Expression">Required. `Object` expression.</param>
  /// <returns>Returns a Boolean value indicating whether an expression can be evaluated as a number.</returns>
  public static bool IsNumeric(object Expression);

  /// <summary>Returns a string value containing the system data type name of a variable.</summary>
  /// <param name="VbName">Required. A string variable containing a Visual Basic type name.</param>
  /// <returns>Returns a string value containing the system data type name of a variable.</returns>
  public static string SystemTypeName(string VbName);

  /// <summary>Returns a string value containing data type information about a variable.</summary>
  /// <param name="Expression">Required. `Object` variable. If `Option Strict` is `Off`, you can pass a variable of any data type except a structure.</param>
  /// <returns>Returns a string value containing data type information about a variable.</returns>
  public static string TypeName(object Expression);

  /// <summary>Returns a string value containing the Visual Basic data type name of a variable.</summary>
  /// <param name="SystemName">Required. String variable containing a type name used by the common language runtime.</param>
  /// <returns>Returns a string value containing the Visual Basic data type name of a variable.</returns>
  public static string VbTypeName(string SystemName);
}
