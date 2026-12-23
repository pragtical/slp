using System.Linq.Expressions;

/// <summary>Provides the base class from which the classes that represent expression tree nodes are derived. It also contains `static` (`Shared` in Visual Basic) factory methods to create the various node types. This is an `abstract` class.</summary>
public class Expression {

  /// <summary>Indicates that the node can be reduced to a simpler node. If this returns true, Reduce() can be called to produce the reduced form.</summary>
  /// <returns>`true` if the node can be reduced; otherwise, `false`.</returns>
  public bool CanReduce { get; }

  /// <summary>Gets the node type of this `System.Linq.Expressions.Expression`.</summary>
  /// <returns>One of the `System.Linq.Expressions.ExpressionType` values.</returns>
  public ExpressionType NodeType { get; }

  /// <summary>Gets the static type of the expression that this `System.Linq.Expressions.Expression` represents.</summary>
  /// <returns>The `System.Type` that represents the static type of the expression.</returns>
  public Type Type { get; }

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents an arithmetic addition operation that does not have overflow checking.</summary>
  /// <param name="left">A `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">A `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The addition operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Add` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression Add(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents an arithmetic addition operation that does not have overflow checking. The implementing method can be specified.</summary>
  /// <param name="left">A `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">A `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`method` is not `null` and the method it represents returns `void`, is not `static` (`Shared` in Visual Basic), or does not take exactly two arguments.</exception>
  /// <exception cref="T:System.InvalidOperationException">`method` is `null` and the addition operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Add` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right` and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression Add(Expression left, Expression right, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents an addition assignment operation that does not have overflow checking.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.AddAssign` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression AddAssign(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents an addition assignment operation that does not have overflow checking.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.AddAssign` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression AddAssign(Expression left, Expression right, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents an addition assignment operation that does not have overflow checking.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <param name="conversion">A `System.Linq.Expressions.LambdaExpression` to set the `System.Linq.Expressions.BinaryExpression.Conversion` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.AddAssign` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, `System.Linq.Expressions.BinaryExpression.Method`, and `System.Linq.Expressions.BinaryExpression.Conversion` properties set to the specified values.</returns>
  public static BinaryExpression AddAssign(Expression left, Expression right, MethodInfo method, LambdaExpression conversion);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents an addition assignment operation that has overflow checking.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.AddAssignChecked` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression AddAssignChecked(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents an addition assignment operation that has overflow checking.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.AddAssignChecked` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression AddAssignChecked(Expression left, Expression right, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents an addition assignment operation that has overflow checking.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <param name="conversion">A `System.Linq.Expressions.LambdaExpression` to set the `System.Linq.Expressions.BinaryExpression.Conversion` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.AddAssignChecked` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, `System.Linq.Expressions.BinaryExpression.Method`, and `System.Linq.Expressions.BinaryExpression.Conversion` properties set to the specified values.</returns>
  public static BinaryExpression AddAssignChecked(Expression left, Expression right, MethodInfo method, LambdaExpression conversion);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents an arithmetic addition operation that has overflow checking.</summary>
  /// <param name="left">A `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">A `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The addition operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.AddChecked` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression AddChecked(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents an arithmetic addition operation that has overflow checking. The implementing method can be specified.</summary>
  /// <param name="left">A `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">A `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`method` is not `null` and the method it represents returns `void`, is not `static` (`Shared` in Visual Basic), or does not take exactly two arguments.</exception>
  /// <exception cref="T:System.InvalidOperationException">`method` is `null` and the addition operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.AddChecked` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right` and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression AddChecked(Expression left, Expression right, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a bitwise `AND` operation.</summary>
  /// <param name="left">A `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">A `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The bitwise `AND` operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.And` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression And(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a bitwise `AND` operation. The implementing method can be specified.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`method` is not `null` and the method it represents returns `void`, is not `static` (`Shared` in Visual Basic), or does not take exactly two arguments.</exception>
  /// <exception cref="T:System.InvalidOperationException">`method` is `null` and the bitwise `AND` operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.And` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression And(Expression left, Expression right, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a conditional `AND` operation that evaluates the second operand only if the first operand evaluates to `true`.</summary>
  /// <param name="left">A `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">A `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The bitwise `AND` operator is not defined for `left`.Type and `right`.Type. -or- `left`.Type and `right`.Type are not the same Boolean type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.AndAlso` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression AndAlso(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a conditional `AND` operation that evaluates the second operand only if the first operand is resolved to true. The implementing method can be specified.</summary>
  /// <param name="left">A `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">A `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`method` is not `null` and the method it represents returns `void`, is not `static` (`Shared` in Visual Basic), or does not take exactly two arguments.</exception>
  /// <exception cref="T:System.InvalidOperationException">`method` is `null` and the bitwise `AND` operator is not defined for `left`.Type and `right`.Type. -or- `method` is `null` and `left`.Type and `right`.Type are not the same Boolean type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.AndAlso` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression AndAlso(Expression left, Expression right, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a bitwise AND assignment operation.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.AndAssign` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression AndAssign(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a bitwise AND assignment operation.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.AndAssign` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression AndAssign(Expression left, Expression right, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a bitwise AND assignment operation.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <param name="conversion">A `System.Linq.Expressions.LambdaExpression` to set the `System.Linq.Expressions.BinaryExpression.Conversion` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.AndAssign` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, `System.Linq.Expressions.BinaryExpression.Method`, and `System.Linq.Expressions.BinaryExpression.Conversion` properties set to the specified values.</returns>
  public static BinaryExpression AndAssign(Expression left, Expression right, MethodInfo method, LambdaExpression conversion);

  /// <summary>Creates an `System.Linq.Expressions.IndexExpression` to access a multidimensional array.</summary>
  /// <param name="array">An expression that represents the multidimensional array.</param>
  /// <param name="indexes">An `System.Collections.Generic.IEnumerable` containing expressions used to index the array.</param>
  /// <returns>The created `System.Linq.Expressions.IndexExpression`.</returns>
  public static IndexExpression ArrayAccess(Expression array, IEnumerable<Expression> indexes);

  /// <summary>Creates an `System.Linq.Expressions.IndexExpression` to access an array.</summary>
  /// <param name="array">An expression representing the array to index.</param>
  /// <param name="indexes">An array that contains expressions used to index the array.</param>
  /// <returns>The created `System.Linq.Expressions.IndexExpression`.</returns>
  public static IndexExpression ArrayAccess(Expression array, params Expression[] indexes);

  /// <summary>Creates a `System.Linq.Expressions.MethodCallExpression` that represents applying an array index operator to an array of rank more than one.</summary>
  /// <param name="array">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.MethodCallExpression.Object` property equal to.</param>
  /// <param name="indexes">An `System.Collections.Generic.IEnumerable` that contains `System.Linq.Expressions.Expression` objects to use to populate the `System.Linq.Expressions.MethodCallExpression.Arguments` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` or `indexes` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`array`.Type does not represent an array type. -or- The rank of `array`.Type does not match the number of elements in `indexes`. -or- The `System.Linq.Expressions.Expression.Type` property of one or more elements of `indexes` does not represent the `System.Int32` type.</exception>
  /// <returns>A `System.Linq.Expressions.MethodCallExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Call` and the `System.Linq.Expressions.MethodCallExpression.Object` and `System.Linq.Expressions.MethodCallExpression.Arguments` properties set to the specified values.</returns>
  public static MethodCallExpression ArrayIndex(Expression array, IEnumerable<Expression> indexes);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents applying an array index operator to an array of rank one.</summary>
  /// <param name="array">A `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="index">A `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` or `index` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`array`.Type does not represent an array type. -or- `array`.Type represents an array type whose rank is not 1. -or- `index`.Type does not represent the `System.Int32` type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.ArrayIndex` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression ArrayIndex(Expression array, Expression index);

  /// <summary>Creates a `System.Linq.Expressions.MethodCallExpression` that represents applying an array index operator to a multidimensional array.</summary>
  /// <param name="array">An array of `System.Linq.Expressions.Expression` instances - indexes for the array index operation.</param>
  /// <param name="indexes">An array of `System.Linq.Expressions.Expression` objects to use to populate the `System.Linq.Expressions.MethodCallExpression.Arguments` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` or `indexes` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`array`.Type does not represent an array type. -or- The rank of `array`.Type does not match the number of elements in `indexes`. -or- The `System.Linq.Expressions.Expression.Type` property of one or more elements of `indexes` does not represent the `System.Int32` type.</exception>
  /// <returns>A `System.Linq.Expressions.MethodCallExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Call` and the `System.Linq.Expressions.MethodCallExpression.Object` and `System.Linq.Expressions.MethodCallExpression.Arguments` properties set to the specified values.</returns>
  public static MethodCallExpression ArrayIndex(Expression array, params Expression[] indexes);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that represents an expression for obtaining the length of a one-dimensional array.</summary>
  /// <param name="array">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.UnaryExpression.Operand` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`array`.Type does not represent an array type.</exception>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.ArrayLength` and the `System.Linq.Expressions.UnaryExpression.Operand` property equal to `array`.</returns>
  public static UnaryExpression ArrayLength(Expression array);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents an assignment operation.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Assign` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression Assign(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.MemberAssignment` that represents the initialization of a field or property.</summary>
  /// <param name="member">A `System.Reflection.MemberInfo` to set the `System.Linq.Expressions.MemberBinding.Member` property equal to.</param>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.MemberAssignment.Expression` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`member` or `expression` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`member` does not represent a field or property. -or- The property represented by `member` does not have a `set` accessor. -or- `expression`.Type is not assignable to the type of the field or property that `member` represents.</exception>
  /// <returns>A `System.Linq.Expressions.MemberAssignment` that has `System.Linq.Expressions.MemberBinding.BindingType` equal to `System.Linq.Expressions.MemberBindingType.Assignment` and the `System.Linq.Expressions.MemberBinding.Member` and `System.Linq.Expressions.MemberAssignment.Expression` properties set to the specified values.</returns>
  public static MemberAssignment Bind(MemberInfo member, Expression expression);

  /// <summary>Creates a `System.Linq.Expressions.MemberAssignment` that represents the initialization of a member by using a property accessor method.</summary>
  /// <param name="propertyAccessor">A `System.Reflection.MethodInfo` that represents a property accessor method.</param>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.MemberAssignment.Expression` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`propertyAccessor` or `expression` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`propertyAccessor` does not represent a property accessor method. -or- The property accessed by `propertyAccessor` does not have a `set` accessor. -or- `expression`.Type is not assignable to the type of the field or property that the member represents.</exception>
  /// <returns>A `System.Linq.Expressions.MemberAssignment` that has the `System.Linq.Expressions.MemberBinding.BindingType` property equal to `System.Linq.Expressions.MemberBindingType.Assignment`, the `System.Linq.Expressions.MemberBinding.Member` property set to the `System.Reflection.PropertyInfo` that represents the property accessed in `propertyAccessor`, and the `System.Linq.Expressions.MemberAssignment.Expression` property set to `expression`.</returns>
  public static MemberAssignment Bind(MethodInfo propertyAccessor, Expression expression);

  /// <summary>Creates a `System.Linq.Expressions.BlockExpression` that contains the given expressions and has no variables.</summary>
  /// <param name="expressions">The expressions in the block.</param>
  /// <returns>The created `System.Linq.Expressions.BlockExpression`.</returns>
  public static BlockExpression Block(IEnumerable<Expression> expressions);

  /// <summary>Creates a `System.Linq.Expressions.BlockExpression` that contains the given variables and expressions.</summary>
  /// <param name="variables">The variables in the block.</param>
  /// <param name="expressions">The expressions in the block.</param>
  /// <returns>The created `System.Linq.Expressions.BlockExpression`.</returns>
  public static BlockExpression Block(IEnumerable<ParameterExpression> variables, IEnumerable<Expression> expressions);

  /// <summary>Creates a `System.Linq.Expressions.BlockExpression` that contains the given variables and expressions.</summary>
  /// <param name="variables">The variables in the block.</param>
  /// <param name="expressions">The expressions in the block.</param>
  /// <returns>The created `System.Linq.Expressions.BlockExpression`.</returns>
  public static BlockExpression Block(IEnumerable<ParameterExpression> variables, params Expression[] expressions);

  /// <summary>Creates a `System.Linq.Expressions.BlockExpression` that contains two expressions and has no variables.</summary>
  /// <param name="arg0">The first expression in the block.</param>
  /// <param name="arg1">The second expression in the block.</param>
  /// <returns>The created `System.Linq.Expressions.BlockExpression`.</returns>
  public static BlockExpression Block(Expression arg0, Expression arg1);

  /// <summary>Creates a `System.Linq.Expressions.BlockExpression` that contains three expressions and has no variables.</summary>
  /// <param name="arg0">The first expression in the block.</param>
  /// <param name="arg1">The second expression in the block.</param>
  /// <param name="arg2">The third expression in the block.</param>
  /// <returns>The created `System.Linq.Expressions.BlockExpression`.</returns>
  public static BlockExpression Block(Expression arg0, Expression arg1, Expression arg2);

  /// <summary>Creates a `System.Linq.Expressions.BlockExpression` that contains four expressions and has no variables.</summary>
  /// <param name="arg0">The first expression in the block.</param>
  /// <param name="arg1">The second expression in the block.</param>
  /// <param name="arg2">The third expression in the block.</param>
  /// <param name="arg3">The fourth expression in the block.</param>
  /// <returns>The created `System.Linq.Expressions.BlockExpression`.</returns>
  public static BlockExpression Block(Expression arg0, Expression arg1, Expression arg2, Expression arg3);

  /// <summary>Creates a `System.Linq.Expressions.BlockExpression` that contains five expressions and has no variables.</summary>
  /// <param name="arg0">The first expression in the block.</param>
  /// <param name="arg1">The second expression in the block.</param>
  /// <param name="arg2">The third expression in the block.</param>
  /// <param name="arg3">The fourth expression in the block.</param>
  /// <param name="arg4">The fifth expression in the block.</param>
  /// <returns>The created `System.Linq.Expressions.BlockExpression`.</returns>
  public static BlockExpression Block(Expression arg0, Expression arg1, Expression arg2, Expression arg3, Expression arg4);

  /// <summary>Creates a `System.Linq.Expressions.BlockExpression` that contains the given expressions and has no variables.</summary>
  /// <param name="expressions">The expressions in the block.</param>
  /// <returns>The created `System.Linq.Expressions.BlockExpression`.</returns>
  public static BlockExpression Block(params Expression[] expressions);

  /// <summary>Creates a `System.Linq.Expressions.BlockExpression` that contains the given expressions, has no variables and has specific result type.</summary>
  /// <param name="type">The result type of the block.</param>
  /// <param name="expressions">The expressions in the block.</param>
  /// <returns>The created `System.Linq.Expressions.BlockExpression`.</returns>
  public static BlockExpression Block(Type type, IEnumerable<Expression> expressions);

  /// <summary>Creates a `System.Linq.Expressions.BlockExpression` that contains the given variables and expressions.</summary>
  /// <param name="type">The result type of the block.</param>
  /// <param name="variables">The variables in the block.</param>
  /// <param name="expressions">The expressions in the block.</param>
  /// <returns>The created `System.Linq.Expressions.BlockExpression`.</returns>
  public static BlockExpression Block(Type type, IEnumerable<ParameterExpression> variables, IEnumerable<Expression> expressions);

  /// <summary>Creates a `System.Linq.Expressions.BlockExpression` that contains the given variables and expressions.</summary>
  /// <param name="type">The result type of the block.</param>
  /// <param name="variables">The variables in the block.</param>
  /// <param name="expressions">The expressions in the block.</param>
  /// <returns>The created `System.Linq.Expressions.BlockExpression`.</returns>
  public static BlockExpression Block(Type type, IEnumerable<ParameterExpression> variables, params Expression[] expressions);

  /// <summary>Creates a `System.Linq.Expressions.BlockExpression` that contains the given expressions, has no variables and has specific result type.</summary>
  /// <param name="type">The result type of the block.</param>
  /// <param name="expressions">The expressions in the block.</param>
  /// <returns>The created `System.Linq.Expressions.BlockExpression`.</returns>
  public static BlockExpression Block(Type type, params Expression[] expressions);

  /// <summary>Creates a `System.Linq.Expressions.GotoExpression` representing a break statement.</summary>
  /// <param name="target">The `System.Linq.Expressions.LabelTarget` that the `System.Linq.Expressions.GotoExpression` will jump to.</param>
  /// <returns>A `System.Linq.Expressions.GotoExpression` with `System.Linq.Expressions.GotoExpression.Kind` equal to Break, the `System.Linq.Expressions.GotoExpression.Target` property set to `target`, and a null value to be passed to the target label upon jumping.</returns>
  public static GotoExpression Break(LabelTarget target);

  /// <summary>Creates a `System.Linq.Expressions.GotoExpression` representing a break statement. The value passed to the label upon jumping can be specified.</summary>
  /// <param name="target">The `System.Linq.Expressions.LabelTarget` that the `System.Linq.Expressions.GotoExpression` will jump to.</param>
  /// <param name="value">The value that will be passed to the associated label upon jumping.</param>
  /// <returns>A `System.Linq.Expressions.GotoExpression` with `System.Linq.Expressions.GotoExpression.Kind` equal to Break, the `System.Linq.Expressions.GotoExpression.Target` property set to `target`, and `value` to be passed to the target label upon jumping.</returns>
  public static GotoExpression Break(LabelTarget target, Expression value);

  /// <summary>Creates a `System.Linq.Expressions.GotoExpression` representing a break statement with the specified type. The value passed to the label upon jumping can be specified.</summary>
  /// <param name="target">The `System.Linq.Expressions.LabelTarget` that the `System.Linq.Expressions.GotoExpression` will jump to.</param>
  /// <param name="value">The value that will be passed to the associated label upon jumping.</param>
  /// <param name="type">An `System.Type` to set the `System.Linq.Expressions.Expression.Type` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.GotoExpression` with `System.Linq.Expressions.GotoExpression.Kind` equal to Break, the `System.Linq.Expressions.GotoExpression.Target` property set to `target`, the `System.Linq.Expressions.Expression.Type` property set to `type`, and `value` to be passed to the target label upon jumping.</returns>
  public static GotoExpression Break(LabelTarget target, Expression value, Type type);

  /// <summary>Creates a `System.Linq.Expressions.GotoExpression` representing a break statement with the specified type.</summary>
  /// <param name="target">The `System.Linq.Expressions.LabelTarget` that the `System.Linq.Expressions.GotoExpression` will jump to.</param>
  /// <param name="type">An `System.Type` to set the `System.Linq.Expressions.Expression.Type` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.GotoExpression` with `System.Linq.Expressions.GotoExpression.Kind` equal to Break, the `System.Linq.Expressions.GotoExpression.Target` property set to `target`, and the `System.Linq.Expressions.Expression.Type` property set to `type`.</returns>
  public static GotoExpression Break(LabelTarget target, Type type);

  /// <summary>Creates a `System.Linq.Expressions.MethodCallExpression` that represents a call to a method that takes no arguments.</summary>
  /// <param name="instance">An `System.Linq.Expressions.Expression` that specifies the instance for an instance method call (pass `null` for a `static` (`Shared` in Visual Basic) method).</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.MethodCallExpression.Method` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`method` is `null`. -or- `instance` is `null` and `method` represents an instance method.</exception>
  /// <exception cref="T:System.ArgumentException">`instance`.Type is not assignable to the declaring type of the method represented by `method`.</exception>
  /// <returns>A `System.Linq.Expressions.MethodCallExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Call` and the `System.Linq.Expressions.MethodCallExpression.Object` and `System.Linq.Expressions.MethodCallExpression.Method` properties set to the specified values.</returns>
  public static MethodCallExpression Call(Expression instance, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.MethodCallExpression` that represents a call to a method that takes arguments.</summary>
  /// <param name="instance">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.MethodCallExpression.Object` property equal to (pass `null` for a `static` (`Shared` in Visual Basic) method).</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.MethodCallExpression.Method` property equal to.</param>
  /// <param name="arguments">An `System.Collections.Generic.IEnumerable` that contains `System.Linq.Expressions.Expression` objects to use to populate the `System.Linq.Expressions.MethodCallExpression.Arguments` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`method` is `null`. -or- `instance` is `null` and `method` represents an instance method.</exception>
  /// <exception cref="T:System.ArgumentException">`instance`.Type is not assignable to the declaring type of the method represented by `method`. -or- The number of elements in `arguments` does not equal the number of parameters for the method represented by `method`. -or- One or more of the elements of `arguments` is not assignable to the corresponding parameter for the method represented by `method`.</exception>
  /// <returns>A `System.Linq.Expressions.MethodCallExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Call` and the `System.Linq.Expressions.MethodCallExpression.Object`, `System.Linq.Expressions.MethodCallExpression.Method`, and `System.Linq.Expressions.MethodCallExpression.Arguments` properties set to the specified values.</returns>
  public static MethodCallExpression Call(Expression instance, MethodInfo method, IEnumerable<Expression> arguments);

  /// <summary>Creates a `System.Linq.Expressions.MethodCallExpression` that represents a call to a method that takes two arguments.</summary>
  /// <param name="instance">An `System.Linq.Expressions.Expression` that specifies the instance for an instance call. (pass null for a static (Shared in Visual Basic) method).</param>
  /// <param name="method">The `System.Reflection.MethodInfo` that represents the target method.</param>
  /// <param name="arg0">The `System.Linq.Expressions.Expression` that represents the first argument.</param>
  /// <param name="arg1">The `System.Linq.Expressions.Expression` that represents the second argument.</param>
  /// <returns>A `System.Linq.Expressions.MethodCallExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Call` and the `System.Linq.Expressions.MethodCallExpression.Object` and `System.Linq.Expressions.MethodCallExpression.Method` properties set to the specified values.</returns>
  public static MethodCallExpression Call(Expression instance, MethodInfo method, Expression arg0, Expression arg1);

  /// <summary>Creates a `System.Linq.Expressions.MethodCallExpression` that represents a call to a method that takes three arguments.</summary>
  /// <param name="instance">An `System.Linq.Expressions.Expression` that specifies the instance for an instance call. (pass null for a static (Shared in Visual Basic) method).</param>
  /// <param name="method">The `System.Reflection.MethodInfo` that represents the target method.</param>
  /// <param name="arg0">The `System.Linq.Expressions.Expression` that represents the first argument.</param>
  /// <param name="arg1">The `System.Linq.Expressions.Expression` that represents the second argument.</param>
  /// <param name="arg2">The `System.Linq.Expressions.Expression` that represents the third argument.</param>
  /// <returns>A `System.Linq.Expressions.MethodCallExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Call` and the `System.Linq.Expressions.MethodCallExpression.Object` and `System.Linq.Expressions.MethodCallExpression.Method` properties set to the specified values.</returns>
  public static MethodCallExpression Call(Expression instance, MethodInfo method, Expression arg0, Expression arg1, Expression arg2);

  /// <summary>Creates a `System.Linq.Expressions.MethodCallExpression` that represents a call to a method that takes arguments.</summary>
  /// <param name="instance">An `System.Linq.Expressions.Expression` that specifies the instance for an instance method call (pass `null` for a `static` (`Shared` in Visual Basic) method).</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.MethodCallExpression.Method` property equal to.</param>
  /// <param name="arguments">An array of `System.Linq.Expressions.Expression` objects to use to populate the `System.Linq.Expressions.MethodCallExpression.Arguments` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`method` is `null`. -or- `instance` is `null` and `method` represents an instance method. -or- `arguments` is not `null` and one or more of its elements is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`instance`.Type is not assignable to the declaring type of the method represented by `method`. -or- The number of elements in `arguments` does not equal the number of parameters for the method represented by `method`. -or- One or more of the elements of `arguments` is not assignable to the corresponding parameter for the method represented by `method`.</exception>
  /// <returns>A `System.Linq.Expressions.MethodCallExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Call` and the `System.Linq.Expressions.MethodCallExpression.Object`, `System.Linq.Expressions.MethodCallExpression.Method`, and `System.Linq.Expressions.MethodCallExpression.Arguments` properties set to the specified values.</returns>
  public static MethodCallExpression Call(Expression instance, MethodInfo method, params Expression[] arguments);

  /// <summary>Creates a `System.Linq.Expressions.MethodCallExpression` that represents a call to a method by calling the appropriate factory method.</summary>
  /// <param name="instance">An `System.Linq.Expressions.Expression` whose `System.Linq.Expressions.Expression.Type` property value will be searched for a specific method.</param>
  /// <param name="methodName">The name of the method.</param>
  /// <param name="typeArguments">An array of `System.Type` objects that specify the type parameters of the generic method. This argument should be null when methodName specifies a non-generic method.</param>
  /// <param name="arguments">An array of `System.Linq.Expressions.Expression` objects that represents the arguments to the method.</param>
  /// <exception cref="T:System.ArgumentNullException">`instance` or `methodName` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">No method whose name is `methodName`, whose type parameters match `typeArguments`, and whose parameter types match `arguments` is found in `instance`.Type or its base types. -or- More than one method whose name is `methodName`, whose type parameters match `typeArguments`, and whose parameter types match `arguments` is found in `instance`.Type or its base types.</exception>
  /// <returns>A `System.Linq.Expressions.MethodCallExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Call`, the `System.Linq.Expressions.MethodCallExpression.Object` property equal to `instance`, `System.Linq.Expressions.MethodCallExpression.Method` set to the `System.Reflection.MethodInfo` that represents the specified instance method, and `System.Linq.Expressions.MethodCallExpression.Arguments` set to the specified arguments.</returns>
  public static MethodCallExpression Call(Expression instance, string methodName, Type[] typeArguments, params Expression[] arguments);

  /// <summary>Creates a `System.Linq.Expressions.MethodCallExpression` that represents a call to a static (Shared in Visual Basic) method.</summary>
  /// <param name="method">The `System.Reflection.MethodInfo` that represents the target method.</param>
  /// <param name="arguments">A collection of `System.Linq.Expressions.Expression` that represents the call arguments.</param>
  /// <returns>A `System.Linq.Expressions.MethodCallExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Call` and the `System.Linq.Expressions.MethodCallExpression.Object` and `System.Linq.Expressions.MethodCallExpression.Method` properties set to the specified values.</returns>
  public static MethodCallExpression Call(MethodInfo method, IEnumerable<Expression> arguments);

  /// <summary>Creates a `System.Linq.Expressions.MethodCallExpression` that represents a call to a `static` (`Shared` in Visual Basic) method that takes one argument.</summary>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.MethodCallExpression.Method` property equal to.</param>
  /// <param name="arg0">The `System.Linq.Expressions.Expression` that represents the first argument.</param>
  /// <exception cref="T:System.ArgumentNullException">`method` is null.</exception>
  /// <returns>A `System.Linq.Expressions.MethodCallExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Call` and the `System.Linq.Expressions.MethodCallExpression.Object` and `System.Linq.Expressions.MethodCallExpression.Method` properties set to the specified values.</returns>
  public static MethodCallExpression Call(MethodInfo method, Expression arg0);

  /// <summary>Creates a `System.Linq.Expressions.MethodCallExpression` that represents a call to a static method that takes two arguments.</summary>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.MethodCallExpression.Method` property equal to.</param>
  /// <param name="arg0">The `System.Linq.Expressions.Expression` that represents the first argument.</param>
  /// <param name="arg1">The `System.Linq.Expressions.Expression` that represents the second argument.</param>
  /// <exception cref="T:System.ArgumentNullException">`method` is null.</exception>
  /// <returns>A `System.Linq.Expressions.MethodCallExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Call` and the `System.Linq.Expressions.MethodCallExpression.Object` and `System.Linq.Expressions.MethodCallExpression.Method` properties set to the specified values.</returns>
  public static MethodCallExpression Call(MethodInfo method, Expression arg0, Expression arg1);

  /// <summary>Creates a `System.Linq.Expressions.MethodCallExpression` that represents a call to a static method that takes three arguments.</summary>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.MethodCallExpression.Method` property equal to.</param>
  /// <param name="arg0">The `System.Linq.Expressions.Expression` that represents the first argument.</param>
  /// <param name="arg1">The `System.Linq.Expressions.Expression` that represents the second argument.</param>
  /// <param name="arg2">The `System.Linq.Expressions.Expression` that represents the third argument.</param>
  /// <exception cref="T:System.ArgumentNullException">`method` is null.</exception>
  /// <returns>A `System.Linq.Expressions.MethodCallExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Call` and the `System.Linq.Expressions.MethodCallExpression.Object` and `System.Linq.Expressions.MethodCallExpression.Method` properties set to the specified values.</returns>
  public static MethodCallExpression Call(MethodInfo method, Expression arg0, Expression arg1, Expression arg2);

  /// <summary>Creates a `System.Linq.Expressions.MethodCallExpression` that represents a call to a static method that takes four arguments.</summary>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.MethodCallExpression.Method` property equal to.</param>
  /// <param name="arg0">The `System.Linq.Expressions.Expression` that represents the first argument.</param>
  /// <param name="arg1">The `System.Linq.Expressions.Expression` that represents the second argument.</param>
  /// <param name="arg2">The `System.Linq.Expressions.Expression` that represents the third argument.</param>
  /// <param name="arg3">The `System.Linq.Expressions.Expression` that represents the fourth argument.</param>
  /// <exception cref="T:System.ArgumentNullException">`method` is null.</exception>
  /// <returns>A `System.Linq.Expressions.MethodCallExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Call` and the `System.Linq.Expressions.MethodCallExpression.Object` and `System.Linq.Expressions.MethodCallExpression.Method` properties set to the specified values.</returns>
  public static MethodCallExpression Call(MethodInfo method, Expression arg0, Expression arg1, Expression arg2, Expression arg3);

  /// <summary>Creates a `System.Linq.Expressions.MethodCallExpression` that represents a call to a static method that takes five arguments.</summary>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.MethodCallExpression.Method` property equal to.</param>
  /// <param name="arg0">The `System.Linq.Expressions.Expression` that represents the first argument.</param>
  /// <param name="arg1">The `System.Linq.Expressions.Expression` that represents the second argument.</param>
  /// <param name="arg2">The `System.Linq.Expressions.Expression` that represents the third argument.</param>
  /// <param name="arg3">The `System.Linq.Expressions.Expression` that represents the fourth argument.</param>
  /// <param name="arg4">The `System.Linq.Expressions.Expression` that represents the fifth argument.</param>
  /// <exception cref="T:System.ArgumentNullException">`method` is null.</exception>
  /// <returns>A `System.Linq.Expressions.MethodCallExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Call` and the `System.Linq.Expressions.MethodCallExpression.Object` and `System.Linq.Expressions.MethodCallExpression.Method` properties set to the specified values.</returns>
  public static MethodCallExpression Call(MethodInfo method, Expression arg0, Expression arg1, Expression arg2, Expression arg3, Expression arg4);

  /// <summary>Creates a `System.Linq.Expressions.MethodCallExpression` that represents a call to a `static` (`Shared` in Visual Basic) method that has arguments.</summary>
  /// <param name="method">A `System.Reflection.MethodInfo` that represents a `static` (`Shared` in Visual Basic) method to set the `System.Linq.Expressions.MethodCallExpression.Method` property equal to.</param>
  /// <param name="arguments">An array of `System.Linq.Expressions.Expression` objects to use to populate the `System.Linq.Expressions.MethodCallExpression.Arguments` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`method` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The number of elements in `arguments` does not equal the number of parameters for the method represented by `method`. -or- One or more of the elements of `arguments` is not assignable to the corresponding parameter for the method represented by `method`.</exception>
  /// <returns>A `System.Linq.Expressions.MethodCallExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Call` and the `System.Linq.Expressions.MethodCallExpression.Method` and `System.Linq.Expressions.MethodCallExpression.Arguments` properties set to the specified values.</returns>
  public static MethodCallExpression Call(MethodInfo method, params Expression[] arguments);

  /// <summary>Creates a `System.Linq.Expressions.MethodCallExpression` that represents a call to a `static` (`Shared` in Visual Basic) method by calling the appropriate factory method.</summary>
  /// <param name="type">The type that contains the specified `static` (`Shared` in Visual Basic) method.</param>
  /// <param name="methodName">The name of the method.</param>
  /// <param name="typeArguments">An array of `System.Type` objects that specify the type parameters of the generic method. This argument should be null when methodName specifies a non-generic method.</param>
  /// <param name="arguments">An array of `System.Linq.Expressions.Expression` objects that represent the arguments to the method.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` or `methodName` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">No method whose name is `methodName`, whose type parameters match `typeArguments`, and whose parameter types match `arguments` is found in `type` or its base types. -or- More than one method whose name is `methodName`, whose type parameters match `typeArguments`, and whose parameter types match `arguments` is found in `type` or its base types.</exception>
  /// <returns>A `System.Linq.Expressions.MethodCallExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Call`, the `System.Linq.Expressions.MethodCallExpression.Method` property set to the `System.Reflection.MethodInfo` that represents the specified `static` (`Shared` in Visual Basic) method, and the `System.Linq.Expressions.MethodCallExpression.Arguments` property set to the specified arguments.</returns>
  public static MethodCallExpression Call(Type type, string methodName, Type[] typeArguments, params Expression[] arguments);

  /// <summary>Creates a `System.Linq.Expressions.CatchBlock` representing a catch statement with a reference to the caught `System.Exception` object for use in the handler body.</summary>
  /// <param name="variable">A `System.Linq.Expressions.ParameterExpression` representing a reference to the `System.Exception` object caught by this handler.</param>
  /// <param name="body">The body of the catch statement.</param>
  /// <returns>The created `System.Linq.Expressions.CatchBlock`.</returns>
  public static CatchBlock Catch(ParameterExpression variable, Expression body);

  /// <summary>Creates a `System.Linq.Expressions.CatchBlock` representing a catch statement with an `System.Exception` filter and a reference to the caught `System.Exception` object.</summary>
  /// <param name="variable">A `System.Linq.Expressions.ParameterExpression` representing a reference to the `System.Exception` object caught by this handler.</param>
  /// <param name="body">The body of the catch statement.</param>
  /// <param name="filter">The body of the `System.Exception` filter.</param>
  /// <returns>The created `System.Linq.Expressions.CatchBlock`.</returns>
  public static CatchBlock Catch(ParameterExpression variable, Expression body, Expression filter);

  /// <summary>Creates a `System.Linq.Expressions.CatchBlock` representing a catch statement.</summary>
  /// <param name="type">The `System.Linq.Expressions.Expression.Type` of `System.Exception` this `System.Linq.Expressions.CatchBlock` will handle.</param>
  /// <param name="body">The body of the catch statement.</param>
  /// <returns>The created `System.Linq.Expressions.CatchBlock`.</returns>
  public static CatchBlock Catch(Type type, Expression body);

  /// <summary>Creates a `System.Linq.Expressions.CatchBlock` representing a catch statement with an `System.Exception` filter but no reference to the caught `System.Exception` object.</summary>
  /// <param name="type">The `System.Linq.Expressions.Expression.Type` of `System.Exception` this `System.Linq.Expressions.CatchBlock` will handle.</param>
  /// <param name="body">The body of the catch statement.</param>
  /// <param name="filter">The body of the `System.Exception` filter.</param>
  /// <returns>The created `System.Linq.Expressions.CatchBlock`.</returns>
  public static CatchBlock Catch(Type type, Expression body, Expression filter);

  /// <summary>Creates a `System.Linq.Expressions.DebugInfoExpression` for clearing a sequence point.</summary>
  /// <param name="document">The `System.Linq.Expressions.SymbolDocumentInfo` that represents the source file.</param>
  /// <returns>An instance of `System.Linq.Expressions.DebugInfoExpression` for clearing a sequence point.</returns>
  public static DebugInfoExpression ClearDebugInfo(SymbolDocumentInfo document);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a coalescing operation.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Linq.Expressions.Expression.Type` property of `left` does not represent a reference type or a nullable value type.</exception>
  /// <exception cref="T:System.ArgumentException">`left`.Type and `right`.Type are not convertible to each other.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Coalesce` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression Coalesce(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a coalescing operation, given a conversion function.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="conversion">A `System.Linq.Expressions.LambdaExpression` to set the `System.Linq.Expressions.BinaryExpression.Conversion` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`left`.Type and `right`.Type are not convertible to each other. -or- `conversion` is not `null` and `conversion`.Type is a delegate type that does not take exactly one argument.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Linq.Expressions.Expression.Type` property of `left` does not represent a reference type or a nullable value type. -or- The `System.Linq.Expressions.Expression.Type` property of `left` represents a type that is not assignable to the parameter type of the delegate type `conversion`.Type. -or- The `System.Linq.Expressions.Expression.Type` property of `right` is not equal to the return type of the delegate type `conversion`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Coalesce` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right` and `System.Linq.Expressions.BinaryExpression.Conversion` properties set to the specified values.</returns>
  public static BinaryExpression Coalesce(Expression left, Expression right, LambdaExpression conversion);

  /// <summary>Creates a `System.Linq.Expressions.ConditionalExpression` that represents a conditional statement.</summary>
  /// <param name="test">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.ConditionalExpression.Test` property equal to.</param>
  /// <param name="ifTrue">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.ConditionalExpression.IfTrue` property equal to.</param>
  /// <param name="ifFalse">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.ConditionalExpression.IfFalse` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`test` or `ifTrue` or `ifFalse` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`test`.Type is not `System.Boolean`. -or- `ifTrue`.Type is not equal to `ifFalse`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.ConditionalExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Conditional` and the `System.Linq.Expressions.ConditionalExpression.Test`, `System.Linq.Expressions.ConditionalExpression.IfTrue`, and `System.Linq.Expressions.ConditionalExpression.IfFalse` properties set to the specified values.</returns>
  public static ConditionalExpression Condition(Expression test, Expression ifTrue, Expression ifFalse);

  /// <summary>Creates a `System.Linq.Expressions.ConditionalExpression` that represents a conditional statement.</summary>
  /// <param name="test">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.ConditionalExpression.Test` property equal to.</param>
  /// <param name="ifTrue">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.ConditionalExpression.IfTrue` property equal to.</param>
  /// <param name="ifFalse">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.ConditionalExpression.IfFalse` property equal to.</param>
  /// <param name="type">A `System.Linq.Expressions.Expression.Type` to set the `System.Linq.Expressions.Expression.Type` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.ConditionalExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Conditional` and the `System.Linq.Expressions.ConditionalExpression.Test`, `System.Linq.Expressions.ConditionalExpression.IfTrue`, and `System.Linq.Expressions.ConditionalExpression.IfFalse` properties set to the specified values.</returns>
  public static ConditionalExpression Condition(Expression test, Expression ifTrue, Expression ifFalse, Type type);

  /// <summary>Creates a `System.Linq.Expressions.ConstantExpression` that has the `System.Linq.Expressions.ConstantExpression.Value` property set to the specified value.</summary>
  /// <param name="value">An `System.Object` to set the `System.Linq.Expressions.ConstantExpression.Value` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.ConstantExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Constant` and the `System.Linq.Expressions.ConstantExpression.Value` property set to the specified value.</returns>
  public static ConstantExpression Constant(object value);

  /// <summary>Creates a `System.Linq.Expressions.ConstantExpression` that has the `System.Linq.Expressions.ConstantExpression.Value` and `System.Linq.Expressions.Expression.Type` properties set to the specified values.</summary>
  /// <param name="value">An `System.Object` to set the `System.Linq.Expressions.ConstantExpression.Value` property equal to.</param>
  /// <param name="type">A `System.Type` to set the `System.Linq.Expressions.Expression.Type` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`value` is not `null` and `type` is not assignable from the dynamic type of `value`.</exception>
  /// <returns>A `System.Linq.Expressions.ConstantExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Constant` and the `System.Linq.Expressions.ConstantExpression.Value` and `System.Linq.Expressions.Expression.Type` properties set to the specified values.</returns>
  public static ConstantExpression Constant(object value, Type type);

  /// <summary>Creates a `System.Linq.Expressions.GotoExpression` representing a continue statement.</summary>
  /// <param name="target">The `System.Linq.Expressions.LabelTarget` that the `System.Linq.Expressions.GotoExpression` will jump to.</param>
  /// <returns>A `System.Linq.Expressions.GotoExpression` with `System.Linq.Expressions.GotoExpression.Kind` equal to Continue, the `System.Linq.Expressions.GotoExpression.Target` property set to `target`, and a null value to be passed to the target label upon jumping.</returns>
  public static GotoExpression Continue(LabelTarget target);

  /// <summary>Creates a `System.Linq.Expressions.GotoExpression` representing a continue statement with the specified type.</summary>
  /// <param name="target">The `System.Linq.Expressions.LabelTarget` that the `System.Linq.Expressions.GotoExpression` will jump to.</param>
  /// <param name="type">An `System.Type` to set the `System.Linq.Expressions.Expression.Type` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.GotoExpression` with `System.Linq.Expressions.GotoExpression.Kind` equal to Continue, the `System.Linq.Expressions.GotoExpression.Target` property set to `target`, the `System.Linq.Expressions.Expression.Type` property set to `type`, and a null value to be passed to the target label upon jumping.</returns>
  public static GotoExpression Continue(LabelTarget target, Type type);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that represents a type conversion operation.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.UnaryExpression.Operand` property equal to.</param>
  /// <param name="type">A `System.Type` to set the `System.Linq.Expressions.Expression.Type` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`expression` or `type` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">No conversion operator is defined between `expression`.Type and `type`.</exception>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Convert` and the `System.Linq.Expressions.UnaryExpression.Operand` and `System.Linq.Expressions.Expression.Type` properties set to the specified values.</returns>
  public static UnaryExpression Convert(Expression expression, Type type);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that represents a conversion operation for which the implementing method is specified.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.UnaryExpression.Operand` property equal to.</param>
  /// <param name="type">A `System.Type` to set the `System.Linq.Expressions.Expression.Type` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.UnaryExpression.Method` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`expression` or `type` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`method` is not `null` and the method it represents returns `void`, is not `static` (`Shared` in Visual Basic), or does not take exactly one argument.</exception>
  /// <exception cref="T:System.InvalidOperationException">No conversion operator is defined between `expression`.Type and `type`. -or- `expression`.Type is not assignable to the argument type of the method represented by `method`. -or- The return type of the method represented by `method` is not assignable to `type`. -or- `expression`.Type or `type` is a nullable value type and the corresponding non-nullable value type does not equal the argument type or the return type, respectively, of the method represented by `method`.</exception>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one method that matches the `method` description was found.</exception>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Convert` and the `System.Linq.Expressions.UnaryExpression.Operand`, `System.Linq.Expressions.Expression.Type`, and `System.Linq.Expressions.UnaryExpression.Method` properties set to the specified values.</returns>
  public static UnaryExpression Convert(Expression expression, Type type, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that represents a conversion operation that throws an exception if the target type is overflowed.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.UnaryExpression.Operand` property equal to.</param>
  /// <param name="type">A `System.Type` to set the `System.Linq.Expressions.Expression.Type` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`expression` or `type` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">No conversion operator is defined between `expression`.Type and `type`.</exception>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.ConvertChecked` and the `System.Linq.Expressions.UnaryExpression.Operand` and `System.Linq.Expressions.Expression.Type` properties set to the specified values.</returns>
  public static UnaryExpression ConvertChecked(Expression expression, Type type);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that represents a conversion operation that throws an exception if the target type is overflowed and for which the implementing method is specified.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.UnaryExpression.Operand` property equal to.</param>
  /// <param name="type">A `System.Type` to set the `System.Linq.Expressions.Expression.Type` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.UnaryExpression.Method` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`expression` or `type` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`method` is not `null` and the method it represents returns `void`, is not `static` (`Shared` in Visual Basic), or does not take exactly one argument.</exception>
  /// <exception cref="T:System.InvalidOperationException">No conversion operator is defined between `expression`.Type and `type`. -or- `expression`.Type is not assignable to the argument type of the method represented by `method`. -or- The return type of the method represented by `method` is not assignable to `type`. -or- `expression`.Type or `type` is a nullable value type and the corresponding non-nullable value type does not equal the argument type or the return type, respectively, of the method represented by `method`.</exception>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one method that matches the `method` description was found.</exception>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.ConvertChecked` and the `System.Linq.Expressions.UnaryExpression.Operand`, `System.Linq.Expressions.Expression.Type`, and `System.Linq.Expressions.UnaryExpression.Method` properties set to the specified values.</returns>
  public static UnaryExpression ConvertChecked(Expression expression, Type type, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.DebugInfoExpression` with the specified span.</summary>
  /// <param name="document">The `System.Linq.Expressions.SymbolDocumentInfo` that represents the source file.</param>
  /// <param name="startLine">The start line of this `System.Linq.Expressions.DebugInfoExpression`. Must be greater than 0.</param>
  /// <param name="startColumn">The start column of this `System.Linq.Expressions.DebugInfoExpression`. Must be greater than 0.</param>
  /// <param name="endLine">The end line of this `System.Linq.Expressions.DebugInfoExpression`. Must be greater or equal than the start line.</param>
  /// <param name="endColumn">The end column of this `System.Linq.Expressions.DebugInfoExpression`. If the end line is the same as the start line, it must be greater or equal than the start column. In any case, must be greater than 0.</param>
  /// <returns>An instance of `System.Linq.Expressions.DebugInfoExpression`.</returns>
  public static DebugInfoExpression DebugInfo(SymbolDocumentInfo document, int startLine, int startColumn, int endLine, int endColumn);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that represents the decrementing of the expression by 1.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to decrement.</param>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that represents the decremented expression.</returns>
  public static UnaryExpression Decrement(Expression expression);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that represents the decrementing of the expression by 1.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to decrement.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` that represents the implementing method.</param>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that represents the decremented expression.</returns>
  public static UnaryExpression Decrement(Expression expression, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.DefaultExpression` that has the `System.Linq.Expressions.Expression.Type` property set to the specified type.</summary>
  /// <param name="type">A `System.Type` to set the `System.Linq.Expressions.Expression.Type` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.DefaultExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Default` and the `System.Linq.Expressions.Expression.Type` property set to the specified type.</returns>
  public static DefaultExpression Default(Type type);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents an arithmetic division operation.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The division operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Divide` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression Divide(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents an arithmetic division operation. The implementing method can be specified.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`method` is not `null` and the method it represents returns `void`, is not `static` (`Shared` in Visual Basic), or does not take exactly two arguments.</exception>
  /// <exception cref="T:System.InvalidOperationException">`method` is `null` and the division operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Divide` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression Divide(Expression left, Expression right, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a division assignment operation that does not have overflow checking.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.DivideAssign` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression DivideAssign(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a division assignment operation that does not have overflow checking.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.DivideAssign` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression DivideAssign(Expression left, Expression right, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a division assignment operation that does not have overflow checking.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <param name="conversion">A `System.Linq.Expressions.LambdaExpression` to set the `System.Linq.Expressions.BinaryExpression.Conversion` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.DivideAssign` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, `System.Linq.Expressions.BinaryExpression.Method`, and `System.Linq.Expressions.BinaryExpression.Conversion` properties set to the specified values.</returns>
  public static BinaryExpression DivideAssign(Expression left, Expression right, MethodInfo method, LambdaExpression conversion);

  /// <summary>Creates a `System.Linq.Expressions.DynamicExpression` that represents a dynamic operation bound by the provided `System.Runtime.CompilerServices.CallSiteBinder`.</summary>
  /// <param name="binder">The runtime binder for the dynamic operation.</param>
  /// <param name="returnType">The result type of the dynamic expression.</param>
  /// <param name="arguments">The arguments to the dynamic operation.</param>
  /// <returns>A `System.Linq.Expressions.DynamicExpression` that has `System.Linq.Expressions.Expression.NodeType` equal to `System.Linq.Expressions.ExpressionType.Dynamic` and has the `System.Linq.Expressions.DynamicExpression.Binder` and `System.Linq.Expressions.DynamicExpression.Arguments` set to the specified values.</returns>
  public static DynamicExpression Dynamic(CallSiteBinder binder, Type returnType, IEnumerable<Expression> arguments);

  /// <summary>Creates a `System.Linq.Expressions.DynamicExpression` that represents a dynamic operation bound by the provided `System.Runtime.CompilerServices.CallSiteBinder`.</summary>
  /// <param name="binder">The runtime binder for the dynamic operation.</param>
  /// <param name="returnType">The result type of the dynamic expression.</param>
  /// <param name="arg0">The first argument to the dynamic operation.</param>
  /// <returns>A `System.Linq.Expressions.DynamicExpression` that has `System.Linq.Expressions.Expression.NodeType` equal to `System.Linq.Expressions.ExpressionType.Dynamic` and has the `System.Linq.Expressions.DynamicExpression.Binder` and `System.Linq.Expressions.DynamicExpression.Arguments` set to the specified values.</returns>
  public static DynamicExpression Dynamic(CallSiteBinder binder, Type returnType, Expression arg0);

  /// <summary>Creates a `System.Linq.Expressions.DynamicExpression` that represents a dynamic operation bound by the provided `System.Runtime.CompilerServices.CallSiteBinder`.</summary>
  /// <param name="binder">The runtime binder for the dynamic operation.</param>
  /// <param name="returnType">The result type of the dynamic expression.</param>
  /// <param name="arg0">The first argument to the dynamic operation.</param>
  /// <param name="arg1">The second argument to the dynamic operation.</param>
  /// <returns>A `System.Linq.Expressions.DynamicExpression` that has `System.Linq.Expressions.Expression.NodeType` equal to `System.Linq.Expressions.ExpressionType.Dynamic` and has the `System.Linq.Expressions.DynamicExpression.Binder` and `System.Linq.Expressions.DynamicExpression.Arguments` set to the specified values.</returns>
  public static DynamicExpression Dynamic(CallSiteBinder binder, Type returnType, Expression arg0, Expression arg1);

  /// <summary>Creates a `System.Linq.Expressions.DynamicExpression` that represents a dynamic operation bound by the provided `System.Runtime.CompilerServices.CallSiteBinder`.</summary>
  /// <param name="binder">The runtime binder for the dynamic operation.</param>
  /// <param name="returnType">The result type of the dynamic expression.</param>
  /// <param name="arg0">The first argument to the dynamic operation.</param>
  /// <param name="arg1">The second argument to the dynamic operation.</param>
  /// <param name="arg2">The third argument to the dynamic operation.</param>
  /// <returns>A `System.Linq.Expressions.DynamicExpression` that has `System.Linq.Expressions.Expression.NodeType` equal to `System.Linq.Expressions.ExpressionType.Dynamic` and has the `System.Linq.Expressions.DynamicExpression.Binder` and `System.Linq.Expressions.DynamicExpression.Arguments` set to the specified values.</returns>
  public static DynamicExpression Dynamic(CallSiteBinder binder, Type returnType, Expression arg0, Expression arg1, Expression arg2);

  /// <summary>Creates a `System.Linq.Expressions.DynamicExpression` that represents a dynamic operation bound by the provided `System.Runtime.CompilerServices.CallSiteBinder`.</summary>
  /// <param name="binder">The runtime binder for the dynamic operation.</param>
  /// <param name="returnType">The result type of the dynamic expression.</param>
  /// <param name="arg0">The first argument to the dynamic operation.</param>
  /// <param name="arg1">The second argument to the dynamic operation.</param>
  /// <param name="arg2">The third argument to the dynamic operation.</param>
  /// <param name="arg3">The fourth argument to the dynamic operation.</param>
  /// <returns>A `System.Linq.Expressions.DynamicExpression` that has `System.Linq.Expressions.Expression.NodeType` equal to `System.Linq.Expressions.ExpressionType.Dynamic` and has the `System.Linq.Expressions.DynamicExpression.Binder` and `System.Linq.Expressions.DynamicExpression.Arguments` set to the specified values.</returns>
  public static DynamicExpression Dynamic(CallSiteBinder binder, Type returnType, Expression arg0, Expression arg1, Expression arg2, Expression arg3);

  /// <summary>Creates a `System.Linq.Expressions.DynamicExpression` that represents a dynamic operation bound by the provided `System.Runtime.CompilerServices.CallSiteBinder`.</summary>
  /// <param name="binder">The runtime binder for the dynamic operation.</param>
  /// <param name="returnType">The result type of the dynamic expression.</param>
  /// <param name="arguments">The arguments to the dynamic operation.</param>
  /// <returns>A `System.Linq.Expressions.DynamicExpression` that has `System.Linq.Expressions.Expression.NodeType` equal to `System.Linq.Expressions.ExpressionType.Dynamic` and has the `System.Linq.Expressions.DynamicExpression.Binder` and `System.Linq.Expressions.DynamicExpression.Arguments` set to the specified values.</returns>
  public static DynamicExpression Dynamic(CallSiteBinder binder, Type returnType, params Expression[] arguments);

  /// <summary>Creates an `System.Linq.Expressions.ElementInit`, given an `System.Collections.Generic.IEnumerable` as the second argument.</summary>
  /// <param name="addMethod">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.ElementInit.AddMethod` property equal to.</param>
  /// <param name="arguments">An `System.Collections.Generic.IEnumerable` that contains `System.Linq.Expressions.Expression` objects to set the `System.Linq.Expressions.ElementInit.Arguments` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`addMethod` or `arguments` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The method that `addMethod` represents is not named "Add" (case insensitive). -or- The method that `addMethod` represents is not an instance method. -or- `arguments` does not contain the same number of elements as the number of parameters for the method that `addMethod` represents. -or- The `System.Linq.Expressions.Expression.Type` property of one or more elements of `arguments` is not assignable to the type of the corresponding parameter of the method that `addMethod` represents.</exception>
  /// <returns>An `System.Linq.Expressions.ElementInit` that has the `System.Linq.Expressions.ElementInit.AddMethod` and `System.Linq.Expressions.ElementInit.Arguments` properties set to the specified values.</returns>
  public static ElementInit ElementInit(MethodInfo addMethod, IEnumerable<Expression> arguments);

  /// <summary>Creates an `System.Linq.Expressions.ElementInit`, given an array of values as the second argument.</summary>
  /// <param name="addMethod">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.ElementInit.AddMethod` property equal to.</param>
  /// <param name="arguments">An array of `System.Linq.Expressions.Expression` objects to set the `System.Linq.Expressions.ElementInit.Arguments` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`addMethod` or `arguments` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The method that addMethod represents is not named "Add" (case insensitive). -or- The method that addMethod represents is not an instance method. -or- arguments does not contain the same number of elements as the number of parameters for the method that addMethod represents. -or- The `System.Linq.Expressions.Expression.Type` property of one or more elements of `arguments` is not assignable to the type of the corresponding parameter of the method that `addMethod` represents.</exception>
  /// <returns>An `System.Linq.Expressions.ElementInit` that has the `System.Linq.Expressions.ElementInit.AddMethod` and `System.Linq.Expressions.ElementInit.Arguments` properties set to the specified values.</returns>
  public static ElementInit ElementInit(MethodInfo addMethod, params Expression[] arguments);

  /// <summary>Creates an empty expression that has `System.Void` type.</summary>
  /// <returns>A `System.Linq.Expressions.DefaultExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Default` and the `System.Linq.Expressions.Expression.Type` property set to `System.Void`.</returns>
  public static DefaultExpression Empty();

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents an equality comparison.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The equality operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Equal` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression Equal(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents an equality comparison. The implementing method can be specified.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="liftToNull">`true` to set `System.Linq.Expressions.BinaryExpression.IsLiftedToNull` to `true`; `false` to set `System.Linq.Expressions.BinaryExpression.IsLiftedToNull` to `false`.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`method` is not `null` and the method it represents returns `void`, is not `static` (`Shared` in Visual Basic), or does not take exactly two arguments.</exception>
  /// <exception cref="T:System.InvalidOperationException">`method` is `null` and the equality operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Equal` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, `System.Linq.Expressions.BinaryExpression.IsLiftedToNull`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression Equal(Expression left, Expression right, bool liftToNull, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a bitwise `XOR` operation, using `op_ExclusiveOr` for user-defined types.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `XOR` operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.ExclusiveOr` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression ExclusiveOr(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a bitwise `XOR` operation, using `op_ExclusiveOr` for user-defined types. The implementing method can be specified.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`method` is not `null` and the method it represents returns `void`, is not `static` (`Shared` in Visual Basic), or does not take exactly two arguments.</exception>
  /// <exception cref="T:System.InvalidOperationException">`method` is `null` and the `XOR` operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.ExclusiveOr` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression ExclusiveOr(Expression left, Expression right, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a bitwise XOR assignment operation, using `op_ExclusiveOr` for user-defined types.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.ExclusiveOrAssign` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression ExclusiveOrAssign(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a bitwise XOR assignment operation, using `op_ExclusiveOr` for user-defined types.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.ExclusiveOrAssign` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression ExclusiveOrAssign(Expression left, Expression right, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a bitwise XOR assignment operation, using `op_ExclusiveOr` for user-defined types.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <param name="conversion">A `System.Linq.Expressions.LambdaExpression` to set the `System.Linq.Expressions.BinaryExpression.Conversion` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.ExclusiveOrAssign` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, `System.Linq.Expressions.BinaryExpression.Method`, and `System.Linq.Expressions.BinaryExpression.Conversion` properties set to the specified values.</returns>
  public static BinaryExpression ExclusiveOrAssign(Expression left, Expression right, MethodInfo method, LambdaExpression conversion);

  /// <summary>Creates a `System.Linq.Expressions.MemberExpression` that represents accessing a field.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.MemberExpression.Expression` property equal to. For `static` (`Shared` in Visual Basic), `expression` must be `null`.</param>
  /// <param name="field">The `System.Reflection.FieldInfo` to set the `System.Linq.Expressions.MemberExpression.Member` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`field` is `null`. -or- The field represented by `field` is not `static` (`Shared` in Visual Basic) and `expression` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`expression`.Type is not assignable to the declaring type of the field represented by `field`.</exception>
  /// <returns>A `System.Linq.Expressions.MemberExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.MemberAccess` and the `System.Linq.Expressions.MemberExpression.Expression` and `System.Linq.Expressions.MemberExpression.Member` properties set to the specified values.</returns>
  public static MemberExpression Field(Expression expression, FieldInfo field);

  /// <summary>Creates a `System.Linq.Expressions.MemberExpression` that represents accessing a field given the name of the field.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` whose `System.Linq.Expressions.Expression.Type` contains a field named `fieldName`. This can be null for static fields.</param>
  /// <param name="fieldName">The name of a field to be accessed.</param>
  /// <exception cref="T:System.ArgumentNullException">`expression` or `fieldName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">No field named `fieldName` is defined in `expression`.Type or its base types.</exception>
  /// <returns>A `System.Linq.Expressions.MemberExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.MemberAccess`, the `System.Linq.Expressions.MemberExpression.Expression` property set to `expression`, and the `System.Linq.Expressions.MemberExpression.Member` property set to the `System.Reflection.FieldInfo` that represents the field denoted by `fieldName`.</returns>
  public static MemberExpression Field(Expression expression, string fieldName);

  /// <summary>Creates a `System.Linq.Expressions.MemberExpression` that represents accessing a field.</summary>
  /// <param name="expression">The containing object of the field. This can be null for static fields.</param>
  /// <param name="type">The `System.Linq.Expressions.Expression.Type` that contains the field.</param>
  /// <param name="fieldName">The field to be accessed.</param>
  /// <returns>The created `System.Linq.Expressions.MemberExpression`.</returns>
  public static MemberExpression Field(Expression expression, Type type, string fieldName);

  /// <summary>Creates a `System.Type` object that represents a generic `System.Action` delegate type that has specific type arguments.</summary>
  /// <param name="typeArgs">An array of up to sixteen `System.Type` objects that specify the type arguments for the `System.Action` delegate type.</param>
  /// <exception cref="T:System.ArgumentException">`typeArgs` contains more than sixteen elements.</exception>
  /// <exception cref="T:System.ArgumentNullException">`typeArgs` is `null`.</exception>
  /// <returns>The type of a `System.Action` delegate that has the specified type arguments.</returns>
  public static Type GetActionType(params Type[] typeArgs);

  /// <summary>Gets a `System.Linq.Expressions.Expression.Type` object that represents a generic `System.Func` or `System.Action` delegate type that has specific type arguments.</summary>
  /// <param name="typeArgs">The type arguments of the delegate.</param>
  /// <returns>The delegate type.</returns>
  public static Type GetDelegateType(params Type[] typeArgs);

  /// <summary>Creates a `System.Linq.Expressions.Expression.Type` object that represents a generic `System.Func` delegate type that has specific type arguments. The last type argument specifies the return type of the created delegate.</summary>
  /// <param name="typeArgs">An array of one to seventeen `System.Type` objects that specify the type arguments for the `System.Func` delegate type.</param>
  /// <exception cref="T:System.ArgumentException">`typeArgs` contains fewer than one or more than seventeen elements.</exception>
  /// <exception cref="T:System.ArgumentNullException">`typeArgs` is `null`.</exception>
  /// <returns>The type of a `System.Func` delegate that has the specified type arguments.</returns>
  public static Type GetFuncType(params Type[] typeArgs);

  /// <summary>Creates a `System.Linq.Expressions.GotoExpression` representing a "go to" statement.</summary>
  /// <param name="target">The `System.Linq.Expressions.LabelTarget` that the `System.Linq.Expressions.GotoExpression` will jump to.</param>
  /// <returns>A `System.Linq.Expressions.GotoExpression` with `System.Linq.Expressions.GotoExpression.Kind` equal to Goto, the `System.Linq.Expressions.GotoExpression.Target` property set to the specified value, and a null value to be passed to the target label upon jumping.</returns>
  public static GotoExpression Goto(LabelTarget target);

  /// <summary>Creates a `System.Linq.Expressions.GotoExpression` representing a "go to" statement. The value passed to the label upon jumping can be specified.</summary>
  /// <param name="target">The `System.Linq.Expressions.LabelTarget` that the `System.Linq.Expressions.GotoExpression` will jump to.</param>
  /// <param name="value">The value that will be passed to the associated label upon jumping.</param>
  /// <returns>A `System.Linq.Expressions.GotoExpression` with `System.Linq.Expressions.GotoExpression.Kind` equal to Goto, the `System.Linq.Expressions.GotoExpression.Target` property set to `target`, and `value` to be passed to the target label upon jumping.</returns>
  public static GotoExpression Goto(LabelTarget target, Expression value);

  /// <summary>Creates a `System.Linq.Expressions.GotoExpression` representing a "go to" statement with the specified type. The value passed to the label upon jumping can be specified.</summary>
  /// <param name="target">The `System.Linq.Expressions.LabelTarget` that the `System.Linq.Expressions.GotoExpression` will jump to.</param>
  /// <param name="value">The value that will be passed to the associated label upon jumping.</param>
  /// <param name="type">An `System.Type` to set the `System.Linq.Expressions.Expression.Type` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.GotoExpression` with `System.Linq.Expressions.GotoExpression.Kind` equal to Goto, the `System.Linq.Expressions.GotoExpression.Target` property set to `target`, the `System.Linq.Expressions.Expression.Type` property set to `type`, and `value` to be passed to the target label upon jumping.</returns>
  public static GotoExpression Goto(LabelTarget target, Expression value, Type type);

  /// <summary>Creates a `System.Linq.Expressions.GotoExpression` representing a "go to" statement with the specified type.</summary>
  /// <param name="target">The `System.Linq.Expressions.LabelTarget` that the `System.Linq.Expressions.GotoExpression` will jump to.</param>
  /// <param name="type">An `System.Type` to set the `System.Linq.Expressions.Expression.Type` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.GotoExpression` with `System.Linq.Expressions.GotoExpression.Kind` equal to Goto, the `System.Linq.Expressions.GotoExpression.Target` property set to the specified value, the `System.Linq.Expressions.Expression.Type` property set to `type`, and a null value to be passed to the target label upon jumping.</returns>
  public static GotoExpression Goto(LabelTarget target, Type type);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a "greater than" numeric comparison.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The "greater than" operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.GreaterThan` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression GreaterThan(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a "greater than" numeric comparison. The implementing method can be specified.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="liftToNull">`true` to set `System.Linq.Expressions.BinaryExpression.IsLiftedToNull` to `true`; `false` to set `System.Linq.Expressions.BinaryExpression.IsLiftedToNull` to `false`.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`method` is not `null` and the method it represents returns `void`, is not `static` (`Shared` in Visual Basic), or does not take exactly two arguments.</exception>
  /// <exception cref="T:System.InvalidOperationException">`method` is `null` and the "greater than" operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.GreaterThan` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, `System.Linq.Expressions.BinaryExpression.IsLiftedToNull`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression GreaterThan(Expression left, Expression right, bool liftToNull, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a "greater than or equal" numeric comparison.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The "greater than or equal" operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.GreaterThanOrEqual` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression GreaterThanOrEqual(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a "greater than or equal" numeric comparison.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="liftToNull">`true` to set `System.Linq.Expressions.BinaryExpression.IsLiftedToNull` to `true`; `false` to set `System.Linq.Expressions.BinaryExpression.IsLiftedToNull` to `false`.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`method` is not `null` and the method it represents returns `void`, is not `static` (`Shared` in Visual Basic), or does not take exactly two arguments.</exception>
  /// <exception cref="T:System.InvalidOperationException">`method` is `null` and the "greater than or equal" operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.GreaterThanOrEqual` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, `System.Linq.Expressions.BinaryExpression.IsLiftedToNull`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression GreaterThanOrEqual(Expression left, Expression right, bool liftToNull, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.ConditionalExpression` that represents a conditional block with an `if` statement.</summary>
  /// <param name="test">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.ConditionalExpression.Test` property equal to.</param>
  /// <param name="ifTrue">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.ConditionalExpression.IfTrue` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.ConditionalExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Conditional` and the `System.Linq.Expressions.ConditionalExpression.Test`, `System.Linq.Expressions.ConditionalExpression.IfTrue`, properties set to the specified values. The `System.Linq.Expressions.ConditionalExpression.IfFalse` property is set to default expression and the type of the resulting `System.Linq.Expressions.ConditionalExpression` returned by this method is `System.Void`.</returns>
  public static ConditionalExpression IfThen(Expression test, Expression ifTrue);

  /// <summary>Creates a `System.Linq.Expressions.ConditionalExpression` that represents a conditional block with `if` and `else` statements.</summary>
  /// <param name="test">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.ConditionalExpression.Test` property equal to.</param>
  /// <param name="ifTrue">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.ConditionalExpression.IfTrue` property equal to.</param>
  /// <param name="ifFalse">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.ConditionalExpression.IfFalse` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.ConditionalExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Conditional` and the `System.Linq.Expressions.ConditionalExpression.Test`, `System.Linq.Expressions.ConditionalExpression.IfTrue`, and `System.Linq.Expressions.ConditionalExpression.IfFalse` properties set to the specified values. The type of the resulting `System.Linq.Expressions.ConditionalExpression` returned by this method is `System.Void`.</returns>
  public static ConditionalExpression IfThenElse(Expression test, Expression ifTrue, Expression ifFalse);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that represents the incrementing of the expression value by 1.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to increment.</param>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that represents the incremented expression.</returns>
  public static UnaryExpression Increment(Expression expression);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that represents the incrementing of the expression by 1.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to increment.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` that represents the implementing method.</param>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that represents the incremented expression.</returns>
  public static UnaryExpression Increment(Expression expression, MethodInfo method);

  /// <summary>Creates an `System.Linq.Expressions.InvocationExpression` that applies a delegate or lambda expression to a list of argument expressions.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` that represents the delegate or lambda expression to be applied to.</param>
  /// <param name="arguments">An `System.Collections.Generic.IEnumerable` that contains `System.Linq.Expressions.Expression` objects that represent the arguments that the delegate or lambda expression is applied to.</param>
  /// <exception cref="T:System.ArgumentNullException">`expression` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`expression`.Type does not represent a delegate type or an `System.Linq.Expressions.Expression`. -or- The `System.Linq.Expressions.Expression.Type` property of an element of `arguments` is not assignable to the type of the corresponding parameter of the delegate represented by `expression`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`arguments` does not contain the same number of elements as the list of parameters for the delegate represented by `expression`.</exception>
  /// <returns>An `System.Linq.Expressions.InvocationExpression` that applies the specified delegate or lambda expression to the provided arguments.</returns>
  public static InvocationExpression Invoke(Expression expression, IEnumerable<Expression> arguments);

  /// <summary>Creates an `System.Linq.Expressions.InvocationExpression` that applies a delegate or lambda expression to a list of argument expressions.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` that represents the delegate or lambda expression to be applied.</param>
  /// <param name="arguments">An array of `System.Linq.Expressions.Expression` objects that represent the arguments that the delegate or lambda expression is applied to.</param>
  /// <exception cref="T:System.ArgumentNullException">`expression` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`expression`.Type does not represent a delegate type or an `System.Linq.Expressions.Expression`. -or- The `System.Linq.Expressions.Expression.Type` property of an element of `arguments` is not assignable to the type of the corresponding parameter of the delegate represented by `expression`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`arguments` does not contain the same number of elements as the list of parameters for the delegate represented by `expression`.</exception>
  /// <returns>An `System.Linq.Expressions.InvocationExpression` that applies the specified delegate or lambda expression to the provided arguments.</returns>
  public static InvocationExpression Invoke(Expression expression, params Expression[] arguments);

  /// <summary>Returns whether the expression evaluates to false.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to evaluate.</param>
  /// <returns>An instance of `System.Linq.Expressions.UnaryExpression`.</returns>
  public static UnaryExpression IsFalse(Expression expression);

  /// <summary>Returns whether the expression evaluates to false.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to evaluate.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` that represents the implementing method.</param>
  /// <returns>An instance of `System.Linq.Expressions.UnaryExpression`.</returns>
  public static UnaryExpression IsFalse(Expression expression, MethodInfo method);

  /// <summary>Returns whether the expression evaluates to true.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to evaluate.</param>
  /// <returns>An instance of `System.Linq.Expressions.UnaryExpression`.</returns>
  public static UnaryExpression IsTrue(Expression expression);

  /// <summary>Returns whether the expression evaluates to true.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to evaluate.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` that represents the implementing method.</param>
  /// <returns>An instance of `System.Linq.Expressions.UnaryExpression`.</returns>
  public static UnaryExpression IsTrue(Expression expression, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.LabelTarget` representing a label with void type and no name.</summary>
  /// <returns>The new `System.Linq.Expressions.LabelTarget`.</returns>
  public static LabelTarget Label();

  /// <summary>Creates a `System.Linq.Expressions.LabelExpression` representing a label without a default value.</summary>
  /// <param name="target">The `System.Linq.Expressions.LabelTarget` that this `System.Linq.Expressions.LabelExpression` will be associated with.</param>
  /// <returns>A `System.Linq.Expressions.LabelExpression` without a default value.</returns>
  public static LabelExpression Label(LabelTarget target);

  /// <summary>Creates a `System.Linq.Expressions.LabelExpression` representing a label with the given default value.</summary>
  /// <param name="target">The `System.Linq.Expressions.LabelTarget` that this `System.Linq.Expressions.LabelExpression` will be associated with.</param>
  /// <param name="defaultValue">The value of this `System.Linq.Expressions.LabelExpression` when the label is reached through regular control flow.</param>
  /// <returns>A `System.Linq.Expressions.LabelExpression` with the given default value.</returns>
  public static LabelExpression Label(LabelTarget target, Expression defaultValue);

  /// <summary>Creates a `System.Linq.Expressions.LabelTarget` representing a label with void type and the given name.</summary>
  /// <param name="name">The name of the label.</param>
  /// <returns>The new `System.Linq.Expressions.LabelTarget`.</returns>
  public static LabelTarget Label(string name);

  /// <summary>Creates a `System.Linq.Expressions.LabelTarget` representing a label with the given type.</summary>
  /// <param name="type">The type of value that is passed when jumping to the label.</param>
  /// <returns>The new `System.Linq.Expressions.LabelTarget`.</returns>
  public static LabelTarget Label(Type type);

  /// <summary>Creates a `System.Linq.Expressions.LabelTarget` representing a label with the given type and name.</summary>
  /// <param name="type">The type of value that is passed when jumping to the label.</param>
  /// <param name="name">The name of the label.</param>
  /// <returns>The new `System.Linq.Expressions.LabelTarget`.</returns>
  public static LabelTarget Label(Type type, string name);

  /// <summary>Creates a `System.Linq.Expressions.LambdaExpression` by first constructing a delegate type from the expression body, a parameter that indicates whether tail call optimization will be applied, and an enumerable collection of parameter expressions. It can be used when the delegate type is not known at compile time.</summary>
  /// <param name="body">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.LambdaExpression.Body` property equal to.</param>
  /// <param name="tailCall">A `System.Boolean` that indicates if tail call optimization will be applied when compiling the created expression.</param>
  /// <param name="parameters">An `System.Collections.Generic.IEnumerable` that contains `System.Linq.Expressions.ParameterExpression` objects to use to populate the `System.Linq.Expressions.LambdaExpression.Parameters` collection.</param>
  /// <returns>A `System.Linq.Expressions.LambdaExpression` that has the `System.Linq.Expressions.LambdaExpression.NodeType` property equal to Lambda and the `System.Linq.Expressions.LambdaExpression.Body` and `System.Linq.Expressions.LambdaExpression.Parameters` properties set to the specified values.</returns>
  public static LambdaExpression Lambda(Expression body, bool tailCall, IEnumerable<ParameterExpression> parameters);

  /// <summary>Creates a `System.Linq.Expressions.LambdaExpression` by first constructing a delegate type from the expression body, a parameter that indicates whether tail call optimization will be applied, and an array of parameter expressions. It can be used when the delegate type is not known at compile time.</summary>
  /// <param name="body">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.LambdaExpression.Body` property equal to.</param>
  /// <param name="tailCall">A `System.Boolean` that indicates if tail call optimization will be applied when compiling the created expression.</param>
  /// <param name="parameters">An array that contains `System.Linq.Expressions.ParameterExpression` objects to use to populate the `System.Linq.Expressions.LambdaExpression.Parameters` collection.</param>
  /// <returns>A `System.Linq.Expressions.LambdaExpression` that has the `System.Linq.Expressions.LambdaExpression.NodeType` property equal to Lambda and the `System.Linq.Expressions.LambdaExpression.Body` and `System.Linq.Expressions.LambdaExpression.Parameters` properties set to the specified values.</returns>
  public static LambdaExpression Lambda(Expression body, bool tailCall, params ParameterExpression[] parameters);

  /// <summary>Creates a `System.Linq.Expressions.LambdaExpression` by first constructing a delegate type from the expression body, and an enumerable collection of parameter expressions. It can be used when the delegate type is not known at compile time.</summary>
  /// <param name="body">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.LambdaExpression.Body` property equal to.</param>
  /// <param name="parameters">An `System.Collections.Generic.IEnumerable` that contains `System.Linq.Expressions.ParameterExpression` objects to use to populate the `System.Linq.Expressions.LambdaExpression.Parameters` collection.</param>
  /// <returns>A `System.Linq.Expressions.LambdaExpression` that has the `System.Linq.Expressions.LambdaExpression.NodeType` property equal to Lambda and the `System.Linq.Expressions.LambdaExpression.Body` and `System.Linq.Expressions.LambdaExpression.Parameters` properties set to the specified values.</returns>
  public static LambdaExpression Lambda(Expression body, IEnumerable<ParameterExpression> parameters);

  /// <summary>Creates a `System.Linq.Expressions.LambdaExpression` by first constructing a delegate type from the expression body, and an array of parameter expressions. It can be used when the delegate type is not known at compile time.</summary>
  /// <param name="body">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.LambdaExpression.Body` property equal to.</param>
  /// <param name="parameters">An array of `System.Linq.Expressions.ParameterExpression` objects to use to populate the `System.Linq.Expressions.LambdaExpression.Parameters` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`body` is `null`. -or- One or more elements of `parameters` are `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`parameters` contains more than sixteen elements.</exception>
  /// <returns>A `System.Linq.Expressions.LambdaExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Lambda` and the `System.Linq.Expressions.LambdaExpression.Body` and `System.Linq.Expressions.LambdaExpression.Parameters` properties set to the specified values.</returns>
  public static LambdaExpression Lambda(Expression body, params ParameterExpression[] parameters);

  /// <summary>Creates a `System.Linq.Expressions.LambdaExpression` by first constructing a delegate type from the expression body, the name for the lambda, a parameter that indicates whether tail call optimization will be applied, and an enumerable collection of parameter expressions. It can be used when the delegate type is not known at compile time.</summary>
  /// <param name="body">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.LambdaExpression.Body` property equal to.</param>
  /// <param name="name">The name for the lambda. Used for emitting debug information.</param>
  /// <param name="tailCall">A `System.Boolean` that indicates if tail call optimization will be applied when compiling the created expression.</param>
  /// <param name="parameters">An `System.Collections.Generic.IEnumerable` that contains `System.Linq.Expressions.ParameterExpression` objects to use to populate the `System.Linq.Expressions.LambdaExpression.Parameters` collection.</param>
  /// <returns>A `System.Linq.Expressions.LambdaExpression` that has the `System.Linq.Expressions.LambdaExpression.NodeType` property equal to Lambda and the `System.Linq.Expressions.LambdaExpression.Body` and `System.Linq.Expressions.LambdaExpression.Parameters` properties set to the specified values.</returns>
  public static LambdaExpression Lambda(Expression body, string name, bool tailCall, IEnumerable<ParameterExpression> parameters);

  /// <summary>Creates a `System.Linq.Expressions.LambdaExpression` by first constructing a delegate type from the expression body, the name for the lambda, and an enumerable collection of parameter expressions. It can be used when the delegate type is not known at compile time.</summary>
  /// <param name="body">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.LambdaExpression.Body` property equal to.</param>
  /// <param name="name">The name for the lambda. Used for emitting debug information.</param>
  /// <param name="parameters">An `System.Collections.Generic.IEnumerable` that contains `System.Linq.Expressions.ParameterExpression` objects to use to populate the `System.Linq.Expressions.LambdaExpression.Parameters` collection.</param>
  /// <returns>A `System.Linq.Expressions.LambdaExpression` that has the `System.Linq.Expressions.LambdaExpression.NodeType` property equal to Lambda and the `System.Linq.Expressions.LambdaExpression.Body` and `System.Linq.Expressions.LambdaExpression.Parameters` properties set to the specified values.</returns>
  public static LambdaExpression Lambda(Expression body, string name, IEnumerable<ParameterExpression> parameters);

  /// <summary>Creates a `System.Linq.Expressions.LambdaExpression` where the delegate type is known at compile time, with a parameter that indicates whether tail call optimization will be applied, and an enumerable collection of parameter expressions.</summary>
  /// <param name="delegateType">A `System.Linq.Expressions.Expression.Type` representing the delegate signature for the lambda.</param>
  /// <param name="body">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.LambdaExpression.Body` property equal to.</param>
  /// <param name="tailCall">A `System.Boolean` that indicates if tail call optimization will be applied when compiling the created expression.</param>
  /// <param name="parameters">An `System.Collections.Generic.IEnumerable` that contains `System.Linq.Expressions.ParameterExpression` objects to use to populate the `System.Linq.Expressions.LambdaExpression.Parameters` collection.</param>
  /// <returns>A `System.Linq.Expressions.LambdaExpression` that has the `System.Linq.Expressions.LambdaExpression.NodeType` property equal to Lambda and the `System.Linq.Expressions.LambdaExpression.Body` and `System.Linq.Expressions.LambdaExpression.Parameters` properties set to the specified values.</returns>
  public static LambdaExpression Lambda(Type delegateType, Expression body, bool tailCall, IEnumerable<ParameterExpression> parameters);

  /// <summary>Creates a `System.Linq.Expressions.LambdaExpression` where the delegate type is known at compile time, with a parameter that indicates whether tail call optimization will be applied, and an array of parameter expressions.</summary>
  /// <param name="delegateType">A `System.Linq.Expressions.Expression.Type` representing the delegate signature for the lambda.</param>
  /// <param name="body">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.LambdaExpression.Body` property equal to.</param>
  /// <param name="tailCall">A `System.Boolean` that indicates if tail call optimization will be applied when compiling the created expression.</param>
  /// <param name="parameters">An array that contains `System.Linq.Expressions.ParameterExpression` objects to use to populate the `System.Linq.Expressions.LambdaExpression.Parameters` collection.</param>
  /// <returns>A `System.Linq.Expressions.LambdaExpression` that has the `System.Linq.Expressions.LambdaExpression.NodeType` property equal to Lambda and the `System.Linq.Expressions.LambdaExpression.Body` and `System.Linq.Expressions.LambdaExpression.Parameters` properties set to the specified values.</returns>
  public static LambdaExpression Lambda(Type delegateType, Expression body, bool tailCall, params ParameterExpression[] parameters);

  /// <summary>Creates a `System.Linq.Expressions.LambdaExpression` where the delegate type is known at compile time, with an enumerable collection of parameter expressions.</summary>
  /// <param name="delegateType">A `System.Type` that represents a delegate signature for the lambda.</param>
  /// <param name="body">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.LambdaExpression.Body` property equal to.</param>
  /// <param name="parameters">An `System.Collections.Generic.IEnumerable` that contains `System.Linq.Expressions.ParameterExpression` objects to use to populate the `System.Linq.Expressions.LambdaExpression.Parameters` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`delegateType` or `body` is `null`. -or- One or more elements in `parameters` are `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`delegateType` does not represent a delegate type. -or- `body`.Type represents a type that is not assignable to the return type of the delegate type represented by `delegateType`. -or- `parameters` does not contain the same number of elements as the list of parameters for the delegate type represented by `delegateType`. -or- The `System.Linq.Expressions.Expression.Type` property of an element of `parameters` is not assignable from the type of the corresponding parameter type of the delegate type represented by `delegateType`.</exception>
  /// <returns>An object that represents a lambda expression which has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Lambda` and the `System.Linq.Expressions.LambdaExpression.Body` and `System.Linq.Expressions.LambdaExpression.Parameters` properties set to the specified values.</returns>
  public static LambdaExpression Lambda(Type delegateType, Expression body, IEnumerable<ParameterExpression> parameters);

  /// <summary>Creates a `System.Linq.Expressions.LambdaExpression` where the delegate type is known at compile time, with an array of parameter expressions.</summary>
  /// <param name="delegateType">A `System.Type` that represents a delegate signature for the lambda.</param>
  /// <param name="body">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.LambdaExpression.Body` property equal to.</param>
  /// <param name="parameters">An array of `System.Linq.Expressions.ParameterExpression` objects to use to populate the `System.Linq.Expressions.LambdaExpression.Parameters` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`delegateType` or `body` is `null`. -or- One or more elements in `parameters` are `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`delegateType` does not represent a delegate type. -or- `body`.Type represents a type that is not assignable to the return type of the delegate type represented by `delegateType`. -or- `parameters` does not contain the same number of elements as the list of parameters for the delegate type represented by `delegateType`. -or- The `System.Linq.Expressions.Expression.Type` property of an element of `parameters` is not assignable from the type of the corresponding parameter type of the delegate type represented by `delegateType`.</exception>
  /// <returns>An object that represents a lambda expression which has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Lambda` and the `System.Linq.Expressions.LambdaExpression.Body` and `System.Linq.Expressions.LambdaExpression.Parameters` properties set to the specified values.</returns>
  public static LambdaExpression Lambda(Type delegateType, Expression body, params ParameterExpression[] parameters);

  /// <summary>Creates a `System.Linq.Expressions.LambdaExpression` where the delegate type is known at compile time, with the name for the lambda, a parameter that indicates whether tail call optimization will be applied, and an enumerable collection of parameter expressions.</summary>
  /// <param name="delegateType">A `System.Linq.Expressions.Expression.Type` representing the delegate signature for the lambda.</param>
  /// <param name="body">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.LambdaExpression.Body` property equal to.</param>
  /// <param name="name">The name for the lambda. Used for emitting debug information.</param>
  /// <param name="tailCall">A `System.Boolean` that indicates if tail call optimization will be applied when compiling the created expression.</param>
  /// <param name="parameters">An `System.Collections.Generic.IEnumerable` that contains `System.Linq.Expressions.ParameterExpression` objects to use to populate the `System.Linq.Expressions.LambdaExpression.Parameters` collection.</param>
  /// <returns>A `System.Linq.Expressions.LambdaExpression` that has the `System.Linq.Expressions.LambdaExpression.NodeType` property equal to Lambda and the `System.Linq.Expressions.LambdaExpression.Body` and `System.Linq.Expressions.LambdaExpression.Parameters` properties set to the specified values.</returns>
  public static LambdaExpression Lambda(Type delegateType, Expression body, string name, bool tailCall, IEnumerable<ParameterExpression> parameters);

  /// <summary>Creates a `System.Linq.Expressions.LambdaExpression` where the delegate type is known at compile time, with the name for the lambda, and an enumerable collection of parameter expressions.</summary>
  /// <param name="delegateType">A `System.Linq.Expressions.Expression.Type` representing the delegate signature for the lambda.</param>
  /// <param name="body">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.LambdaExpression.Body` property equal to.</param>
  /// <param name="name">The name for the lambda. Used for emitting debug information.</param>
  /// <param name="parameters">An `System.Collections.Generic.IEnumerable` that contains `System.Linq.Expressions.ParameterExpression` objects to use to populate the `System.Linq.Expressions.LambdaExpression.Parameters` collection.</param>
  /// <returns>A `System.Linq.Expressions.LambdaExpression` that has the `System.Linq.Expressions.LambdaExpression.NodeType` property equal to Lambda and the `System.Linq.Expressions.LambdaExpression.Body` and `System.Linq.Expressions.LambdaExpression.Parameters` properties set to the specified values.</returns>
  public static LambdaExpression Lambda(Type delegateType, Expression body, string name, IEnumerable<ParameterExpression> parameters);

  /// <summary>Creates an `System.Linq.Expressions.Expression` where the delegate type is known at compile time, with a parameter that indicates whether tail call optimization will be applied, and an enumerable collection of parameter expressions.</summary>
  /// <param name="body">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.LambdaExpression.Body` property equal to.</param>
  /// <param name="tailCall">A `System.Boolean` that indicates if tail call optimization will be applied when compiling the created expression.</param>
  /// <param name="parameters">An `System.Collections.Generic.IEnumerable` that contains `System.Linq.Expressions.ParameterExpression` objects to use to populate the `System.Linq.Expressions.LambdaExpression.Parameters` collection.</param>
  /// <returns>An `System.Linq.Expressions.Expression` that has the `System.Linq.Expressions.LambdaExpression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Lambda` and the `System.Linq.Expressions.LambdaExpression.Body` and `System.Linq.Expressions.LambdaExpression.Parameters` properties set to the specified values.</returns>
  public static Expression<TDelegate> Lambda<TDelegate>(Expression body, bool tailCall, IEnumerable<ParameterExpression> parameters);

  /// <summary>Creates an `System.Linq.Expressions.Expression` where the delegate type is known at compile time, with a parameter that indicates whether tail call optimization will be applied, and an array of parameter expressions.</summary>
  /// <param name="body">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.LambdaExpression.Body` property equal to.</param>
  /// <param name="tailCall">A `System.Boolean` that indicates if tail call optimization will be applied when compiling the created expression.</param>
  /// <param name="parameters">An array that contains `System.Linq.Expressions.ParameterExpression` objects to use to populate the `System.Linq.Expressions.LambdaExpression.Parameters` collection.</param>
  /// <returns>An `System.Linq.Expressions.Expression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Lambda` and the `System.Linq.Expressions.LambdaExpression.Body` and `System.Linq.Expressions.LambdaExpression.Parameters` properties set to the specified values.</returns>
  public static Expression<TDelegate> Lambda<TDelegate>(Expression body, bool tailCall, params ParameterExpression[] parameters);

  /// <summary>Creates an `System.Linq.Expressions.Expression` where the delegate type is known at compile time, with an enumerable collection of parameter expressions.</summary>
  /// <param name="body">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.LambdaExpression.Body` property equal to.</param>
  /// <param name="parameters">An `System.Collections.Generic.IEnumerable` that contains `System.Linq.Expressions.ParameterExpression` objects to use to populate the `System.Linq.Expressions.LambdaExpression.Parameters` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`body` is `null`. -or- One or more elements in `parameters` are `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`TDelegate` is not a delegate type. -or- `body`.Type represents a type that is not assignable to the return type of `TDelegate`. -or- `parameters` does not contain the same number of elements as the list of parameters for `TDelegate`. -or- The `System.Linq.Expressions.Expression.Type` property of an element of `parameters` is not assignable from the type of the corresponding parameter type of `TDelegate`.</exception>
  /// <returns>An `System.Linq.Expressions.Expression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Lambda` and the `System.Linq.Expressions.LambdaExpression.Body` and `System.Linq.Expressions.LambdaExpression.Parameters` properties set to the specified values.</returns>
  public static Expression<TDelegate> Lambda<TDelegate>(Expression body, IEnumerable<ParameterExpression> parameters);

  /// <summary>Creates an `System.Linq.Expressions.Expression` where the delegate type is known at compile time, with an array of parameter expressions.</summary>
  /// <param name="body">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.LambdaExpression.Body` property equal to.</param>
  /// <param name="parameters">An array of `System.Linq.Expressions.ParameterExpression` objects to use to populate the `System.Linq.Expressions.LambdaExpression.Parameters` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`body` is `null`. -or- One or more elements in `parameters` are `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`TDelegate` is not a delegate type. -or- `body`.Type represents a type that is not assignable to the return type of `TDelegate`. -or- `parameters` does not contain the same number of elements as the list of parameters for `TDelegate`. -or- The `System.Linq.Expressions.Expression.Type` property of an element of `parameters` is not assignable from the type of the corresponding parameter type of `TDelegate`.</exception>
  /// <returns>An `System.Linq.Expressions.Expression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Lambda` and the `System.Linq.Expressions.LambdaExpression.Body` and `System.Linq.Expressions.LambdaExpression.Parameters` properties set to the specified values.</returns>
  public static Expression<TDelegate> Lambda<TDelegate>(Expression body, params ParameterExpression[] parameters);

  /// <summary>Creates an `System.Linq.Expressions.Expression` where the delegate type is known at compile time, with the name for the lambda, a parameter that indicates whether tail call optimization will be applied, and an enumerable collection of parameter expressions.</summary>
  /// <param name="body">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.LambdaExpression.Body` property equal to.</param>
  /// <param name="name">The name of the lambda. Used for generating debugging info.</param>
  /// <param name="tailCall">A `System.Boolean` that indicates if tail call optimization will be applied when compiling the created expression.</param>
  /// <param name="parameters">An `System.Collections.Generic.IEnumerable` that contains `System.Linq.Expressions.ParameterExpression` objects to use to populate the `System.Linq.Expressions.LambdaExpression.Parameters` collection.</param>
  /// <returns>An `System.Linq.Expressions.Expression` that has the `System.Linq.Expressions.LambdaExpression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Lambda` and the `System.Linq.Expressions.LambdaExpression.Body` and `System.Linq.Expressions.LambdaExpression.Parameters` properties set to the specified values.</returns>
  public static Expression<TDelegate> Lambda<TDelegate>(Expression body, string name, bool tailCall, IEnumerable<ParameterExpression> parameters);

  /// <summary>Creates an `System.Linq.Expressions.Expression` where the delegate type is known at compile time, with the name for the lambda, and an enumerable collection of parameter expressions.</summary>
  /// <param name="body">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.LambdaExpression.Body` property equal to.</param>
  /// <param name="name">The name of the lambda. Used for generating debugging information.</param>
  /// <param name="parameters">An `System.Collections.Generic.IEnumerable` that contains `System.Linq.Expressions.ParameterExpression` objects to use to populate the `System.Linq.Expressions.LambdaExpression.Parameters` collection.</param>
  /// <returns>An `System.Linq.Expressions.Expression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Lambda` and the `System.Linq.Expressions.LambdaExpression.Body` and `System.Linq.Expressions.LambdaExpression.Parameters` properties set to the specified values.</returns>
  public static Expression<TDelegate> Lambda<TDelegate>(Expression body, string name, IEnumerable<ParameterExpression> parameters);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a bitwise left-shift operation.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The left-shift operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.LeftShift` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression LeftShift(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a bitwise left-shift operation.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`method` is not `null` and the method it represents returns `void`, is not `static` (`Shared` in Visual Basic), or does not take exactly two arguments.</exception>
  /// <exception cref="T:System.InvalidOperationException">`method` is `null` and the left-shift operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.LeftShift` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression LeftShift(Expression left, Expression right, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a bitwise left-shift assignment operation.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.LeftShiftAssign` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression LeftShiftAssign(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a bitwise left-shift assignment operation.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.LeftShiftAssign` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression LeftShiftAssign(Expression left, Expression right, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a bitwise left-shift assignment operation.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <param name="conversion">A `System.Linq.Expressions.LambdaExpression` to set the `System.Linq.Expressions.BinaryExpression.Conversion` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.LeftShiftAssign` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, `System.Linq.Expressions.BinaryExpression.Method`, and `System.Linq.Expressions.BinaryExpression.Conversion` properties set to the specified values.</returns>
  public static BinaryExpression LeftShiftAssign(Expression left, Expression right, MethodInfo method, LambdaExpression conversion);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a "less than" numeric comparison.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The "less than" operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.LessThan` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression LessThan(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a "less than" numeric comparison.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="liftToNull">`true` to set `System.Linq.Expressions.BinaryExpression.IsLiftedToNull` to `true`; `false` to set `System.Linq.Expressions.BinaryExpression.IsLiftedToNull` to `false`.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`method` is not `null` and the method it represents returns `void`, is not `static` (`Shared` in Visual Basic), or does not take exactly two arguments.</exception>
  /// <exception cref="T:System.InvalidOperationException">`method` is `null` and the "less than" operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.LessThan` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, `System.Linq.Expressions.BinaryExpression.IsLiftedToNull`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression LessThan(Expression left, Expression right, bool liftToNull, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a " less than or equal" numeric comparison.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The "less than or equal" operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.LessThanOrEqual` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression LessThanOrEqual(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a "less than or equal" numeric comparison.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="liftToNull">`true` to set `System.Linq.Expressions.BinaryExpression.IsLiftedToNull` to `true`; `false` to set `System.Linq.Expressions.BinaryExpression.IsLiftedToNull` to `false`.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`method` is not `null` and the method it represents returns `void`, is not `static` (`Shared` in Visual Basic), or does not take exactly two arguments.</exception>
  /// <exception cref="T:System.InvalidOperationException">`method` is `null` and the "less than or equal" operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.LessThanOrEqual` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, `System.Linq.Expressions.BinaryExpression.IsLiftedToNull`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression LessThanOrEqual(Expression left, Expression right, bool liftToNull, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.MemberListBinding` where the member is a field or property.</summary>
  /// <param name="member">A `System.Reflection.MemberInfo` that represents a field or property to set the `System.Linq.Expressions.MemberBinding.Member` property equal to.</param>
  /// <param name="initializers">An `System.Collections.Generic.IEnumerable` that contains `System.Linq.Expressions.ElementInit` objects to use to populate the `System.Linq.Expressions.MemberListBinding.Initializers` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`member` is `null`. -or- One or more elements of `initializers` are `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`member` does not represent a field or property. -or- The `System.Reflection.FieldInfo.FieldType` or `System.Reflection.PropertyInfo.PropertyType` of the field or property that `member` represents does not implement `System.Collections.IEnumerable`.</exception>
  /// <returns>A `System.Linq.Expressions.MemberListBinding` that has the `System.Linq.Expressions.MemberBinding.BindingType` property equal to `System.Linq.Expressions.MemberBindingType.ListBinding` and the `System.Linq.Expressions.MemberBinding.Member` and `System.Linq.Expressions.MemberListBinding.Initializers` properties set to the specified values.</returns>
  public static MemberListBinding ListBind(MemberInfo member, IEnumerable<ElementInit> initializers);

  /// <summary>Creates a `System.Linq.Expressions.MemberListBinding` where the member is a field or property.</summary>
  /// <param name="member">A `System.Reflection.MemberInfo` that represents a field or property to set the `System.Linq.Expressions.MemberBinding.Member` property equal to.</param>
  /// <param name="initializers">An array of `System.Linq.Expressions.ElementInit` objects to use to populate the `System.Linq.Expressions.MemberListBinding.Initializers` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`member` is `null`. -or- One or more elements of `initializers` are `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`member` does not represent a field or property. -or- The `System.Reflection.FieldInfo.FieldType` or `System.Reflection.PropertyInfo.PropertyType` of the field or property that `member` represents does not implement `System.Collections.IEnumerable`.</exception>
  /// <returns>A `System.Linq.Expressions.MemberListBinding` that has the `System.Linq.Expressions.MemberBinding.BindingType` property equal to `System.Linq.Expressions.MemberBindingType.ListBinding` and the `System.Linq.Expressions.MemberBinding.Member` and `System.Linq.Expressions.MemberListBinding.Initializers` properties set to the specified values.</returns>
  public static MemberListBinding ListBind(MemberInfo member, params ElementInit[] initializers);

  /// <summary>Creates a `System.Linq.Expressions.MemberListBinding` based on a specified property accessor method.</summary>
  /// <param name="propertyAccessor">A `System.Reflection.MethodInfo` that represents a property accessor method.</param>
  /// <param name="initializers">An `System.Collections.Generic.IEnumerable` that contains `System.Linq.Expressions.ElementInit` objects to use to populate the `System.Linq.Expressions.MemberListBinding.Initializers` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`propertyAccessor` is `null`. -or- One or more elements of `initializers` are `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`propertyAccessor` does not represent a property accessor method. -or- The `System.Reflection.PropertyInfo.PropertyType` of the property that the method represented by `propertyAccessor` accesses does not implement `System.Collections.IEnumerable`.</exception>
  /// <returns>A `System.Linq.Expressions.MemberListBinding` that has the `System.Linq.Expressions.MemberBinding.BindingType` property equal to `System.Linq.Expressions.MemberBindingType.ListBinding`, the `System.Linq.Expressions.MemberBinding.Member` property set to the `System.Reflection.MemberInfo` that represents the property accessed in `propertyAccessor`, and `System.Linq.Expressions.MemberListBinding.Initializers` populated with the elements of `initializers`.</returns>
  public static MemberListBinding ListBind(MethodInfo propertyAccessor, IEnumerable<ElementInit> initializers);

  /// <summary>Creates a `System.Linq.Expressions.MemberListBinding` object based on a specified property accessor method.</summary>
  /// <param name="propertyAccessor">A `System.Reflection.MethodInfo` that represents a property accessor method.</param>
  /// <param name="initializers">An array of `System.Linq.Expressions.ElementInit` objects to use to populate the `System.Linq.Expressions.MemberListBinding.Initializers` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`propertyAccessor` is `null`. -or- One or more elements of `initializers` are `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`propertyAccessor` does not represent a property accessor method. -or- The `System.Reflection.PropertyInfo.PropertyType` of the property that the method represented by `propertyAccessor` accesses does not implement `System.Collections.IEnumerable`.</exception>
  /// <returns>A `System.Linq.Expressions.MemberListBinding` that has the `System.Linq.Expressions.MemberBinding.BindingType` property equal to `System.Linq.Expressions.MemberBindingType.ListBinding`, the `System.Linq.Expressions.MemberBinding.Member` property set to the `System.Reflection.MemberInfo` that represents the property accessed in `propertyAccessor`, and `System.Linq.Expressions.MemberListBinding.Initializers` populated with the elements of `initializers`.</returns>
  public static MemberListBinding ListBind(MethodInfo propertyAccessor, params ElementInit[] initializers);

  /// <summary>Creates a `System.Linq.Expressions.ListInitExpression` that uses specified `System.Linq.Expressions.ElementInit` objects to initialize a collection.</summary>
  /// <param name="newExpression">A `System.Linq.Expressions.NewExpression` to set the `System.Linq.Expressions.ListInitExpression.NewExpression` property equal to.</param>
  /// <param name="initializers">An `System.Collections.Generic.IEnumerable` that contains `System.Linq.Expressions.ElementInit` objects to use to populate the `System.Linq.Expressions.ListInitExpression.Initializers` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`newExpression` or `initializers` is `null`. -or- One or more elements of `initializers` are `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`newExpression`.Type does not implement `System.Collections.IEnumerable`.</exception>
  /// <returns>A `System.Linq.Expressions.ListInitExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.ListInit` and the `System.Linq.Expressions.ListInitExpression.NewExpression` and `System.Linq.Expressions.ListInitExpression.Initializers` properties set to the specified values.</returns>
  public static ListInitExpression ListInit(NewExpression newExpression, IEnumerable<ElementInit> initializers);

  /// <summary>Creates a `System.Linq.Expressions.ListInitExpression` that uses a method named "Add" to add elements to a collection.</summary>
  /// <param name="newExpression">A `System.Linq.Expressions.NewExpression` to set the `System.Linq.Expressions.ListInitExpression.NewExpression` property equal to.</param>
  /// <param name="initializers">An `System.Collections.Generic.IEnumerable` that contains `System.Linq.Expressions.Expression` objects to use to populate the `System.Linq.Expressions.ListInitExpression.Initializers` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`newExpression` or `initializers` is `null`. -or- One or more elements of `initializers` are `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`newExpression`.Type does not implement `System.Collections.IEnumerable`.</exception>
  /// <exception cref="T:System.InvalidOperationException">There is no instance method named "Add" (case insensitive) declared in `newExpression`.Type or its base type. -or- The add method on `newExpression`.Type or its base type does not take exactly one argument. -or- The type represented by the `System.Linq.Expressions.Expression.Type` property of the first element of `initializers` is not assignable to the argument type of the add method on `newExpression`.Type or its base type. -or- More than one argument-compatible method named "Add" (case-insensitive) exists on `newExpression`.Type and/or its base type.</exception>
  /// <returns>A `System.Linq.Expressions.ListInitExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.ListInit` and the `System.Linq.Expressions.ListInitExpression.NewExpression` property set to the specified value.</returns>
  public static ListInitExpression ListInit(NewExpression newExpression, IEnumerable<Expression> initializers);

  /// <summary>Creates a `System.Linq.Expressions.ListInitExpression` that uses specified `System.Linq.Expressions.ElementInit` objects to initialize a collection.</summary>
  /// <param name="newExpression">A `System.Linq.Expressions.NewExpression` to set the `System.Linq.Expressions.ListInitExpression.NewExpression` property equal to.</param>
  /// <param name="initializers">An array of `System.Linq.Expressions.ElementInit` objects to use to populate the `System.Linq.Expressions.ListInitExpression.Initializers` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`newExpression` or `initializers` is `null`. -or- One or more elements of `initializers` are `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`newExpression`.Type does not implement `System.Collections.IEnumerable`.</exception>
  /// <returns>A `System.Linq.Expressions.ListInitExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.ListInit` and the `System.Linq.Expressions.ListInitExpression.NewExpression` and `System.Linq.Expressions.ListInitExpression.Initializers` properties set to the specified values.</returns>
  public static ListInitExpression ListInit(NewExpression newExpression, params ElementInit[] initializers);

  /// <summary>Creates a `System.Linq.Expressions.ListInitExpression` that uses a method named "Add" to add elements to a collection.</summary>
  /// <param name="newExpression">A `System.Linq.Expressions.NewExpression` to set the `System.Linq.Expressions.ListInitExpression.NewExpression` property equal to.</param>
  /// <param name="initializers">An array of `System.Linq.Expressions.Expression` objects to use to populate the `System.Linq.Expressions.ListInitExpression.Initializers` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`newExpression` or `initializers` is `null`. -or- One or more elements of `initializers` are `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`newExpression`.Type does not implement `System.Collections.IEnumerable`.</exception>
  /// <exception cref="T:System.InvalidOperationException">There is no instance method named "Add" (case insensitive) declared in `newExpression`.Type or its base type. -or- The add method on `newExpression`.Type or its base type does not take exactly one argument. -or- The type represented by the `System.Linq.Expressions.Expression.Type` property of the first element of `initializers` is not assignable to the argument type of the add method on `newExpression`.Type or its base type. -or- More than one argument-compatible method named "Add" (case-insensitive) exists on `newExpression`.Type and/or its base type.</exception>
  /// <returns>A `System.Linq.Expressions.ListInitExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.ListInit` and the `System.Linq.Expressions.ListInitExpression.NewExpression` property set to the specified value.</returns>
  public static ListInitExpression ListInit(NewExpression newExpression, params Expression[] initializers);

  /// <summary>Creates a `System.Linq.Expressions.ListInitExpression` that uses a specified method to add elements to a collection.</summary>
  /// <param name="newExpression">A `System.Linq.Expressions.NewExpression` to set the `System.Linq.Expressions.ListInitExpression.NewExpression` property equal to.</param>
  /// <param name="addMethod">A `System.Reflection.MethodInfo` that represents an instance method named "Add" (case insensitive), that adds an element to a collection.</param>
  /// <param name="initializers">An `System.Collections.Generic.IEnumerable` that contains `System.Linq.Expressions.Expression` objects to use to populate the `System.Linq.Expressions.ListInitExpression.Initializers` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`newExpression` or `initializers` is `null`. -or- One or more elements of `initializers` are `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`newExpression`.Type does not implement `System.Collections.IEnumerable`. -or- `addMethod` is not `null` and it does not represent an instance method named "Add" (case insensitive) that takes exactly one argument. -or- `addMethod` is not `null` and the type represented by the `System.Linq.Expressions.Expression.Type` property of one or more elements of `initializers` is not assignable to the argument type of the method that `addMethod` represents.</exception>
  /// <exception cref="T:System.InvalidOperationException">`addMethod` is `null` and no instance method named "Add" that takes one type-compatible argument exists on `newExpression`.Type or its base type.</exception>
  /// <returns>A `System.Linq.Expressions.ListInitExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.ListInit` and the `System.Linq.Expressions.ListInitExpression.NewExpression` property set to the specified value.</returns>
  public static ListInitExpression ListInit(NewExpression newExpression, MethodInfo addMethod, IEnumerable<Expression> initializers);

  /// <summary>Creates a `System.Linq.Expressions.ListInitExpression` that uses a specified method to add elements to a collection.</summary>
  /// <param name="newExpression">A `System.Linq.Expressions.NewExpression` to set the `System.Linq.Expressions.ListInitExpression.NewExpression` property equal to.</param>
  /// <param name="addMethod">A `System.Reflection.MethodInfo` that represents an instance method that takes one argument, that adds an element to a collection.</param>
  /// <param name="initializers">An array of `System.Linq.Expressions.Expression` objects to use to populate the `System.Linq.Expressions.ListInitExpression.Initializers` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`newExpression` or `initializers` is `null`. -or- One or more elements of `initializers` are `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`newExpression`.Type does not implement `System.Collections.IEnumerable`. -or- `addMethod` is not `null` and it does not represent an instance method named "Add" (case insensitive) that takes exactly one argument. -or- `addMethod` is not `null` and the type represented by the `System.Linq.Expressions.Expression.Type` property of one or more elements of `initializers` is not assignable to the argument type of the method that `addMethod` represents.</exception>
  /// <exception cref="T:System.InvalidOperationException">`addMethod` is `null` and no instance method named "Add" that takes one type-compatible argument exists on `newExpression`.Type or its base type.</exception>
  /// <returns>A `System.Linq.Expressions.ListInitExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.ListInit` and the `System.Linq.Expressions.ListInitExpression.NewExpression` property set to the specified value.</returns>
  public static ListInitExpression ListInit(NewExpression newExpression, MethodInfo addMethod, params Expression[] initializers);

  /// <summary>Creates a `System.Linq.Expressions.LoopExpression` with the given body.</summary>
  /// <param name="body">The body of the loop.</param>
  /// <returns>The created `System.Linq.Expressions.LoopExpression`.</returns>
  public static LoopExpression Loop(Expression body);

  /// <summary>Creates a `System.Linq.Expressions.LoopExpression` with the given body and break target.</summary>
  /// <param name="body">The body of the loop.</param>
  /// <param name="break">The break target used by the loop body.</param>
  /// <returns>The created `System.Linq.Expressions.LoopExpression`.</returns>
  public static LoopExpression Loop(Expression body, LabelTarget break);

  /// <summary>Creates a `System.Linq.Expressions.LoopExpression` with the given body.</summary>
  /// <param name="body">The body of the loop.</param>
  /// <param name="break">The break target used by the loop body.</param>
  /// <param name="continue">The continue target used by the loop body.</param>
  /// <returns>The created `System.Linq.Expressions.LoopExpression`.</returns>
  public static LoopExpression Loop(Expression body, LabelTarget break, LabelTarget continue);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression`, given the left and right operands, by calling an appropriate factory method.</summary>
  /// <param name="binaryType">The `System.Linq.Expressions.ExpressionType` that specifies the type of binary operation.</param>
  /// <param name="left">An `System.Linq.Expressions.Expression` that represents the left operand.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` that represents the right operand.</param>
  /// <exception cref="T:System.ArgumentException">`binaryType` does not correspond to a binary expression node.</exception>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <returns>The `System.Linq.Expressions.BinaryExpression` that results from calling the appropriate factory method.</returns>
  public static BinaryExpression MakeBinary(ExpressionType binaryType, Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression`, given the left operand, right operand and implementing method, by calling the appropriate factory method.</summary>
  /// <param name="binaryType">The `System.Linq.Expressions.ExpressionType` that specifies the type of binary operation.</param>
  /// <param name="left">An `System.Linq.Expressions.Expression` that represents the left operand.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` that represents the right operand.</param>
  /// <param name="liftToNull">`true` to set `System.Linq.Expressions.BinaryExpression.IsLiftedToNull` to `true`; `false` to set `System.Linq.Expressions.BinaryExpression.IsLiftedToNull` to `false`.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` that specifies the implementing method.</param>
  /// <exception cref="T:System.ArgumentException">`binaryType` does not correspond to a binary expression node.</exception>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <returns>The `System.Linq.Expressions.BinaryExpression` that results from calling the appropriate factory method.</returns>
  public static BinaryExpression MakeBinary(ExpressionType binaryType, Expression left, Expression right, bool liftToNull, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression`, given the left operand, right operand, implementing method and type conversion function, by calling the appropriate factory method.</summary>
  /// <param name="binaryType">The `System.Linq.Expressions.ExpressionType` that specifies the type of binary operation.</param>
  /// <param name="left">An `System.Linq.Expressions.Expression` that represents the left operand.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` that represents the right operand.</param>
  /// <param name="liftToNull">`true` to set `System.Linq.Expressions.BinaryExpression.IsLiftedToNull` to `true`; `false` to set `System.Linq.Expressions.BinaryExpression.IsLiftedToNull` to `false`.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` that specifies the implementing method.</param>
  /// <param name="conversion">A `System.Linq.Expressions.LambdaExpression` that represents a type conversion function. This parameter is used only if `binaryType` is `System.Linq.Expressions.ExpressionType.Coalesce` or compound assignment.</param>
  /// <exception cref="T:System.ArgumentException">`binaryType` does not correspond to a binary expression node.</exception>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <returns>The `System.Linq.Expressions.BinaryExpression` that results from calling the appropriate factory method.</returns>
  public static BinaryExpression MakeBinary(ExpressionType binaryType, Expression left, Expression right, bool liftToNull, MethodInfo method, LambdaExpression conversion);

  /// <summary>Creates a `System.Linq.Expressions.CatchBlock` representing a catch statement with the specified elements.</summary>
  /// <param name="type">The `System.Linq.Expressions.Expression.Type` of `System.Exception` this `System.Linq.Expressions.CatchBlock` will handle.</param>
  /// <param name="variable">A `System.Linq.Expressions.ParameterExpression` representing a reference to the `System.Exception` object caught by this handler.</param>
  /// <param name="body">The body of the catch statement.</param>
  /// <param name="filter">The body of the `System.Exception` filter.</param>
  /// <returns>The created `System.Linq.Expressions.CatchBlock`.</returns>
  public static CatchBlock MakeCatchBlock(Type type, ParameterExpression variable, Expression body, Expression filter);

  /// <summary>Creates a `System.Linq.Expressions.DynamicExpression` that represents a dynamic operation bound by the provided `System.Runtime.CompilerServices.CallSiteBinder`.</summary>
  /// <param name="delegateType">The type of the delegate used by the `System.Runtime.CompilerServices.CallSite`.</param>
  /// <param name="binder">The runtime binder for the dynamic operation.</param>
  /// <param name="arguments">The arguments to the dynamic operation.</param>
  /// <returns>A `System.Linq.Expressions.DynamicExpression` that has `System.Linq.Expressions.Expression.NodeType` equal to `System.Linq.Expressions.ExpressionType.Dynamic` and has the `System.Linq.Expressions.DynamicExpression.DelegateType`, `System.Linq.Expressions.DynamicExpression.Binder`, and `System.Linq.Expressions.DynamicExpression.Arguments` set to the specified values.</returns>
  public static DynamicExpression MakeDynamic(Type delegateType, CallSiteBinder binder, IEnumerable<Expression> arguments);

  /// <summary>Creates a `System.Linq.Expressions.DynamicExpression` that represents a dynamic operation bound by the provided `System.Runtime.CompilerServices.CallSiteBinder` and one argument.</summary>
  /// <param name="delegateType">The type of the delegate used by the `System.Runtime.CompilerServices.CallSite`.</param>
  /// <param name="binder">The runtime binder for the dynamic operation.</param>
  /// <param name="arg0">The argument to the dynamic operation.</param>
  /// <returns>A `System.Linq.Expressions.DynamicExpression` that has `System.Linq.Expressions.Expression.NodeType` equal to `System.Linq.Expressions.ExpressionType.Dynamic` and has the `System.Linq.Expressions.DynamicExpression.DelegateType`, `System.Linq.Expressions.DynamicExpression.Binder`, and `System.Linq.Expressions.DynamicExpression.Arguments` set to the specified values.</returns>
  public static DynamicExpression MakeDynamic(Type delegateType, CallSiteBinder binder, Expression arg0);

  /// <summary>Creates a `System.Linq.Expressions.DynamicExpression` that represents a dynamic operation bound by the provided `System.Runtime.CompilerServices.CallSiteBinder` and two arguments.</summary>
  /// <param name="delegateType">The type of the delegate used by the `System.Runtime.CompilerServices.CallSite`.</param>
  /// <param name="binder">The runtime binder for the dynamic operation.</param>
  /// <param name="arg0">The first argument to the dynamic operation.</param>
  /// <param name="arg1">The second argument to the dynamic operation.</param>
  /// <returns>A `System.Linq.Expressions.DynamicExpression` that has `System.Linq.Expressions.Expression.NodeType` equal to `System.Linq.Expressions.ExpressionType.Dynamic` and has the `System.Linq.Expressions.DynamicExpression.DelegateType`, `System.Linq.Expressions.DynamicExpression.Binder`, and `System.Linq.Expressions.DynamicExpression.Arguments` set to the specified values.</returns>
  public static DynamicExpression MakeDynamic(Type delegateType, CallSiteBinder binder, Expression arg0, Expression arg1);

  /// <summary>Creates a `System.Linq.Expressions.DynamicExpression` that represents a dynamic operation bound by the provided `System.Runtime.CompilerServices.CallSiteBinder` and three arguments.</summary>
  /// <param name="delegateType">The type of the delegate used by the `System.Runtime.CompilerServices.CallSite`.</param>
  /// <param name="binder">The runtime binder for the dynamic operation.</param>
  /// <param name="arg0">The first argument to the dynamic operation.</param>
  /// <param name="arg1">The second argument to the dynamic operation.</param>
  /// <param name="arg2">The third argument to the dynamic operation.</param>
  /// <returns>A `System.Linq.Expressions.DynamicExpression` that has `System.Linq.Expressions.Expression.NodeType` equal to `System.Linq.Expressions.ExpressionType.Dynamic` and has the `System.Linq.Expressions.DynamicExpression.DelegateType`, `System.Linq.Expressions.DynamicExpression.Binder`, and `System.Linq.Expressions.DynamicExpression.Arguments` set to the specified values.</returns>
  public static DynamicExpression MakeDynamic(Type delegateType, CallSiteBinder binder, Expression arg0, Expression arg1, Expression arg2);

  /// <summary>Creates a `System.Linq.Expressions.DynamicExpression` that represents a dynamic operation bound by the provided `System.Runtime.CompilerServices.CallSiteBinder` and four arguments.</summary>
  /// <param name="delegateType">The type of the delegate used by the `System.Runtime.CompilerServices.CallSite`.</param>
  /// <param name="binder">The runtime binder for the dynamic operation.</param>
  /// <param name="arg0">The first argument to the dynamic operation.</param>
  /// <param name="arg1">The second argument to the dynamic operation.</param>
  /// <param name="arg2">The third argument to the dynamic operation.</param>
  /// <param name="arg3">The fourth argument to the dynamic operation.</param>
  /// <returns>A `System.Linq.Expressions.DynamicExpression` that has `System.Linq.Expressions.Expression.NodeType` equal to `System.Linq.Expressions.ExpressionType.Dynamic` and has the `System.Linq.Expressions.DynamicExpression.DelegateType`, `System.Linq.Expressions.DynamicExpression.Binder`, and `System.Linq.Expressions.DynamicExpression.Arguments` set to the specified values.</returns>
  public static DynamicExpression MakeDynamic(Type delegateType, CallSiteBinder binder, Expression arg0, Expression arg1, Expression arg2, Expression arg3);

  /// <summary>Creates a `System.Linq.Expressions.DynamicExpression` that represents a dynamic operation bound by the provided `System.Runtime.CompilerServices.CallSiteBinder`.</summary>
  /// <param name="delegateType">The type of the delegate used by the `System.Runtime.CompilerServices.CallSite`.</param>
  /// <param name="binder">The runtime binder for the dynamic operation.</param>
  /// <param name="arguments">The arguments to the dynamic operation.</param>
  /// <returns>A `System.Linq.Expressions.DynamicExpression` that has `System.Linq.Expressions.Expression.NodeType` equal to `System.Linq.Expressions.ExpressionType.Dynamic` and has the `System.Linq.Expressions.DynamicExpression.DelegateType`, `System.Linq.Expressions.DynamicExpression.Binder`, and `System.Linq.Expressions.DynamicExpression.Arguments` set to the specified values.</returns>
  public static DynamicExpression MakeDynamic(Type delegateType, CallSiteBinder binder, params Expression[] arguments);

  /// <summary>Creates a `System.Linq.Expressions.GotoExpression` representing a jump of the specified `System.Linq.Expressions.GotoExpressionKind`. The value passed to the label upon jumping can also be specified.</summary>
  /// <param name="kind">The `System.Linq.Expressions.GotoExpressionKind` of the `System.Linq.Expressions.GotoExpression`.</param>
  /// <param name="target">The `System.Linq.Expressions.LabelTarget` that the `System.Linq.Expressions.GotoExpression` will jump to.</param>
  /// <param name="value">The value that will be passed to the associated label upon jumping.</param>
  /// <param name="type">An `System.Type` to set the `System.Linq.Expressions.Expression.Type` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.GotoExpression` with `System.Linq.Expressions.GotoExpression.Kind` equal to `kind`, the `System.Linq.Expressions.GotoExpression.Target` property set to `target`, the `System.Linq.Expressions.Expression.Type` property set to `type`, and `value` to be passed to the target label upon jumping.</returns>
  public static GotoExpression MakeGoto(GotoExpressionKind kind, LabelTarget target, Expression value, Type type);

  /// <summary>Creates an `System.Linq.Expressions.IndexExpression` that represents accessing an indexed property in an object.</summary>
  /// <param name="instance">The object to which the property belongs. It should be null if the property is `static` (`shared` in Visual Basic).</param>
  /// <param name="indexer">An `System.Linq.Expressions.Expression` representing the property to index.</param>
  /// <param name="arguments">An `IEnumerable&lt;Expression&gt;` (`IEnumerable (Of Expression)` in Visual Basic) that contains the arguments that will be used to index the property.</param>
  /// <returns>The created `System.Linq.Expressions.IndexExpression`.</returns>
  public static IndexExpression MakeIndex(Expression instance, PropertyInfo indexer, IEnumerable<Expression> arguments);

  /// <summary>Creates a `System.Linq.Expressions.MemberExpression` that represents accessing either a field or a property.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` that represents the object that the member belongs to. This can be null for static members.</param>
  /// <param name="member">The `System.Reflection.MemberInfo` that describes the field or property to be accessed.</param>
  /// <exception cref="T:System.ArgumentNullException">`member` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`member` does not represent a field or property.</exception>
  /// <returns>The `System.Linq.Expressions.MemberExpression` that results from calling the appropriate factory method.</returns>
  public static MemberExpression MakeMemberAccess(Expression expression, MemberInfo member);

  /// <summary>Creates a `System.Linq.Expressions.TryExpression` representing a try block with the specified elements.</summary>
  /// <param name="type">The result type of the try expression. If null, body and all handlers must have identical type.</param>
  /// <param name="body">The body of the try block.</param>
  /// <param name="finally">The body of the finally block. Pass null if the try block has no finally block associated with it.</param>
  /// <param name="fault">The body of the fault block. Pass null if the try block has no fault block associated with it.</param>
  /// <param name="handlers">A collection of `System.Linq.Expressions.CatchBlock`s representing the catch statements to be associated with the try block.</param>
  /// <returns>The created `System.Linq.Expressions.TryExpression`.</returns>
  public static TryExpression MakeTry(Type type, Expression body, Expression finally, Expression fault, IEnumerable<CatchBlock> handlers);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression`, given an operand, by calling the appropriate factory method.</summary>
  /// <param name="unaryType">The `System.Linq.Expressions.ExpressionType` that specifies the type of unary operation.</param>
  /// <param name="operand">An `System.Linq.Expressions.Expression` that represents the operand.</param>
  /// <param name="type">The `System.Type` that specifies the type to be converted to (pass `null` if not applicable).</param>
  /// <exception cref="T:System.ArgumentNullException">`operand` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`unaryType` does not correspond to a unary expression node.</exception>
  /// <returns>The `System.Linq.Expressions.UnaryExpression` that results from calling the appropriate factory method.</returns>
  public static UnaryExpression MakeUnary(ExpressionType unaryType, Expression operand, Type type);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression`, given an operand and implementing method, by calling the appropriate factory method.</summary>
  /// <param name="unaryType">The `System.Linq.Expressions.ExpressionType` that specifies the type of unary operation.</param>
  /// <param name="operand">An `System.Linq.Expressions.Expression` that represents the operand.</param>
  /// <param name="type">The `System.Type` that specifies the type to be converted to (pass `null` if not applicable).</param>
  /// <param name="method">The `System.Reflection.MethodInfo` that represents the implementing method.</param>
  /// <exception cref="T:System.ArgumentNullException">`operand` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`unaryType` does not correspond to a unary expression node.</exception>
  /// <returns>The `System.Linq.Expressions.UnaryExpression` that results from calling the appropriate factory method.</returns>
  public static UnaryExpression MakeUnary(ExpressionType unaryType, Expression operand, Type type, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.MemberMemberBinding` that represents the recursive initialization of members of a field or property.</summary>
  /// <param name="member">The `System.Reflection.MemberInfo` to set the `System.Linq.Expressions.MemberBinding.Member` property equal to.</param>
  /// <param name="bindings">An `System.Collections.Generic.IEnumerable` that contains `System.Linq.Expressions.MemberBinding` objects to use to populate the `System.Linq.Expressions.MemberMemberBinding.Bindings` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`member` or `bindings` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`member` does not represent a field or property. -or- The `System.Linq.Expressions.MemberBinding.Member` property of an element of `bindings` does not represent a member of the type of the field or property that `member` represents.</exception>
  /// <returns>A `System.Linq.Expressions.MemberMemberBinding` that has the `System.Linq.Expressions.MemberBinding.BindingType` property equal to `System.Linq.Expressions.MemberBindingType.MemberBinding` and the `System.Linq.Expressions.MemberBinding.Member` and `System.Linq.Expressions.MemberMemberBinding.Bindings` properties set to the specified values.</returns>
  public static MemberMemberBinding MemberBind(MemberInfo member, IEnumerable<MemberBinding> bindings);

  /// <summary>Creates a `System.Linq.Expressions.MemberMemberBinding` that represents the recursive initialization of members of a field or property.</summary>
  /// <param name="member">The `System.Reflection.MemberInfo` to set the `System.Linq.Expressions.MemberBinding.Member` property equal to.</param>
  /// <param name="bindings">An array of `System.Linq.Expressions.MemberBinding` objects to use to populate the `System.Linq.Expressions.MemberMemberBinding.Bindings` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`member` or `bindings` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`member` does not represent a field or property. -or- The `System.Linq.Expressions.MemberBinding.Member` property of an element of `bindings` does not represent a member of the type of the field or property that `member` represents.</exception>
  /// <returns>A `System.Linq.Expressions.MemberMemberBinding` that has the `System.Linq.Expressions.MemberBinding.BindingType` property equal to `System.Linq.Expressions.MemberBindingType.MemberBinding` and the `System.Linq.Expressions.MemberBinding.Member` and `System.Linq.Expressions.MemberMemberBinding.Bindings` properties set to the specified values.</returns>
  public static MemberMemberBinding MemberBind(MemberInfo member, params MemberBinding[] bindings);

  /// <summary>Creates a `System.Linq.Expressions.MemberMemberBinding` that represents the recursive initialization of members of a member that is accessed by using a property accessor method.</summary>
  /// <param name="propertyAccessor">The `System.Reflection.MethodInfo` that represents a property accessor method.</param>
  /// <param name="bindings">An `System.Collections.Generic.IEnumerable` that contains `System.Linq.Expressions.MemberBinding` objects to use to populate the `System.Linq.Expressions.MemberMemberBinding.Bindings` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`propertyAccessor` or `bindings` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`propertyAccessor` does not represent a property accessor method. -or- The `System.Linq.Expressions.MemberBinding.Member` property of an element of `bindings` does not represent a member of the type of the property accessed by the method that `propertyAccessor` represents.</exception>
  /// <returns>A `System.Linq.Expressions.MemberMemberBinding` that has the `System.Linq.Expressions.MemberBinding.BindingType` property equal to `System.Linq.Expressions.MemberBindingType.MemberBinding`, the `System.Linq.Expressions.MemberBinding.Member` property set to the `System.Reflection.PropertyInfo` that represents the property accessed in `propertyAccessor`, and `System.Linq.Expressions.MemberMemberBinding.Bindings` properties set to the specified values.</returns>
  public static MemberMemberBinding MemberBind(MethodInfo propertyAccessor, IEnumerable<MemberBinding> bindings);

  /// <summary>Creates a `System.Linq.Expressions.MemberMemberBinding` that represents the recursive initialization of members of a member that is accessed by using a property accessor method.</summary>
  /// <param name="propertyAccessor">The `System.Reflection.MethodInfo` that represents a property accessor method.</param>
  /// <param name="bindings">An array of `System.Linq.Expressions.MemberBinding` objects to use to populate the `System.Linq.Expressions.MemberMemberBinding.Bindings` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`propertyAccessor` or `bindings` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`propertyAccessor` does not represent a property accessor method. -or- The `System.Linq.Expressions.MemberBinding.Member` property of an element of `bindings` does not represent a member of the type of the property accessed by the method that `propertyAccessor` represents.</exception>
  /// <returns>A `System.Linq.Expressions.MemberMemberBinding` that has the `System.Linq.Expressions.MemberBinding.BindingType` property equal to `System.Linq.Expressions.MemberBindingType.MemberBinding`, the `System.Linq.Expressions.MemberBinding.Member` property set to the `System.Reflection.PropertyInfo` that represents the property accessed in `propertyAccessor`, and `System.Linq.Expressions.MemberMemberBinding.Bindings` properties set to the specified values.</returns>
  public static MemberMemberBinding MemberBind(MethodInfo propertyAccessor, params MemberBinding[] bindings);

  /// <summary>Represents an expression that creates a new object and initializes a property of the object.</summary>
  /// <param name="newExpression">A `System.Linq.Expressions.NewExpression` to set the `System.Linq.Expressions.MemberInitExpression.NewExpression` property equal to.</param>
  /// <param name="bindings">An `System.Collections.Generic.IEnumerable` that contains `System.Linq.Expressions.MemberBinding` objects to use to populate the `System.Linq.Expressions.MemberInitExpression.Bindings` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`newExpression` or `bindings` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `System.Linq.Expressions.MemberBinding.Member` property of an element of `bindings` does not represent a member of the type that `newExpression`.Type represents.</exception>
  /// <returns>A `System.Linq.Expressions.MemberInitExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.MemberInit` and the `System.Linq.Expressions.MemberInitExpression.NewExpression` and `System.Linq.Expressions.MemberInitExpression.Bindings` properties set to the specified values.</returns>
  public static MemberInitExpression MemberInit(NewExpression newExpression, IEnumerable<MemberBinding> bindings);

  /// <summary>Creates a `System.Linq.Expressions.MemberInitExpression`.</summary>
  /// <param name="newExpression">A `System.Linq.Expressions.NewExpression` to set the `System.Linq.Expressions.MemberInitExpression.NewExpression` property equal to.</param>
  /// <param name="bindings">An array of `System.Linq.Expressions.MemberBinding` objects to use to populate the `System.Linq.Expressions.MemberInitExpression.Bindings` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`newExpression` or `bindings` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `System.Linq.Expressions.MemberBinding.Member` property of an element of `bindings` does not represent a member of the type that `newExpression`.Type represents.</exception>
  /// <returns>A `System.Linq.Expressions.MemberInitExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.MemberInit` and the `System.Linq.Expressions.MemberInitExpression.NewExpression` and `System.Linq.Expressions.MemberInitExpression.Bindings` properties set to the specified values.</returns>
  public static MemberInitExpression MemberInit(NewExpression newExpression, params MemberBinding[] bindings);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents an arithmetic remainder operation.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The modulus operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Modulo` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression Modulo(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents an arithmetic remainder operation.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`method` is not `null` and the method it represents returns `void`, is not `static` (`Shared` in Visual Basic), or does not take exactly two arguments.</exception>
  /// <exception cref="T:System.InvalidOperationException">`method` is `null` and the modulus operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Modulo` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression Modulo(Expression left, Expression right, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a remainder assignment operation.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.ModuloAssign` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression ModuloAssign(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a remainder assignment operation.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.ModuloAssign` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression ModuloAssign(Expression left, Expression right, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a remainder assignment operation.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <param name="conversion">A `System.Linq.Expressions.LambdaExpression` to set the `System.Linq.Expressions.BinaryExpression.Conversion` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.ModuloAssign` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, `System.Linq.Expressions.BinaryExpression.Method`, and `System.Linq.Expressions.BinaryExpression.Conversion` properties set to the specified values.</returns>
  public static BinaryExpression ModuloAssign(Expression left, Expression right, MethodInfo method, LambdaExpression conversion);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents an arithmetic multiplication operation that does not have overflow checking.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The multiplication operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Multiply` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression Multiply(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents an arithmetic multiplication operation that does not have overflow checking.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`method` is not `null` and the method it represents returns `void`, is not `static` (`Shared` in Visual Basic), or does not take exactly two arguments.</exception>
  /// <exception cref="T:System.InvalidOperationException">`method` is `null` and the multiplication operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Multiply` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression Multiply(Expression left, Expression right, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a multiplication assignment operation that does not have overflow checking.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.MultiplyAssign` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression MultiplyAssign(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a multiplication assignment operation that does not have overflow checking.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.MultiplyAssign` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression MultiplyAssign(Expression left, Expression right, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a multiplication assignment operation that does not have overflow checking.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <param name="conversion">A `System.Linq.Expressions.LambdaExpression` to set the `System.Linq.Expressions.BinaryExpression.Conversion` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.MultiplyAssign` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, `System.Linq.Expressions.BinaryExpression.Method`, and `System.Linq.Expressions.BinaryExpression.Conversion` properties set to the specified values.</returns>
  public static BinaryExpression MultiplyAssign(Expression left, Expression right, MethodInfo method, LambdaExpression conversion);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a multiplication assignment operation that has overflow checking.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.MultiplyAssignChecked` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression MultiplyAssignChecked(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a multiplication assignment operation that has overflow checking.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.MultiplyAssignChecked` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression MultiplyAssignChecked(Expression left, Expression right, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a multiplication assignment operation that has overflow checking.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <param name="conversion">A `System.Linq.Expressions.LambdaExpression` to set the `System.Linq.Expressions.BinaryExpression.Conversion` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.MultiplyAssignChecked` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, `System.Linq.Expressions.BinaryExpression.Method`, and `System.Linq.Expressions.BinaryExpression.Conversion` properties set to the specified values.</returns>
  public static BinaryExpression MultiplyAssignChecked(Expression left, Expression right, MethodInfo method, LambdaExpression conversion);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents an arithmetic multiplication operation that has overflow checking.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The multiplication operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.MultiplyChecked` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression MultiplyChecked(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents an arithmetic multiplication operation that has overflow checking.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`method` is not `null` and the method it represents returns `void`, is not `static` (`Shared` in Visual Basic), or does not take exactly two arguments.</exception>
  /// <exception cref="T:System.InvalidOperationException">`method` is `null` and the multiplication operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.MultiplyChecked` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression MultiplyChecked(Expression left, Expression right, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that represents an arithmetic negation operation.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.UnaryExpression.Operand` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`expression` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The unary minus operator is not defined for `expression`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Negate` and the `System.Linq.Expressions.UnaryExpression.Operand` property set to the specified value.</returns>
  public static UnaryExpression Negate(Expression expression);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that represents an arithmetic negation operation.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.UnaryExpression.Operand` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.UnaryExpression.Method` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`expression` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`method` is not `null` and the method it represents returns `void`, is not `static` (`Shared` in Visual Basic), or does not take exactly one argument.</exception>
  /// <exception cref="T:System.InvalidOperationException">`method` is `null` and the unary minus operator is not defined for `expression`.Type. -or- `expression`.Type (or its corresponding non-nullable type if it is a nullable value type) is not assignable to the argument type of the method represented by `method`.</exception>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Negate` and the `System.Linq.Expressions.UnaryExpression.Operand` and `System.Linq.Expressions.UnaryExpression.Method` properties set to the specified values.</returns>
  public static UnaryExpression Negate(Expression expression, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that represents an arithmetic negation operation that has overflow checking.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.UnaryExpression.Operand` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`expression` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The unary minus operator is not defined for `expression`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.NegateChecked` and the `System.Linq.Expressions.UnaryExpression.Operand` property set to the specified value.</returns>
  public static UnaryExpression NegateChecked(Expression expression);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that represents an arithmetic negation operation that has overflow checking. The implementing method can be specified.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.UnaryExpression.Operand` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.UnaryExpression.Method` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`expression` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`method` is not `null` and the method it represents returns `void`, is not `static` (`Shared` in Visual Basic), or does not take exactly one argument.</exception>
  /// <exception cref="T:System.InvalidOperationException">`method` is `null` and the unary minus operator is not defined for `expression`.Type. -or- `expression`.Type (or its corresponding non-nullable type if it is a nullable value type) is not assignable to the argument type of the method represented by `method`.</exception>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.NegateChecked` and the `System.Linq.Expressions.UnaryExpression.Operand` and `System.Linq.Expressions.UnaryExpression.Method` properties set to the specified values.</returns>
  public static UnaryExpression NegateChecked(Expression expression, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.NewExpression` that represents calling the specified constructor that takes no arguments.</summary>
  /// <param name="constructor">The `System.Reflection.ConstructorInfo` to set the `System.Linq.Expressions.NewExpression.Constructor` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`constructor` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The constructor that `constructor` represents has at least one parameter.</exception>
  /// <returns>A `System.Linq.Expressions.NewExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.New` and the `System.Linq.Expressions.NewExpression.Constructor` property set to the specified value.</returns>
  public static NewExpression New(ConstructorInfo constructor);

  /// <summary>Creates a `System.Linq.Expressions.NewExpression` that represents calling the specified constructor with the specified arguments.</summary>
  /// <param name="constructor">The `System.Reflection.ConstructorInfo` to set the `System.Linq.Expressions.NewExpression.Constructor` property equal to.</param>
  /// <param name="arguments">An `System.Collections.Generic.IEnumerable` that contains `System.Linq.Expressions.Expression` objects to use to populate the `System.Linq.Expressions.NewExpression.Arguments` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`constructor` is `null`. -or- An element of `arguments` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `arguments` parameter does not contain the same number of elements as the number of parameters for the constructor that `constructor` represents. -or- The `System.Linq.Expressions.Expression.Type` property of an element of `arguments` is not assignable to the type of the corresponding parameter of the constructor that `constructor` represents.</exception>
  /// <returns>A `System.Linq.Expressions.NewExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.New` and the `System.Linq.Expressions.NewExpression.Constructor` and `System.Linq.Expressions.NewExpression.Arguments` properties set to the specified values.</returns>
  public static NewExpression New(ConstructorInfo constructor, IEnumerable<Expression> arguments);

  /// <summary>Creates a `System.Linq.Expressions.NewExpression` that represents calling the specified constructor with the specified arguments. The members that access the constructor initialized fields are specified.</summary>
  /// <param name="constructor">The `System.Reflection.ConstructorInfo` to set the `System.Linq.Expressions.NewExpression.Constructor` property equal to.</param>
  /// <param name="arguments">An `System.Collections.Generic.IEnumerable` that contains `System.Linq.Expressions.Expression` objects to use to populate the `System.Linq.Expressions.NewExpression.Arguments` collection.</param>
  /// <param name="members">An `System.Collections.Generic.IEnumerable` that contains `System.Reflection.MemberInfo` objects to use to populate the `System.Linq.Expressions.NewExpression.Members` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`constructor` is `null`. -or- An element of `arguments` is `null`. -or- An element of `members` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `arguments` parameter does not contain the same number of elements as the number of parameters for the constructor that `constructor` represents. -or- The `System.Linq.Expressions.Expression.Type` property of an element of `arguments` is not assignable to the type of the corresponding parameter of the constructor that `constructor` represents. -or- The `members` parameter does not have the same number of elements as `arguments`. -or- An element of `arguments` has a `System.Linq.Expressions.Expression.Type` property that represents a type that is not assignable to the type of the member that is represented by the corresponding element of `members`.</exception>
  /// <returns>A `System.Linq.Expressions.NewExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.New` and the `System.Linq.Expressions.NewExpression.Constructor`, `System.Linq.Expressions.NewExpression.Arguments` and `System.Linq.Expressions.NewExpression.Members` properties set to the specified values.</returns>
  public static NewExpression New(ConstructorInfo constructor, IEnumerable<Expression> arguments, IEnumerable<MemberInfo> members);

  /// <summary>Creates a `System.Linq.Expressions.NewExpression` that represents calling the specified constructor with the specified arguments. The members that access the constructor initialized fields are specified as an array.</summary>
  /// <param name="constructor">The `System.Reflection.ConstructorInfo` to set the `System.Linq.Expressions.NewExpression.Constructor` property equal to.</param>
  /// <param name="arguments">An `System.Collections.Generic.IEnumerable` that contains `System.Linq.Expressions.Expression` objects to use to populate the `System.Linq.Expressions.NewExpression.Arguments` collection.</param>
  /// <param name="members">An array of `System.Reflection.MemberInfo` objects to use to populate the `System.Linq.Expressions.NewExpression.Members` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`constructor` is `null`. -or- An element of `arguments` is `null`. -or- An element of `members` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `arguments` parameter does not contain the same number of elements as the number of parameters for the constructor that `constructor` represents. -or- The `System.Linq.Expressions.Expression.Type` property of an element of `arguments` is not assignable to the type of the corresponding parameter of the constructor that `constructor` represents. -or- The `members` parameter does not have the same number of elements as `arguments`. -or- An element of `arguments` has a `System.Linq.Expressions.Expression.Type` property that represents a type that is not assignable to the type of the member that is represented by the corresponding element of `members`.</exception>
  /// <returns>A `System.Linq.Expressions.NewExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.New` and the `System.Linq.Expressions.NewExpression.Constructor`, `System.Linq.Expressions.NewExpression.Arguments` and `System.Linq.Expressions.NewExpression.Members` properties set to the specified values.</returns>
  public static NewExpression New(ConstructorInfo constructor, IEnumerable<Expression> arguments, params MemberInfo[] members);

  /// <summary>Creates a `System.Linq.Expressions.NewExpression` that represents calling the specified constructor with the specified arguments.</summary>
  /// <param name="constructor">The `System.Reflection.ConstructorInfo` to set the `System.Linq.Expressions.NewExpression.Constructor` property equal to.</param>
  /// <param name="arguments">An array of `System.Linq.Expressions.Expression` objects to use to populate the `System.Linq.Expressions.NewExpression.Arguments` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`constructor` is `null`. -or- An element of `arguments` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The length of `arguments` does match the number of parameters for the constructor that `constructor` represents. -or- The `System.Linq.Expressions.Expression.Type` property of an element of `arguments` is not assignable to the type of the corresponding parameter of the constructor that `constructor` represents.</exception>
  /// <returns>A `System.Linq.Expressions.NewExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.New` and the `System.Linq.Expressions.NewExpression.Constructor` and `System.Linq.Expressions.NewExpression.Arguments` properties set to the specified values.</returns>
  public static NewExpression New(ConstructorInfo constructor, params Expression[] arguments);

  /// <summary>Creates a `System.Linq.Expressions.NewExpression` that represents calling the parameterless constructor of the specified type.</summary>
  /// <param name="type">A `System.Type` that has a constructor that takes no arguments.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The type that `type` represents does not have a constructor without parameters.</exception>
  /// <returns>A `System.Linq.Expressions.NewExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.New` and the `System.Linq.Expressions.NewExpression.Constructor` property set to the `System.Reflection.ConstructorInfo` that represents the constructor without parameters for the specified type.</returns>
  public static NewExpression New(Type type);

  /// <summary>Creates a `System.Linq.Expressions.NewArrayExpression` that represents creating an array that has a specified rank.</summary>
  /// <param name="type">A `System.Type` that represents the element type of the array.</param>
  /// <param name="bounds">An `System.Collections.Generic.IEnumerable` that contains `System.Linq.Expressions.Expression` objects to use to populate the `System.Linq.Expressions.NewArrayExpression.Expressions` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` or `bounds` is `null`. -or- An element of `bounds` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `System.Linq.Expressions.Expression.Type` property of an element of `bounds` does not represent an integral type.</exception>
  /// <returns>A `System.Linq.Expressions.NewArrayExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.NewArrayBounds` and the `System.Linq.Expressions.NewArrayExpression.Expressions` property set to the specified value.</returns>
  public static NewArrayExpression NewArrayBounds(Type type, IEnumerable<Expression> bounds);

  /// <summary>Creates a `System.Linq.Expressions.NewArrayExpression` that represents creating an array that has a specified rank.</summary>
  /// <param name="type">A `System.Type` that represents the element type of the array.</param>
  /// <param name="bounds">An array of `System.Linq.Expressions.Expression` objects to use to populate the `System.Linq.Expressions.NewArrayExpression.Expressions` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` or `bounds` is `null`. -or- An element of `bounds` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `System.Linq.Expressions.Expression.Type` property of an element of `bounds` does not represent an integral type.</exception>
  /// <returns>A `System.Linq.Expressions.NewArrayExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.NewArrayBounds` and the `System.Linq.Expressions.NewArrayExpression.Expressions` property set to the specified value.</returns>
  public static NewArrayExpression NewArrayBounds(Type type, params Expression[] bounds);

  /// <summary>Creates a `System.Linq.Expressions.NewArrayExpression` that represents creating a one-dimensional array and initializing it from a list of elements.</summary>
  /// <param name="type">A `System.Type` that represents the element type of the array.</param>
  /// <param name="initializers">An `System.Collections.Generic.IEnumerable` that contains `System.Linq.Expressions.Expression` objects to use to populate the `System.Linq.Expressions.NewArrayExpression.Expressions` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` or `initializers` is `null`. -or- An element of `initializers` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Linq.Expressions.Expression.Type` property of an element of `initializers` represents a type that is not assignable to the type that `type` represents.</exception>
  /// <returns>A `System.Linq.Expressions.NewArrayExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.NewArrayInit` and the `System.Linq.Expressions.NewArrayExpression.Expressions` property set to the specified value.</returns>
  public static NewArrayExpression NewArrayInit(Type type, IEnumerable<Expression> initializers);

  /// <summary>Creates a `System.Linq.Expressions.NewArrayExpression` that represents creating a one-dimensional array and initializing it from a list of elements.</summary>
  /// <param name="type">A `System.Type` that represents the element type of the array.</param>
  /// <param name="initializers">An array of `System.Linq.Expressions.Expression` objects to use to populate the `System.Linq.Expressions.NewArrayExpression.Expressions` collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` or `initializers` is `null`. -or- An element of `initializers` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Linq.Expressions.Expression.Type` property of an element of `initializers` represents a type that is not assignable to the type `type`.</exception>
  /// <returns>A `System.Linq.Expressions.NewArrayExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.NewArrayInit` and the `System.Linq.Expressions.NewArrayExpression.Expressions` property set to the specified value.</returns>
  public static NewArrayExpression NewArrayInit(Type type, params Expression[] initializers);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that represents a bitwise complement operation.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.UnaryExpression.Operand` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`expression` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The unary not operator is not defined for `expression`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Not` and the `System.Linq.Expressions.UnaryExpression.Operand` property set to the specified value.</returns>
  public static UnaryExpression Not(Expression expression);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that represents a bitwise complement operation. The implementing method can be specified.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.UnaryExpression.Operand` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.UnaryExpression.Method` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`expression` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`method` is not `null` and the method it represents returns `void`, is not `static` (`Shared` in Visual Basic), or does not take exactly one argument.</exception>
  /// <exception cref="T:System.InvalidOperationException">`method` is `null` and the unary not operator is not defined for `expression`.Type. -or- `expression`.Type (or its corresponding non-nullable type if it is a nullable value type) is not assignable to the argument type of the method represented by `method`.</exception>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Not` and the `System.Linq.Expressions.UnaryExpression.Operand` and `System.Linq.Expressions.UnaryExpression.Method` properties set to the specified values.</returns>
  public static UnaryExpression Not(Expression expression, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents an inequality comparison.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The inequality operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.NotEqual` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression NotEqual(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents an inequality comparison.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="liftToNull">`true` to set `System.Linq.Expressions.BinaryExpression.IsLiftedToNull` to `true`; `false` to set `System.Linq.Expressions.BinaryExpression.IsLiftedToNull` to `false`.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`method` is not `null` and the method it represents returns `void`, is not `static` (`Shared` in Visual Basic), or does not take exactly two arguments.</exception>
  /// <exception cref="T:System.InvalidOperationException">`method` is `null` and the inequality operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.NotEqual` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, `System.Linq.Expressions.BinaryExpression.IsLiftedToNull`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression NotEqual(Expression left, Expression right, bool liftToNull, MethodInfo method);

  /// <summary>Returns the expression representing the ones complement.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression`.</param>
  /// <returns>An instance of `System.Linq.Expressions.UnaryExpression`.</returns>
  public static UnaryExpression OnesComplement(Expression expression);

  /// <summary>Returns the expression representing the ones complement.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression`.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` that represents the implementing method.</param>
  /// <returns>An instance of `System.Linq.Expressions.UnaryExpression`.</returns>
  public static UnaryExpression OnesComplement(Expression expression, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a bitwise `OR` operation.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The bitwise `OR` operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Or` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression Or(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a bitwise `OR` operation.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`method` is not `null` and the method it represents returns `void`, is not `static` (`Shared` in Visual Basic), or does not take exactly two arguments.</exception>
  /// <exception cref="T:System.InvalidOperationException">`method` is `null` and the bitwise `OR` operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Or` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression Or(Expression left, Expression right, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a bitwise OR assignment operation.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.OrAssign` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression OrAssign(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a bitwise OR assignment operation.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.OrAssign` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression OrAssign(Expression left, Expression right, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a bitwise OR assignment operation.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <param name="conversion">A `System.Linq.Expressions.LambdaExpression` to set the `System.Linq.Expressions.BinaryExpression.Conversion` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.OrAssign` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, `System.Linq.Expressions.BinaryExpression.Method`, and `System.Linq.Expressions.BinaryExpression.Conversion` properties set to the specified values.</returns>
  public static BinaryExpression OrAssign(Expression left, Expression right, MethodInfo method, LambdaExpression conversion);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a conditional `OR` operation that evaluates the second operand only if the first operand evaluates to `false`.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The bitwise `OR` operator is not defined for `left`.Type and `right`.Type. -or- `left`.Type and `right`.Type are not the same Boolean type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.OrElse` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression OrElse(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a conditional `OR` operation that evaluates the second operand only if the first operand evaluates to `false`.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`method` is not `null` and the method it represents returns `void`, is not `static` (`Shared` in Visual Basic), or does not take exactly two arguments.</exception>
  /// <exception cref="T:System.InvalidOperationException">`method` is `null` and the bitwise `OR` operator is not defined for `left`.Type and `right`.Type. -or- `method` is `null` and `left`.Type and `right`.Type are not the same Boolean type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.OrElse` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression OrElse(Expression left, Expression right, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.ParameterExpression` node that can be used to identify a parameter or a variable in an expression tree.</summary>
  /// <param name="type">The type of the parameter or variable.</param>
  /// <returns>A `System.Linq.Expressions.ParameterExpression` node with the specified name and type.</returns>
  public static ParameterExpression Parameter(Type type);

  /// <summary>Creates a `System.Linq.Expressions.ParameterExpression` node that can be used to identify a parameter or a variable in an expression tree.</summary>
  /// <param name="type">The type of the parameter or variable.</param>
  /// <param name="name">The name of the parameter or variable, used for debugging or printing purpose only.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  /// <returns>A `System.Linq.Expressions.ParameterExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Parameter` and the `System.Linq.Expressions.Expression.Type` and `System.Linq.Expressions.ParameterExpression.Name` properties set to the specified values.</returns>
  public static ParameterExpression Parameter(Type type, string name);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that represents the assignment of the expression followed by a subsequent decrement by 1 of the original expression.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to apply the operations on.</param>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that represents the resultant expression.</returns>
  public static UnaryExpression PostDecrementAssign(Expression expression);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that represents the assignment of the expression followed by a subsequent decrement by 1 of the original expression.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to apply the operations on.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` that represents the implementing method.</param>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that represents the resultant expression.</returns>
  public static UnaryExpression PostDecrementAssign(Expression expression, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that represents the assignment of the expression followed by a subsequent increment by 1 of the original expression.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to apply the operations on.</param>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that represents the resultant expression.</returns>
  public static UnaryExpression PostIncrementAssign(Expression expression);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that represents the assignment of the expression followed by a subsequent increment by 1 of the original expression.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to apply the operations on.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` that represents the implementing method.</param>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that represents the resultant expression.</returns>
  public static UnaryExpression PostIncrementAssign(Expression expression, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents raising a number to a power.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The exponentiation operator is not defined for `left`.Type and `right`.Type. -or- `left`.Type and/or `right`.Type are not `System.Double`.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Power` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression Power(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents raising a number to a power.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`method` is not `null` and the method it represents returns `void`, is not `static` (`Shared` in Visual Basic), or does not take exactly two arguments.</exception>
  /// <exception cref="T:System.InvalidOperationException">`method` is `null` and the exponentiation operator is not defined for `left`.Type and `right`.Type. -or- `method` is `null` and `left`.Type and/or `right`.Type are not `System.Double`.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Power` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression Power(Expression left, Expression right, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents raising an expression to a power and assigning the result back to the expression.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.PowerAssign` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression PowerAssign(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents raising an expression to a power and assigning the result back to the expression.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.PowerAssign` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression PowerAssign(Expression left, Expression right, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents raising an expression to a power and assigning the result back to the expression.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <param name="conversion">A `System.Linq.Expressions.LambdaExpression` to set the `System.Linq.Expressions.BinaryExpression.Conversion` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.PowerAssign` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, `System.Linq.Expressions.BinaryExpression.Method`, and `System.Linq.Expressions.BinaryExpression.Conversion` properties set to the specified values.</returns>
  public static BinaryExpression PowerAssign(Expression left, Expression right, MethodInfo method, LambdaExpression conversion);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that decrements the expression by 1 and assigns the result back to the expression.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to apply the operations on.</param>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that represents the resultant expression.</returns>
  public static UnaryExpression PreDecrementAssign(Expression expression);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that decrements the expression by 1 and assigns the result back to the expression.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to apply the operations on.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` that represents the implementing method.</param>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that represents the resultant expression.</returns>
  public static UnaryExpression PreDecrementAssign(Expression expression, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that increments the expression by 1 and assigns the result back to the expression.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to apply the operations on.</param>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that represents the resultant expression.</returns>
  public static UnaryExpression PreIncrementAssign(Expression expression);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that increments the expression by 1 and assigns the result back to the expression.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to apply the operations on.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` that represents the implementing method.</param>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that represents the resultant expression.</returns>
  public static UnaryExpression PreIncrementAssign(Expression expression, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.MemberExpression` that represents accessing a property by using a property accessor method.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.MemberExpression.Expression` property equal to. This can be null for static properties.</param>
  /// <param name="propertyAccessor">The `System.Reflection.MethodInfo` that represents a property accessor method.</param>
  /// <exception cref="T:System.ArgumentNullException">`propertyAccessor` is `null`. -or- The method that `propertyAccessor` represents is not `static` (`Shared` in Visual Basic) and `expression` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`expression`.Type is not assignable to the declaring type of the method represented by `propertyAccessor`. -or- The method that `propertyAccessor` represents is not a property accessor method.</exception>
  /// <returns>A `System.Linq.Expressions.MemberExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.MemberAccess`, the `System.Linq.Expressions.MemberExpression.Expression` property set to `expression` and the `System.Linq.Expressions.MemberExpression.Member` property set to the `System.Reflection.PropertyInfo` that represents the property accessed in `propertyAccessor`.</returns>
  public static MemberExpression Property(Expression expression, MethodInfo propertyAccessor);

  /// <summary>Creates a `System.Linq.Expressions.MemberExpression` that represents accessing a property.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.MemberExpression.Expression` property equal to. This can be null for static properties.</param>
  /// <param name="property">The `System.Reflection.PropertyInfo` to set the `System.Linq.Expressions.MemberExpression.Member` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`property` is `null`. -or- The property that `property` represents is not `static` (`Shared` in Visual Basic) and `expression` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`expression`.Type is not assignable to the declaring type of the property that `property` represents.</exception>
  /// <returns>A `System.Linq.Expressions.MemberExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.MemberAccess` and the `System.Linq.Expressions.MemberExpression.Expression` and `System.Linq.Expressions.MemberExpression.Member` properties set to the specified values.</returns>
  public static MemberExpression Property(Expression expression, PropertyInfo property);

  /// <summary>Creates an `System.Linq.Expressions.IndexExpression` representing the access to an indexed property.</summary>
  /// <param name="instance">The object to which the property belongs. If the property is static/shared, it must be null.</param>
  /// <param name="indexer">The `System.Reflection.PropertyInfo` that represents the property to index.</param>
  /// <param name="arguments">An `System.Collections.Generic.IEnumerable` of `System.Linq.Expressions.Expression` objects that are used to index the property.</param>
  /// <returns>The created `System.Linq.Expressions.IndexExpression`.</returns>
  public static IndexExpression Property(Expression instance, PropertyInfo indexer, IEnumerable<Expression> arguments);

  /// <summary>Creates an `System.Linq.Expressions.IndexExpression` representing the access to an indexed property.</summary>
  /// <param name="instance">The object to which the property belongs. If the property is static/shared, it must be null.</param>
  /// <param name="indexer">The `System.Reflection.PropertyInfo` that represents the property to index.</param>
  /// <param name="arguments">An array of `System.Linq.Expressions.Expression` objects that are used to index the property.</param>
  /// <returns>The created `System.Linq.Expressions.IndexExpression`.</returns>
  public static IndexExpression Property(Expression instance, PropertyInfo indexer, params Expression[] arguments);

  /// <summary>Creates a `System.Linq.Expressions.MemberExpression` that represents accessing a property.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` whose `System.Linq.Expressions.Expression.Type` contains a property named `propertyName`. This can be `null` for static properties.</param>
  /// <param name="propertyName">The name of a property to be accessed.</param>
  /// <exception cref="T:System.ArgumentNullException">`expression` or `propertyName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">No property named `propertyName` is defined in `expression`.Type or its base types.</exception>
  /// <returns>A `System.Linq.Expressions.MemberExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.MemberAccess`, the `System.Linq.Expressions.MemberExpression.Expression` property set to `expression`, and the `System.Linq.Expressions.MemberExpression.Member` property set to the `System.Reflection.PropertyInfo` that represents the property denoted by `propertyName`.</returns>
  public static MemberExpression Property(Expression expression, string propertyName);

  /// <summary>Creates an `System.Linq.Expressions.IndexExpression` representing the access to an indexed property.</summary>
  /// <param name="instance">The object to which the property belongs. If the property is static/shared, it must be null.</param>
  /// <param name="propertyName">The name of the indexer.</param>
  /// <param name="arguments">An array of `System.Linq.Expressions.Expression` objects that are used to index the property.</param>
  /// <returns>The created `System.Linq.Expressions.IndexExpression`.</returns>
  public static IndexExpression Property(Expression instance, string propertyName, params Expression[] arguments);

  /// <summary>Creates a `System.Linq.Expressions.MemberExpression` accessing a property.</summary>
  /// <param name="expression">The containing object of the property. This can be null for static properties.</param>
  /// <param name="type">The `System.Linq.Expressions.Expression.Type` that contains the property.</param>
  /// <param name="propertyName">The property to be accessed.</param>
  /// <returns>The created `System.Linq.Expressions.MemberExpression`.</returns>
  public static MemberExpression Property(Expression expression, Type type, string propertyName);

  /// <summary>Creates a `System.Linq.Expressions.MemberExpression` that represents accessing a property or field.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` whose `System.Linq.Expressions.Expression.Type` contains a property or field named `propertyOrFieldName`.</param>
  /// <param name="propertyOrFieldName">The name of a property or field to be accessed.</param>
  /// <exception cref="T:System.ArgumentNullException">`expression` or `propertyOrFieldName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">No property or field named `propertyOrFieldName` is defined in `expression`.Type or its base types.</exception>
  /// <returns>A `System.Linq.Expressions.MemberExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.MemberAccess`, the `System.Linq.Expressions.MemberExpression.Expression` property set to `expression`, and the `System.Linq.Expressions.MemberExpression.Member` property set to the `System.Reflection.PropertyInfo` or `System.Reflection.FieldInfo` that represents the property or field denoted by `propertyOrFieldName`.</returns>
  public static MemberExpression PropertyOrField(Expression expression, string propertyOrFieldName);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that represents an expression that has a constant value of type `System.Linq.Expressions.Expression`.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.UnaryExpression.Operand` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`expression` is `null`.</exception>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Quote` and the `System.Linq.Expressions.UnaryExpression.Operand` property set to the specified value.</returns>
  public static UnaryExpression Quote(Expression expression);

  /// <summary>Reduces this node to a simpler expression. If CanReduce returns true, this should return a valid expression. This method can return another node that itself must be reduced.</summary>
  /// <returns>The reduced expression.</returns>
  public Expression Reduce();

  /// <summary>Reduces this node to a simpler expression. If CanReduce returns true, this should return a valid expression. This method can return another node that itself must be reduced.</summary>
  /// <returns>The reduced expression.</returns>
  public Expression ReduceAndCheck();

  /// <summary>Reduces the expression to a known node type (that is not an Extension node) or just returns the expression if it is already a known type.</summary>
  /// <returns>The reduced expression.</returns>
  public Expression ReduceExtensions();

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a reference equality comparison.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Equal` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression ReferenceEqual(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a reference inequality comparison.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.NotEqual` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression ReferenceNotEqual(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that represents a rethrowing of an exception.</summary>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that represents a rethrowing of an exception.</returns>
  public static UnaryExpression Rethrow();

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that represents a rethrowing of an exception with a given type.</summary>
  /// <param name="type">The new `System.Type` of the expression.</param>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that represents a rethrowing of an exception.</returns>
  public static UnaryExpression Rethrow(Type type);

  /// <summary>Creates a `System.Linq.Expressions.GotoExpression` representing a return statement.</summary>
  /// <param name="target">The `System.Linq.Expressions.LabelTarget` that the `System.Linq.Expressions.GotoExpression` will jump to.</param>
  /// <returns>A `System.Linq.Expressions.GotoExpression` with `System.Linq.Expressions.GotoExpression.Kind` equal to Return, the `System.Linq.Expressions.GotoExpression.Target` property set to `target`, and a null value to be passed to the target label upon jumping.</returns>
  public static GotoExpression Return(LabelTarget target);

  /// <summary>Creates a `System.Linq.Expressions.GotoExpression` representing a return statement. The value passed to the label upon jumping can be specified.</summary>
  /// <param name="target">The `System.Linq.Expressions.LabelTarget` that the `System.Linq.Expressions.GotoExpression` will jump to.</param>
  /// <param name="value">The value that will be passed to the associated label upon jumping.</param>
  /// <returns>A `System.Linq.Expressions.GotoExpression` with `System.Linq.Expressions.GotoExpression.Kind` equal to Continue, the `System.Linq.Expressions.GotoExpression.Target` property set to `target`, and `value` to be passed to the target label upon jumping.</returns>
  public static GotoExpression Return(LabelTarget target, Expression value);

  /// <summary>Creates a `System.Linq.Expressions.GotoExpression` representing a return statement with the specified type. The value passed to the label upon jumping can be specified.</summary>
  /// <param name="target">The `System.Linq.Expressions.LabelTarget` that the `System.Linq.Expressions.GotoExpression` will jump to.</param>
  /// <param name="value">The value that will be passed to the associated label upon jumping.</param>
  /// <param name="type">An `System.Type` to set the `System.Linq.Expressions.Expression.Type` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.GotoExpression` with `System.Linq.Expressions.GotoExpression.Kind` equal to Continue, the `System.Linq.Expressions.GotoExpression.Target` property set to `target`, the `System.Linq.Expressions.Expression.Type` property set to `type`, and `value` to be passed to the target label upon jumping.</returns>
  public static GotoExpression Return(LabelTarget target, Expression value, Type type);

  /// <summary>Creates a `System.Linq.Expressions.GotoExpression` representing a return statement with the specified type.</summary>
  /// <param name="target">The `System.Linq.Expressions.LabelTarget` that the `System.Linq.Expressions.GotoExpression` will jump to.</param>
  /// <param name="type">An `System.Type` to set the `System.Linq.Expressions.Expression.Type` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.GotoExpression` with `System.Linq.Expressions.GotoExpression.Kind` equal to Return, the `System.Linq.Expressions.GotoExpression.Target` property set to `target`, the `System.Linq.Expressions.Expression.Type` property set to `type`, and a null value to be passed to the target label upon jumping.</returns>
  public static GotoExpression Return(LabelTarget target, Type type);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a bitwise right-shift operation.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The right-shift operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.RightShift` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression RightShift(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a bitwise right-shift operation.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`method` is not `null` and the method it represents returns `void`, is not `static` (`Shared` in Visual Basic), or does not take exactly two arguments.</exception>
  /// <exception cref="T:System.InvalidOperationException">`method` is `null` and the right-shift operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.RightShift` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression RightShift(Expression left, Expression right, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a bitwise right-shift assignment operation.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.RightShiftAssign` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression RightShiftAssign(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a bitwise right-shift assignment operation.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.RightShiftAssign` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression RightShiftAssign(Expression left, Expression right, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a bitwise right-shift assignment operation.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <param name="conversion">A `System.Linq.Expressions.LambdaExpression` to set the `System.Linq.Expressions.BinaryExpression.Conversion` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.RightShiftAssign` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, `System.Linq.Expressions.BinaryExpression.Method`, and `System.Linq.Expressions.BinaryExpression.Conversion` properties set to the specified values.</returns>
  public static BinaryExpression RightShiftAssign(Expression left, Expression right, MethodInfo method, LambdaExpression conversion);

  /// <summary>Creates an instance of `System.Linq.Expressions.RuntimeVariablesExpression`.</summary>
  /// <param name="variables">A collection of `System.Linq.Expressions.ParameterExpression` objects to use to populate the `System.Linq.Expressions.RuntimeVariablesExpression.Variables` collection.</param>
  /// <returns>An instance of `System.Linq.Expressions.RuntimeVariablesExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.RuntimeVariables` and the `System.Linq.Expressions.RuntimeVariablesExpression.Variables` property set to the specified value.</returns>
  public static RuntimeVariablesExpression RuntimeVariables(IEnumerable<ParameterExpression> variables);

  /// <summary>Creates an instance of `System.Linq.Expressions.RuntimeVariablesExpression`.</summary>
  /// <param name="variables">An array of `System.Linq.Expressions.ParameterExpression` objects to use to populate the `System.Linq.Expressions.RuntimeVariablesExpression.Variables` collection.</param>
  /// <returns>An instance of `System.Linq.Expressions.RuntimeVariablesExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.RuntimeVariables` and the `System.Linq.Expressions.RuntimeVariablesExpression.Variables` property set to the specified value.</returns>
  public static RuntimeVariablesExpression RuntimeVariables(params ParameterExpression[] variables);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents an arithmetic subtraction operation that does not have overflow checking.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">A `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The subtraction operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Subtract` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression Subtract(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents an arithmetic subtraction operation that does not have overflow checking.</summary>
  /// <param name="left">A `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">A `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`method` is not `null` and the method it represents returns `void`, is not `static` (`Shared` in Visual Basic), or does not take exactly two arguments.</exception>
  /// <exception cref="T:System.InvalidOperationException">`method` is `null` and the subtraction operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.Subtract` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression Subtract(Expression left, Expression right, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a subtraction assignment operation that does not have overflow checking.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.SubtractAssign` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression SubtractAssign(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a subtraction assignment operation that does not have overflow checking.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.SubtractAssign` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression SubtractAssign(Expression left, Expression right, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a subtraction assignment operation that does not have overflow checking.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <param name="conversion">A `System.Linq.Expressions.LambdaExpression` to set the `System.Linq.Expressions.BinaryExpression.Conversion` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.SubtractAssign` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, `System.Linq.Expressions.BinaryExpression.Method`, and `System.Linq.Expressions.BinaryExpression.Conversion` properties set to the specified values.</returns>
  public static BinaryExpression SubtractAssign(Expression left, Expression right, MethodInfo method, LambdaExpression conversion);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a subtraction assignment operation that has overflow checking.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.SubtractAssignChecked` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression SubtractAssignChecked(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a subtraction assignment operation that has overflow checking.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.SubtractAssignChecked` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression SubtractAssignChecked(Expression left, Expression right, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents a subtraction assignment operation that has overflow checking.</summary>
  /// <param name="left">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <param name="conversion">A `System.Linq.Expressions.LambdaExpression` to set the `System.Linq.Expressions.BinaryExpression.Conversion` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.SubtractAssignChecked` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, `System.Linq.Expressions.BinaryExpression.Method`, and `System.Linq.Expressions.BinaryExpression.Conversion` properties set to the specified values.</returns>
  public static BinaryExpression SubtractAssignChecked(Expression left, Expression right, MethodInfo method, LambdaExpression conversion);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents an arithmetic subtraction operation that has overflow checking.</summary>
  /// <param name="left">A `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">A `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The subtraction operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.SubtractChecked` and the `System.Linq.Expressions.BinaryExpression.Left` and `System.Linq.Expressions.BinaryExpression.Right` properties set to the specified values.</returns>
  public static BinaryExpression SubtractChecked(Expression left, Expression right);

  /// <summary>Creates a `System.Linq.Expressions.BinaryExpression` that represents an arithmetic subtraction operation that has overflow checking.</summary>
  /// <param name="left">A `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Left` property equal to.</param>
  /// <param name="right">A `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.BinaryExpression.Right` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.BinaryExpression.Method` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`left` or `right` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`method` is not `null` and the method it represents returns `void`, is not `static` (`Shared` in Visual Basic), or does not take exactly two arguments.</exception>
  /// <exception cref="T:System.InvalidOperationException">`method` is `null` and the subtraction operator is not defined for `left`.Type and `right`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.BinaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.SubtractChecked` and the `System.Linq.Expressions.BinaryExpression.Left`, `System.Linq.Expressions.BinaryExpression.Right`, and `System.Linq.Expressions.BinaryExpression.Method` properties set to the specified values.</returns>
  public static BinaryExpression SubtractChecked(Expression left, Expression right, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.SwitchExpression` that represents a `switch` statement that has a default case.</summary>
  /// <param name="switchValue">The value to be tested against each case.</param>
  /// <param name="defaultBody">The result of the switch if `switchValue` does not match any of the cases.</param>
  /// <param name="cases">The set of cases for this switch expression.</param>
  /// <returns>The created `System.Linq.Expressions.SwitchExpression`.</returns>
  public static SwitchExpression Switch(Expression switchValue, Expression defaultBody, params SwitchCase[] cases);

  /// <summary>Creates a `System.Linq.Expressions.SwitchExpression` that represents a `switch` statement that has a default case.</summary>
  /// <param name="switchValue">The value to be tested against each case.</param>
  /// <param name="defaultBody">The result of the switch if `switchValue` does not match any of the cases.</param>
  /// <param name="comparison">The equality comparison method to use.</param>
  /// <param name="cases">The set of cases for this switch expression.</param>
  /// <returns>The created `System.Linq.Expressions.SwitchExpression`.</returns>
  public static SwitchExpression Switch(Expression switchValue, Expression defaultBody, MethodInfo comparison, IEnumerable<SwitchCase> cases);

  /// <summary>Creates a `System.Linq.Expressions.SwitchExpression` that represents a `switch` statement that has a default case.</summary>
  /// <param name="switchValue">The value to be tested against each case.</param>
  /// <param name="defaultBody">The result of the switch if `switchValue` does not match any of the cases.</param>
  /// <param name="comparison">The equality comparison method to use.</param>
  /// <param name="cases">The set of cases for this switch expression.</param>
  /// <returns>The created `System.Linq.Expressions.SwitchExpression`.</returns>
  public static SwitchExpression Switch(Expression switchValue, Expression defaultBody, MethodInfo comparison, params SwitchCase[] cases);

  /// <summary>Creates a `System.Linq.Expressions.SwitchExpression` that represents a `switch` statement without a default case.</summary>
  /// <param name="switchValue">The value to be tested against each case.</param>
  /// <param name="cases">The set of cases for this switch expression.</param>
  /// <returns>The created `System.Linq.Expressions.SwitchExpression`.</returns>
  public static SwitchExpression Switch(Expression switchValue, params SwitchCase[] cases);

  /// <summary>Creates a `System.Linq.Expressions.SwitchExpression` that represents a `switch` statement that has a default case.</summary>
  /// <param name="type">The result type of the switch.</param>
  /// <param name="switchValue">The value to be tested against each case.</param>
  /// <param name="defaultBody">The result of the switch if `switchValue` does not match any of the cases.</param>
  /// <param name="comparison">The equality comparison method to use.</param>
  /// <param name="cases">The set of cases for this switch expression.</param>
  /// <returns>The created `System.Linq.Expressions.SwitchExpression`.</returns>
  public static SwitchExpression Switch(Type type, Expression switchValue, Expression defaultBody, MethodInfo comparison, IEnumerable<SwitchCase> cases);

  /// <summary>Creates a `System.Linq.Expressions.SwitchExpression` that represents a `switch` statement that has a default case.</summary>
  /// <param name="type">The result type of the switch.</param>
  /// <param name="switchValue">The value to be tested against each case.</param>
  /// <param name="defaultBody">The result of the switch if `switchValue` does not match any of the cases.</param>
  /// <param name="comparison">The equality comparison method to use.</param>
  /// <param name="cases">The set of cases for this switch expression.</param>
  /// <returns>The created `System.Linq.Expressions.SwitchExpression`.</returns>
  public static SwitchExpression Switch(Type type, Expression switchValue, Expression defaultBody, MethodInfo comparison, params SwitchCase[] cases);

  /// <summary>Creates a `System.Linq.Expressions.SwitchCase` object to be used in a `System.Linq.Expressions.SwitchExpression` object.</summary>
  /// <param name="body">The body of the case.</param>
  /// <param name="testValues">The test values of the case.</param>
  /// <returns>The created `System.Linq.Expressions.SwitchCase`.</returns>
  public static SwitchCase SwitchCase(Expression body, IEnumerable<Expression> testValues);

  /// <summary>Creates a `System.Linq.Expressions.SwitchCase` for use in a `System.Linq.Expressions.SwitchExpression`.</summary>
  /// <param name="body">The body of the case.</param>
  /// <param name="testValues">The test values of the case.</param>
  /// <returns>The created `System.Linq.Expressions.SwitchCase`.</returns>
  public static SwitchCase SwitchCase(Expression body, params Expression[] testValues);

  /// <summary>Creates an instance of `System.Linq.Expressions.SymbolDocumentInfo`.</summary>
  /// <param name="fileName">A `System.String` to set the `System.Linq.Expressions.SymbolDocumentInfo.FileName` equal to.</param>
  /// <returns>A `System.Linq.Expressions.SymbolDocumentInfo` that has the `System.Linq.Expressions.SymbolDocumentInfo.FileName` property set to the specified value.</returns>
  public static SymbolDocumentInfo SymbolDocument(string fileName);

  /// <summary>Creates an instance of `System.Linq.Expressions.SymbolDocumentInfo`.</summary>
  /// <param name="fileName">A `System.String` to set the `System.Linq.Expressions.SymbolDocumentInfo.FileName` equal to.</param>
  /// <param name="language">A `System.Guid` to set the `System.Linq.Expressions.SymbolDocumentInfo.Language` equal to.</param>
  /// <returns>A `System.Linq.Expressions.SymbolDocumentInfo` that has the `System.Linq.Expressions.SymbolDocumentInfo.FileName` and `System.Linq.Expressions.SymbolDocumentInfo.Language` properties set to the specified value.</returns>
  public static SymbolDocumentInfo SymbolDocument(string fileName, Guid language);

  /// <summary>Creates an instance of `System.Linq.Expressions.SymbolDocumentInfo`.</summary>
  /// <param name="fileName">A `System.String` to set the `System.Linq.Expressions.SymbolDocumentInfo.FileName` equal to.</param>
  /// <param name="language">A `System.Guid` to set the `System.Linq.Expressions.SymbolDocumentInfo.Language` equal to.</param>
  /// <param name="languageVendor">A `System.Guid` to set the `System.Linq.Expressions.SymbolDocumentInfo.LanguageVendor` equal to.</param>
  /// <returns>A `System.Linq.Expressions.SymbolDocumentInfo` that has the `System.Linq.Expressions.SymbolDocumentInfo.FileName` and `System.Linq.Expressions.SymbolDocumentInfo.Language` and `System.Linq.Expressions.SymbolDocumentInfo.LanguageVendor` properties set to the specified value.</returns>
  public static SymbolDocumentInfo SymbolDocument(string fileName, Guid language, Guid languageVendor);

  /// <summary>Creates an instance of `System.Linq.Expressions.SymbolDocumentInfo`.</summary>
  /// <param name="fileName">A `System.String` to set the `System.Linq.Expressions.SymbolDocumentInfo.FileName` equal to.</param>
  /// <param name="language">A `System.Guid` to set the `System.Linq.Expressions.SymbolDocumentInfo.Language` equal to.</param>
  /// <param name="languageVendor">A `System.Guid` to set the `System.Linq.Expressions.SymbolDocumentInfo.LanguageVendor` equal to.</param>
  /// <param name="documentType">A `System.Guid` to set the `System.Linq.Expressions.SymbolDocumentInfo.DocumentType` equal to.</param>
  /// <returns>A `System.Linq.Expressions.SymbolDocumentInfo` that has the `System.Linq.Expressions.SymbolDocumentInfo.FileName` and `System.Linq.Expressions.SymbolDocumentInfo.Language` and `System.Linq.Expressions.SymbolDocumentInfo.LanguageVendor` and `System.Linq.Expressions.SymbolDocumentInfo.DocumentType` properties set to the specified value.</returns>
  public static SymbolDocumentInfo SymbolDocument(string fileName, Guid language, Guid languageVendor, Guid documentType);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that represents a throwing of an exception.</summary>
  /// <param name="value">An `System.Linq.Expressions.Expression`.</param>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that represents the exception.</returns>
  public static UnaryExpression Throw(Expression value);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that represents a throwing of an exception with a given type.</summary>
  /// <param name="value">An `System.Linq.Expressions.Expression`.</param>
  /// <param name="type">The new `System.Type` of the expression.</param>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that represents the exception.</returns>
  public static UnaryExpression Throw(Expression value, Type type);

  /// <summary>Returns a textual representation of the `System.Linq.Expressions.Expression`.</summary>
  /// <returns>A textual representation of the `System.Linq.Expressions.Expression`.</returns>
  public string ToString();

  /// <summary>Creates a `System.Linq.Expressions.TryExpression` representing a try block with any number of catch statements and neither a fault nor finally block.</summary>
  /// <param name="body">The body of the try block.</param>
  /// <param name="handlers">The array of zero or more `System.Linq.Expressions.CatchBlock` expressions representing the catch statements to be associated with the try block.</param>
  /// <returns>The created `System.Linq.Expressions.TryExpression`.</returns>
  public static TryExpression TryCatch(Expression body, params CatchBlock[] handlers);

  /// <summary>Creates a `System.Linq.Expressions.TryExpression` representing a try block with any number of catch statements and a finally block.</summary>
  /// <param name="body">The body of the try block.</param>
  /// <param name="finally">The body of the finally block.</param>
  /// <param name="handlers">The array of zero or more `System.Linq.Expressions.CatchBlock` expressions representing the catch statements to be associated with the try block.</param>
  /// <returns>The created `System.Linq.Expressions.TryExpression`.</returns>
  public static TryExpression TryCatchFinally(Expression body, Expression finally, params CatchBlock[] handlers);

  /// <summary>Creates a `System.Linq.Expressions.TryExpression` representing a try block with a fault block and no catch statements.</summary>
  /// <param name="body">The body of the try block.</param>
  /// <param name="fault">The body of the fault block.</param>
  /// <returns>The created `System.Linq.Expressions.TryExpression`.</returns>
  public static TryExpression TryFault(Expression body, Expression fault);

  /// <summary>Creates a `System.Linq.Expressions.TryExpression` representing a try block with a finally block and no catch statements.</summary>
  /// <param name="body">The body of the try block.</param>
  /// <param name="finally">The body of the finally block.</param>
  /// <returns>The created `System.Linq.Expressions.TryExpression`.</returns>
  public static TryExpression TryFinally(Expression body, Expression finally);

  /// <summary>Creates a `System.Linq.Expressions.Expression.Type` object that represents a generic System.Action delegate type that has specific type arguments.</summary>
  /// <param name="typeArgs">An array of Type objects that specify the type arguments for the System.Action delegate type.</param>
  /// <param name="actionType">When this method returns, contains the generic System.Action delegate type that has specific type arguments. Contains null if there is no generic System.Action delegate that matches the `typeArgs`. This parameter is passed uninitialized.</param>
  /// <returns>`true` if generic System.Action delegate type was created for specific `typeArgs`; otherwise, `false`.</returns>
  public static bool TryGetActionType(Type[] typeArgs, out Type actionType);

  /// <summary>Creates a `System.Linq.Expressions.Expression.Type` object that represents a generic System.Func delegate type that has specific type arguments. The last type argument specifies the return type of the created delegate.</summary>
  /// <param name="typeArgs">An array of Type objects that specify the type arguments for the System.Func delegate type.</param>
  /// <param name="funcType">When this method returns, contains the generic System.Func delegate type that has specific type arguments. Contains null if there is no generic System.Func delegate that matches the `typeArgs`. This parameter is passed uninitialized.</param>
  /// <returns>`true` if generic System.Func delegate type was created for specific `typeArgs`; otherwise, `false`.</returns>
  public static bool TryGetFuncType(Type[] typeArgs, out Type funcType);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that represents an explicit reference or boxing conversion where `null` is supplied if the conversion fails.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.UnaryExpression.Operand` property equal to.</param>
  /// <param name="type">A `System.Type` to set the `System.Linq.Expressions.Expression.Type` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`expression` or `type` is `null`.</exception>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.TypeAs` and the `System.Linq.Expressions.UnaryExpression.Operand` and `System.Linq.Expressions.Expression.Type` properties set to the specified values.</returns>
  public static UnaryExpression TypeAs(Expression expression, Type type);

  /// <summary>Creates a `System.Linq.Expressions.TypeBinaryExpression` that compares run-time type identity.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.Expression` property equal to.</param>
  /// <param name="type">A `System.Linq.Expressions.Expression.Type` to set the `System.Linq.Expressions.TypeBinaryExpression.TypeOperand` property equal to.</param>
  /// <returns>A `System.Linq.Expressions.TypeBinaryExpression` for which the `System.Linq.Expressions.Expression.NodeType` property is equal to `System.Linq.Expressions.Expression.TypeEqual(System.Linq.Expressions.Expression,System.Type)` and for which the `System.Linq.Expressions.Expression` and `System.Linq.Expressions.TypeBinaryExpression.TypeOperand` properties are set to the specified values.</returns>
  public static TypeBinaryExpression TypeEqual(Expression expression, Type type);

  /// <summary>Creates a `System.Linq.Expressions.TypeBinaryExpression`.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.TypeBinaryExpression.Expression` property equal to.</param>
  /// <param name="type">A `System.Linq.Expressions.Expression.Type` to set the `System.Linq.Expressions.TypeBinaryExpression.TypeOperand` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`expression` or `type` is `null`.</exception>
  /// <returns>A `System.Linq.Expressions.TypeBinaryExpression` for which the `System.Linq.Expressions.Expression.NodeType` property is equal to `System.Linq.Expressions.ExpressionType.TypeIs` and for which the `System.Linq.Expressions.TypeBinaryExpression.Expression` and `System.Linq.Expressions.TypeBinaryExpression.TypeOperand` properties are set to the specified values.</returns>
  public static TypeBinaryExpression TypeIs(Expression expression, Type type);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that represents a unary plus operation.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.UnaryExpression.Operand` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`expression` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The unary plus operator is not defined for `expression`.Type.</exception>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.UnaryPlus` and the `System.Linq.Expressions.UnaryExpression.Operand` property set to the specified value.</returns>
  public static UnaryExpression UnaryPlus(Expression expression);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that represents a unary plus operation.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to set the `System.Linq.Expressions.UnaryExpression.Operand` property equal to.</param>
  /// <param name="method">A `System.Reflection.MethodInfo` to set the `System.Linq.Expressions.UnaryExpression.Method` property equal to.</param>
  /// <exception cref="T:System.ArgumentNullException">`expression` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`method` is not `null` and the method it represents returns `void`, is not `static` (`Shared` in Visual Basic), or does not take exactly one argument.</exception>
  /// <exception cref="T:System.InvalidOperationException">`method` is `null` and the unary plus operator is not defined for `expression`.Type. -or- `expression`.Type (or its corresponding non-nullable type if it is a nullable value type) is not assignable to the argument type of the method represented by `method`.</exception>
  /// <returns>A `System.Linq.Expressions.UnaryExpression` that has the `System.Linq.Expressions.Expression.NodeType` property equal to `System.Linq.Expressions.ExpressionType.UnaryPlus` and the `System.Linq.Expressions.UnaryExpression.Operand` and `System.Linq.Expressions.UnaryExpression.Method` properties set to the specified values.</returns>
  public static UnaryExpression UnaryPlus(Expression expression, MethodInfo method);

  /// <summary>Creates a `System.Linq.Expressions.UnaryExpression` that represents an explicit unboxing.</summary>
  /// <param name="expression">An `System.Linq.Expressions.Expression` to unbox.</param>
  /// <param name="type">The new `System.Type` of the expression.</param>
  /// <returns>An instance of `System.Linq.Expressions.UnaryExpression`.</returns>
  public static UnaryExpression Unbox(Expression expression, Type type);

  /// <summary>Creates a `System.Linq.Expressions.ParameterExpression` node that can be used to identify a parameter or a variable in an expression tree.</summary>
  /// <param name="type">The type of the parameter or variable.</param>
  /// <returns>A `System.Linq.Expressions.ParameterExpression` node with the specified name and type.</returns>
  public static ParameterExpression Variable(Type type);

  /// <summary>Creates a `System.Linq.Expressions.ParameterExpression` node that can be used to identify a parameter or a variable in an expression tree.</summary>
  /// <param name="type">The type of the parameter or variable.</param>
  /// <param name="name">The name of the parameter or variable. This name is used for debugging or printing purpose only.</param>
  /// <returns>A `System.Linq.Expressions.ParameterExpression` node with the specified name and type.</returns>
  public static ParameterExpression Variable(Type type, string name);
}
