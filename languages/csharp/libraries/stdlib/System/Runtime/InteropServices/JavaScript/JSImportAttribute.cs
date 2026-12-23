using System.Runtime.InteropServices.JavaScript;

/// <summary>Indicates that the JSImport source generator should create a managed wrapper to invoke a specific imported JavaScript function and marshal its arguments, return values, and exceptions.</summary>
public class JSImportAttribute : Attribute {

  /// <summary>Gets the name of the target JavaScript function. This name will be used as a key to locate the function in the module.</summary>
  public string FunctionName { get; }

  /// <summary>Gets the globally unique identifier of the ES6 module, if any, that contains the function. The module must be loaded via `System.Runtime.InteropServices.JavaScript.JSHost.ImportAsync(System.String,System.String,System.Threading.CancellationToken)` before any attempt to invoke the function.</summary>
  public string ModuleName { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.JavaScript.JSImportAttribute` class.</summary>
  /// <param name="functionName">The name of the function to be bound in the module. Use dots for nested objects.</param>
  public JSImportAttribute(string functionName);

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.JavaScript.JSImportAttribute` class.</summary>
  /// <param name="functionName">The name of the target JavaScript function. This name will be used as a key to locate the function in the module. Functions nested inside of objects can be referred to by using the dot operator to connect one or more names.</param>
  /// <param name="moduleName">Globally unique identifier of the ES6 module, if any, that contains the function. The module must be loaded via `System.Runtime.InteropServices.JavaScript.JSHost.ImportAsync(System.String,System.String,System.Threading.CancellationToken)` before any attempt to invoke the function.</param>
  public JSImportAttribute(string functionName, string moduleName);
}
