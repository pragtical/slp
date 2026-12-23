using System.Linq.Expressions;

/// <summary>Represents a dynamic operation.</summary>
public class DynamicExpression : Expression {

  /// <summary>Gets the arguments to the dynamic operation.</summary>
  /// <returns>The read-only collections containing the arguments to the dynamic operation.</returns>
  public ReadOnlyCollection<Expression> Arguments { get; }

  /// <summary>Gets the `System.Runtime.CompilerServices.CallSiteBinder`, which determines the run-time behavior of the dynamic site.</summary>
  /// <returns>The `System.Runtime.CompilerServices.CallSiteBinder`, which determines the run-time behavior of the dynamic site.</returns>
  public CallSiteBinder Binder { get; }

  /// <summary>Gets the type of the delegate used by the `System.Runtime.CompilerServices.CallSite`.</summary>
  /// <returns>The `System.Type` object representing the type of the delegate used by the `System.Runtime.CompilerServices.CallSite`.</returns>
  public Type DelegateType { get; }

  /// <summary>Returns the node type of this expression. Extension nodes should return `System.Linq.Expressions.ExpressionType.Extension` when overriding this method.</summary>
  /// <returns>The `System.Linq.Expressions.ExpressionType` of the expression.</returns>
  public ExpressionType NodeType { get; }

  /// <summary>Gets the static type of the expression that this `System.Linq.Expressions.Expression` represents.</summary>
  /// <returns>The `System.Linq.Expressions.DynamicExpression.Type` that represents the static type of the expression.</returns>
  public Type Type { get; }

  /// <summary>Creates a `System.Linq.Expressions.DynamicExpression` that represents a dynamic operation bound by the provided `System.Runtime.CompilerServices.CallSiteBinder`.</summary>
  /// <param name="binder">The runtime binder for the dynamic operation.</param>
  /// <param name="returnType">The result type of the dynamic expression.</param>
  /// <param name="arguments">The arguments to the dynamic operation.</param>
  /// <returns>A `System.Linq.Expressions.DynamicExpression` that has `System.Linq.Expressions.DynamicExpression.NodeType` equal to `System.Linq.Expressions.ExpressionType.Dynamic`, and has the `System.Linq.Expressions.DynamicExpression.Binder` and `System.Linq.Expressions.DynamicExpression.Arguments` set to the specified values.</returns>
  public static DynamicExpression Dynamic(CallSiteBinder binder, Type returnType, IEnumerable<Expression> arguments);

  /// <summary>Creates a `System.Linq.Expressions.DynamicExpression` that represents a dynamic operation bound by the provided `System.Runtime.CompilerServices.CallSiteBinder`.</summary>
  /// <param name="binder">The runtime binder for the dynamic operation.</param>
  /// <param name="returnType">The result type of the dynamic expression.</param>
  /// <param name="arg0">The first argument to the dynamic operation.</param>
  /// <returns>A `System.Linq.Expressions.DynamicExpression` that has `System.Linq.Expressions.DynamicExpression.NodeType` equal to `System.Linq.Expressions.ExpressionType.Dynamic`, and has the `System.Linq.Expressions.DynamicExpression.Binder` and `System.Linq.Expressions.DynamicExpression.Arguments` set to the specified values.</returns>
  public static DynamicExpression Dynamic(CallSiteBinder binder, Type returnType, Expression arg0);

  /// <summary>Creates a `System.Linq.Expressions.DynamicExpression` that represents a dynamic operation bound by the provided `System.Runtime.CompilerServices.CallSiteBinder`.</summary>
  /// <param name="binder">The runtime binder for the dynamic operation.</param>
  /// <param name="returnType">The result type of the dynamic expression.</param>
  /// <param name="arg0">The first argument to the dynamic operation.</param>
  /// <param name="arg1">The second argument to the dynamic operation.</param>
  /// <returns>A `System.Linq.Expressions.DynamicExpression` that has `System.Linq.Expressions.DynamicExpression.NodeType` equal to `System.Linq.Expressions.ExpressionType.Dynamic`, and has the `System.Linq.Expressions.DynamicExpression.Binder` and `System.Linq.Expressions.DynamicExpression.Arguments` set to the specified values.</returns>
  public static DynamicExpression Dynamic(CallSiteBinder binder, Type returnType, Expression arg0, Expression arg1);

  /// <summary>Creates a `System.Linq.Expressions.DynamicExpression` that represents a dynamic operation bound by the provided `System.Runtime.CompilerServices.CallSiteBinder`.</summary>
  /// <param name="binder">The runtime binder for the dynamic operation.</param>
  /// <param name="returnType">The result type of the dynamic expression.</param>
  /// <param name="arg0">The first argument to the dynamic operation.</param>
  /// <param name="arg1">The second argument to the dynamic operation.</param>
  /// <param name="arg2">The third argument to the dynamic operation.</param>
  /// <returns>A `System.Linq.Expressions.DynamicExpression` that has `System.Linq.Expressions.DynamicExpression.NodeType` equal to `System.Linq.Expressions.ExpressionType.Dynamic`, and has the `System.Linq.Expressions.DynamicExpression.Binder` and `System.Linq.Expressions.DynamicExpression.Arguments` set to the specified values.</returns>
  public static DynamicExpression Dynamic(CallSiteBinder binder, Type returnType, Expression arg0, Expression arg1, Expression arg2);

  /// <summary>Creates a `System.Linq.Expressions.DynamicExpression` that represents a dynamic operation bound by the provided `System.Runtime.CompilerServices.CallSiteBinder`.</summary>
  /// <param name="binder">The runtime binder for the dynamic operation.</param>
  /// <param name="returnType">The result type of the dynamic expression.</param>
  /// <param name="arg0">The first argument to the dynamic operation.</param>
  /// <param name="arg1">The second argument to the dynamic operation.</param>
  /// <param name="arg2">The third argument to the dynamic operation.</param>
  /// <param name="arg3">The fourth argument to the dynamic operation.</param>
  /// <returns>A `System.Linq.Expressions.DynamicExpression` that has `System.Linq.Expressions.DynamicExpression.NodeType` equal to `System.Linq.Expressions.ExpressionType.Dynamic`, and has the `System.Linq.Expressions.DynamicExpression.Binder` and `System.Linq.Expressions.DynamicExpression.Arguments` set to the specified values.</returns>
  public static DynamicExpression Dynamic(CallSiteBinder binder, Type returnType, Expression arg0, Expression arg1, Expression arg2, Expression arg3);

  /// <summary>Creates a `System.Linq.Expressions.DynamicExpression` that represents a dynamic operation bound by the provided `System.Runtime.CompilerServices.CallSiteBinder`.</summary>
  /// <param name="binder">The runtime binder for the dynamic operation.</param>
  /// <param name="returnType">The result type of the dynamic expression.</param>
  /// <param name="arguments">The arguments to the dynamic operation.</param>
  /// <returns>A `System.Linq.Expressions.DynamicExpression` that has `System.Linq.Expressions.DynamicExpression.NodeType` equal to `System.Linq.Expressions.ExpressionType.Dynamic`, and has the `System.Linq.Expressions.DynamicExpression.Binder` and `System.Linq.Expressions.DynamicExpression.Arguments` set to the specified values.</returns>
  public static DynamicExpression Dynamic(CallSiteBinder binder, Type returnType, params Expression[] arguments);

  /// <summary>Creates a `System.Linq.Expressions.DynamicExpression` that represents a dynamic operation bound by the provided `System.Runtime.CompilerServices.CallSiteBinder`.</summary>
  /// <param name="delegateType">The type of the delegate used by the `System.Runtime.CompilerServices.CallSite`.</param>
  /// <param name="binder">The runtime binder for the dynamic operation.</param>
  /// <param name="arguments">The arguments to the dynamic operation.</param>
  /// <returns>A `System.Linq.Expressions.DynamicExpression` that has `System.Linq.Expressions.DynamicExpression.NodeType` equal to `System.Linq.Expressions.ExpressionType.Dynamic`, and has the `System.Linq.Expressions.DynamicExpression.DelegateType`, `System.Linq.Expressions.DynamicExpression.Binder`, and `System.Linq.Expressions.DynamicExpression.Arguments` set to the specified values.</returns>
  public static DynamicExpression MakeDynamic(Type delegateType, CallSiteBinder binder, IEnumerable<Expression> arguments);

  /// <summary>Creates a `System.Linq.Expressions.DynamicExpression` that represents a dynamic operation bound by the provided `System.Runtime.CompilerServices.CallSiteBinder` and one argument.</summary>
  /// <param name="delegateType">The type of the delegate used by the `System.Runtime.CompilerServices.CallSite`.</param>
  /// <param name="binder">The runtime binder for the dynamic operation.</param>
  /// <param name="arg0">The argument to the dynamic operation.</param>
  /// <returns>A `System.Linq.Expressions.DynamicExpression` that has `System.Linq.Expressions.DynamicExpression.NodeType` equal to `System.Linq.Expressions.ExpressionType.Dynamic`, and has the `System.Linq.Expressions.DynamicExpression.DelegateType`, `System.Linq.Expressions.DynamicExpression.Binder`, and `System.Linq.Expressions.DynamicExpression.Arguments` set to the specified values.</returns>
  public static DynamicExpression MakeDynamic(Type delegateType, CallSiteBinder binder, Expression arg0);

  /// <summary>Creates a `System.Linq.Expressions.DynamicExpression` that represents a dynamic operation bound by the provided `System.Runtime.CompilerServices.CallSiteBinder` and two arguments.</summary>
  /// <param name="delegateType">The type of the delegate used by the `System.Runtime.CompilerServices.CallSite`.</param>
  /// <param name="binder">The runtime binder for the dynamic operation.</param>
  /// <param name="arg0">The first argument to the dynamic operation.</param>
  /// <param name="arg1">The second argument to the dynamic operation.</param>
  /// <returns>A `System.Linq.Expressions.DynamicExpression` that has `System.Linq.Expressions.DynamicExpression.NodeType` equal to `System.Linq.Expressions.ExpressionType.Dynamic`, and has the `System.Linq.Expressions.DynamicExpression.DelegateType`, `System.Linq.Expressions.DynamicExpression.Binder`, and `System.Linq.Expressions.DynamicExpression.Arguments` set to the specified values.</returns>
  public static DynamicExpression MakeDynamic(Type delegateType, CallSiteBinder binder, Expression arg0, Expression arg1);

  /// <summary>Creates a `System.Linq.Expressions.DynamicExpression` that represents a dynamic operation bound by the provided `System.Runtime.CompilerServices.CallSiteBinder` and three arguments.</summary>
  /// <param name="delegateType">The type of the delegate used by the `System.Runtime.CompilerServices.CallSite`.</param>
  /// <param name="binder">The runtime binder for the dynamic operation.</param>
  /// <param name="arg0">The first argument to the dynamic operation.</param>
  /// <param name="arg1">The second argument to the dynamic operation.</param>
  /// <param name="arg2">The third argument to the dynamic operation.</param>
  /// <returns>A `System.Linq.Expressions.DynamicExpression` that has `System.Linq.Expressions.DynamicExpression.NodeType` equal to `System.Linq.Expressions.ExpressionType.Dynamic`, and has the `System.Linq.Expressions.DynamicExpression.DelegateType`, `System.Linq.Expressions.DynamicExpression.Binder`, and `System.Linq.Expressions.DynamicExpression.Arguments` set to the specified values.</returns>
  public static DynamicExpression MakeDynamic(Type delegateType, CallSiteBinder binder, Expression arg0, Expression arg1, Expression arg2);

  /// <summary>Creates a `System.Linq.Expressions.DynamicExpression` that represents a dynamic operation bound by the provided `System.Runtime.CompilerServices.CallSiteBinder` and four arguments.</summary>
  /// <param name="delegateType">The type of the delegate used by the `System.Runtime.CompilerServices.CallSite`.</param>
  /// <param name="binder">The runtime binder for the dynamic operation.</param>
  /// <param name="arg0">The first argument to the dynamic operation.</param>
  /// <param name="arg1">The second argument to the dynamic operation.</param>
  /// <param name="arg2">The third argument to the dynamic operation.</param>
  /// <param name="arg3">The fourth argument to the dynamic operation.</param>
  /// <returns>A `System.Linq.Expressions.DynamicExpression` that has `System.Linq.Expressions.DynamicExpression.NodeType` equal to `System.Linq.Expressions.ExpressionType.Dynamic`, and has the `System.Linq.Expressions.DynamicExpression.DelegateType`, `System.Linq.Expressions.DynamicExpression.Binder`, and `System.Linq.Expressions.DynamicExpression.Arguments` set to the specified values.</returns>
  public static DynamicExpression MakeDynamic(Type delegateType, CallSiteBinder binder, Expression arg0, Expression arg1, Expression arg2, Expression arg3);

  /// <summary>Creates a `System.Linq.Expressions.DynamicExpression` that represents a dynamic operation bound by the provided `System.Runtime.CompilerServices.CallSiteBinder`.</summary>
  /// <param name="delegateType">The type of the delegate used by the `System.Runtime.CompilerServices.CallSite`.</param>
  /// <param name="binder">The runtime binder for the dynamic operation.</param>
  /// <param name="arguments">The arguments to the dynamic operation.</param>
  /// <returns>A `System.Linq.Expressions.DynamicExpression` that has `System.Linq.Expressions.DynamicExpression.NodeType` equal to `System.Linq.Expressions.ExpressionType.Dynamic`, and has the `System.Linq.Expressions.DynamicExpression.DelegateType`, `System.Linq.Expressions.DynamicExpression.Binder`, and `System.Linq.Expressions.DynamicExpression.Arguments` set to the specified values.</returns>
  public static DynamicExpression MakeDynamic(Type delegateType, CallSiteBinder binder, params Expression[] arguments);

  /// <summary>Compares the value sent to the parameter, `arguments`, to the `Arguments` property of the current instance of `DynamicExpression`. If the values of the parameter and the property are equal, the current instance is returned. If they are not equal, a new `DynamicExpression` instance is returned that is identical to the current instance except that the `Arguments` property is set to the value of parameter `arguments`.</summary>
  /// <param name="arguments">The `System.Linq.Expressions.DynamicExpression.Arguments` property of the result.</param>
  /// <returns>This expression if no children are changed or an expression with the updated children.</returns>
  public DynamicExpression Update(IEnumerable<Expression> arguments);
}
