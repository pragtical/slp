using System.Dynamic;

/// <summary>The dynamic call site binder that participates in the `System.Dynamic.DynamicMetaObject` binding protocol.</summary>
public class DynamicMetaObjectBinder : CallSiteBinder {

  /// <summary>The result type of the operation.</summary>
  /// <returns>The `System.Type` object representing the result type of the operation.</returns>
  public Type ReturnType { get; }

  /// <summary>When overridden in the derived class, performs the binding of the dynamic operation.</summary>
  /// <param name="target">The target of the dynamic operation.</param>
  /// <param name="args">An array of arguments of the dynamic operation.</param>
  /// <returns>The `System.Dynamic.DynamicMetaObject` representing the result of the binding.</returns>
  public DynamicMetaObject Bind(DynamicMetaObject target, DynamicMetaObject[] args);

  /// <summary>Performs the runtime binding of the dynamic operation on a set of arguments.</summary>
  /// <param name="args">An array of arguments to the dynamic operation.</param>
  /// <param name="parameters">The array of `System.Linq.Expressions.ParameterExpression` instances that represent the parameters of the call site in the binding process.</param>
  /// <param name="returnLabel">A LabelTarget used to return the result of the dynamic binding.</param>
  /// <returns>An Expression that performs tests on the dynamic operation arguments, and performs the dynamic operation if the tests are valid. If the tests fail on subsequent occurrences of the dynamic operation, Bind will be called again to produce a new `System.Linq.Expressions.Expression` for the new argument types.</returns>
  public Expression Bind(object[] args, ReadOnlyCollection<ParameterExpression> parameters, LabelTarget returnLabel);

  /// <summary>Defers the binding of the operation until later time when the runtime values of all dynamic operation arguments have been computed.</summary>
  /// <param name="target">The target of the dynamic operation.</param>
  /// <param name="args">An array of arguments of the dynamic operation.</param>
  /// <returns>The `System.Dynamic.DynamicMetaObject` representing the result of the binding.</returns>
  public DynamicMetaObject Defer(DynamicMetaObject target, params DynamicMetaObject[] args);

  /// <summary>Defers the binding of the operation until later time when the runtime values of all dynamic operation arguments have been computed.</summary>
  /// <param name="args">An array of arguments of the dynamic operation.</param>
  /// <returns>The `System.Dynamic.DynamicMetaObject` representing the result of the binding.</returns>
  public DynamicMetaObject Defer(params DynamicMetaObject[] args);

  /// <summary>Gets an expression that will cause the binding to be updated. It indicates that the expression's binding is no longer valid. This is typically used when the "version" of a dynamic object has changed.</summary>
  /// <param name="type">The `System.Linq.Expressions.Expression.Type` property of the resulting expression; any type is allowed.</param>
  /// <returns>The update expression.</returns>
  public Expression GetUpdateExpression(Type type);
}
