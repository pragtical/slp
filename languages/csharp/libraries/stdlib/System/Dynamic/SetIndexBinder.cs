using System.Dynamic;

/// <summary>Represents the dynamic set index operation at the call site, providing the binding semantic and the details about the operation.</summary>
public class SetIndexBinder : DynamicMetaObjectBinder {

  /// <summary>Gets the signature of the arguments at the call site.</summary>
  /// <returns>The signature of the arguments at the call site.</returns>
  public CallInfo CallInfo { get; }

  /// <summary>The result type of the operation.</summary>
  /// <returns>The `System.Type` object representing the result type of the operation.</returns>
  public Type ReturnType { get; }

  /// <summary>Performs the binding of the dynamic set index operation.</summary>
  /// <param name="target">The target of the dynamic set index operation.</param>
  /// <param name="args">An array of arguments of the dynamic set index operation.</param>
  /// <returns>The `System.Dynamic.DynamicMetaObject` representing the result of the binding.</returns>
  public DynamicMetaObject Bind(DynamicMetaObject target, DynamicMetaObject[] args);

  /// <summary>Performs the binding of the dynamic set index operation if the target dynamic object cannot bind.</summary>
  /// <param name="target">The target of the dynamic set index operation.</param>
  /// <param name="indexes">The arguments of the dynamic set index operation.</param>
  /// <param name="value">The value to set to the collection.</param>
  /// <returns>The `System.Dynamic.DynamicMetaObject` representing the result of the binding.</returns>
  public DynamicMetaObject FallbackSetIndex(DynamicMetaObject target, DynamicMetaObject[] indexes, DynamicMetaObject value);

  /// <summary>When overridden in the derived class, performs the binding of the dynamic set index operation if the target dynamic object cannot bind.</summary>
  /// <param name="target">The target of the dynamic set index operation.</param>
  /// <param name="indexes">The arguments of the dynamic set index operation.</param>
  /// <param name="value">The value to set to the collection.</param>
  /// <param name="errorSuggestion">The binding result to use if binding fails, or null.</param>
  /// <returns>The `System.Dynamic.DynamicMetaObject` representing the result of the binding.</returns>
  public DynamicMetaObject FallbackSetIndex(DynamicMetaObject target, DynamicMetaObject[] indexes, DynamicMetaObject value, DynamicMetaObject errorSuggestion);
}
