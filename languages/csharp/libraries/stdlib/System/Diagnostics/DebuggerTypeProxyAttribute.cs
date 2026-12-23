using System.Diagnostics;

/// <summary>Specifies the display proxy for a type.</summary>
public class DebuggerTypeProxyAttribute : Attribute {

  /// <summary>Gets the type name of the proxy type.</summary>
  /// <returns>The type name of the proxy type.</returns>
  public string ProxyTypeName { get; }

  /// <summary>Gets or sets the target type for the attribute.</summary>
  /// <exception cref="T:System.ArgumentNullException">`System.Diagnostics.DebuggerTypeProxyAttribute.Target` is set to `null`.</exception>
  /// <returns>The target type for the attribute.</returns>
  public Type Target { get; set; }

  /// <summary>Gets or sets the name of the target type.</summary>
  /// <returns>The name of the target type.</returns>
  public string TargetTypeName { get; set; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.DebuggerTypeProxyAttribute` class using the type name of the proxy.</summary>
  /// <param name="typeName">The type name of the proxy type.</param>
  public DebuggerTypeProxyAttribute(string typeName);

  /// <summary>Initializes a new instance of the `System.Diagnostics.DebuggerTypeProxyAttribute` class using the type of the proxy.</summary>
  /// <param name="type">The proxy type.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  public DebuggerTypeProxyAttribute(Type type);
}
