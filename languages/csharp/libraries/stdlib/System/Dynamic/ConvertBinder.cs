using System.Dynamic;

/// <summary>Represents the convert dynamic operation at the call site, providing the binding semantic and the details about the operation.</summary>
public class ConvertBinder : DynamicMetaObjectBinder {

  /// <summary>Gets the value indicating if the conversion should consider explicit conversions.</summary>
  /// <returns>`true` if there is an explicit conversion; otherwise, `false`.</returns>
  public bool Explicit { get; }

  /// <summary>The result type of the operation.</summary>
  /// <returns>The `System.Type` object representing the result type of the operation.</returns>
  public Type ReturnType { get; }

  /// <summary>The type to convert to.</summary>
  /// <returns>The `System.Type` object that represents the type to convert to.</returns>
  public Type Type { get; }

  /// <summary>Performs the binding of the dynamic convert operation.</summary>
  /// <param name="target">The target of the dynamic convert operation.</param>
  /// <param name="args">An array of arguments of the dynamic convert operation.</param>
  /// <returns>The `System.Dynamic.DynamicMetaObject` representing the result of the binding.</returns>
  public DynamicMetaObject Bind(DynamicMetaObject target, DynamicMetaObject[] args);

  /// <summary>Performs the binding of the dynamic convert operation if the target dynamic object cannot bind.</summary>
  /// <param name="target">The target of the dynamic convert operation.</param>
  /// <returns>The `System.Dynamic.DynamicMetaObject` representing the result of the binding.</returns>
  public DynamicMetaObject FallbackConvert(DynamicMetaObject target);

  /// <summary>When overridden in the derived class, performs the binding of the dynamic convert operation if the target dynamic object cannot bind.</summary>
  /// <param name="target">The target of the dynamic convert operation.</param>
  /// <param name="errorSuggestion">The binding result to use if binding fails, or null.</param>
  /// <returns>The `System.Dynamic.DynamicMetaObject` representing the result of the binding.</returns>
  public DynamicMetaObject FallbackConvert(DynamicMetaObject target, DynamicMetaObject errorSuggestion);
}
