using System.Runtime.InteropServices.JavaScript;

/// <summary>Use `JSFunctionBinding` from `System.Runtime.InteropServices.JavaScript.JSFunctionBinding`.</summary>
public class JSFunctionBinding {

  /// <summary>Call `JSFunctionBinding.InvokeJS(signature, arguments)`.</summary>
  public static void InvokeJS(JSFunctionBinding signature, Span<JSMarshalerArgument> arguments);

  /// <summary>Call `JSFunctionBinding.BindJSFunction(functionName, moduleName, signatures)` to obtain a `JSFunctionBinding` value.</summary>
  public static JSFunctionBinding BindJSFunction(string functionName, string moduleName, ReadOnlySpan<JSMarshalerType> signatures);

  /// <summary>Call `JSFunctionBinding.BindManagedFunction(fullyQualifiedName, signatureHash, signatures)` to obtain a `JSFunctionBinding` value.</summary>
  public static JSFunctionBinding BindManagedFunction(string fullyQualifiedName, int signatureHash, ReadOnlySpan<JSMarshalerType> signatures);
}
