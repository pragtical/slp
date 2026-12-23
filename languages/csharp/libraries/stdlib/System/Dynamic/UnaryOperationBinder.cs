using System.Dynamic;

/// <summary>Represents the unary dynamic operation at the call site, providing the binding semantic and the details about the operation.</summary>
public class UnaryOperationBinder : DynamicMetaObjectBinder {

  /// <summary>The unary operation kind.</summary>
  /// <returns>The object of the `System.Linq.Expressions.ExpressionType` that represents the unary operation kind.</returns>
  public ExpressionType Operation { get; }

  /// <summary>The result type of the operation.</summary>
  /// <returns>The `System.Type` object representing the result type of the operation.</returns>
  public Type ReturnType { get; }

  /// <summary>Performs the binding of the dynamic unary operation.</summary>
  /// <param name="target">The target of the dynamic operation.</param>
  /// <param name="args">An array of arguments of the dynamic operation.</param>
  /// <returns>The `System.Dynamic.DynamicMetaObject` representing the result of the binding.</returns>
  public DynamicMetaObject Bind(DynamicMetaObject target, DynamicMetaObject[] args);

  /// <summary>Performs the binding of the unary dynamic operation if the target dynamic object cannot bind.</summary>
  /// <param name="target">The target of the dynamic unary operation.</param>
  /// <returns>The `System.Dynamic.DynamicMetaObject` representing the result of the binding.</returns>
  public DynamicMetaObject FallbackUnaryOperation(DynamicMetaObject target);

  /// <summary>Performs the binding of the unary dynamic operation if the target dynamic object cannot bind.</summary>
  /// <param name="target">The target of the dynamic unary operation.</param>
  /// <param name="errorSuggestion">The binding result in case the binding fails, or null.</param>
  /// <returns>The `System.Dynamic.DynamicMetaObject` representing the result of the binding.</returns>
  public DynamicMetaObject FallbackUnaryOperation(DynamicMetaObject target, DynamicMetaObject errorSuggestion);
}
