using System.Dynamic;

/// <summary>Represents the dynamic delete index operation at the call site, providing the binding semantic and the details about the operation.</summary>
public class DeleteIndexBinder : DynamicMetaObjectBinder {

  /// <summary>Gets the signature of the arguments at the call site.</summary>
  /// <returns>The signature of the arguments at the call site.</returns>
  public CallInfo CallInfo { get; }

  /// <summary>The result type of the operation.</summary>
  /// <returns>The `System.Type` object representing the result type of the operation.</returns>
  public Type ReturnType { get; }

  /// <summary>Performs the binding of the dynamic delete index operation.</summary>
  /// <param name="target">The target of the dynamic delete index operation.</param>
  /// <param name="args">An array of arguments of the dynamic delete index operation.</param>
  /// <returns>The `System.Dynamic.DynamicMetaObject` representing the result of the binding.</returns>
  public DynamicMetaObject Bind(DynamicMetaObject target, DynamicMetaObject[] args);

  /// <summary>Performs the binding of the dynamic delete index operation if the target dynamic object cannot bind.</summary>
  /// <param name="target">The target of the dynamic delete index operation.</param>
  /// <param name="indexes">The arguments of the dynamic delete index operation.</param>
  /// <returns>The `System.Dynamic.DynamicMetaObject` representing the result of the binding.</returns>
  public DynamicMetaObject FallbackDeleteIndex(DynamicMetaObject target, DynamicMetaObject[] indexes);

  /// <summary>When overridden in the derived class, performs the binding of the dynamic delete index operation if the target dynamic object cannot bind.</summary>
  /// <param name="target">The target of the dynamic delete index operation.</param>
  /// <param name="indexes">The arguments of the dynamic delete index operation.</param>
  /// <param name="errorSuggestion">The binding result to use if binding fails, or null.</param>
  /// <returns>The `System.Dynamic.DynamicMetaObject` representing the result of the binding.</returns>
  public DynamicMetaObject FallbackDeleteIndex(DynamicMetaObject target, DynamicMetaObject[] indexes, DynamicMetaObject errorSuggestion);
}
