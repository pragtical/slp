using System.Dynamic;

/// <summary>Represents a set of binding restrictions on the `System.Dynamic.DynamicMetaObject` under which the dynamic binding is valid.</summary>
public class BindingRestrictions {

  /// <summary>Represents an empty set of binding restrictions. This field is read only.</summary>
  public static BindingRestrictions Empty;

  /// <summary>Combines binding restrictions from the list of `System.Dynamic.DynamicMetaObject` instances into one set of restrictions.</summary>
  /// <param name="contributingObjects">The list of `System.Dynamic.DynamicMetaObject` instances from which to combine restrictions.</param>
  /// <returns>The new set of binding restrictions.</returns>
  public static BindingRestrictions Combine(IList<DynamicMetaObject> contributingObjects);

  /// <summary>Creates the binding restriction that checks the expression for arbitrary immutable properties.</summary>
  /// <param name="expression">The expression representing the restrictions.</param>
  /// <returns>The new binding restrictions.</returns>
  public static BindingRestrictions GetExpressionRestriction(Expression expression);

  /// <summary>Creates the binding restriction that checks the expression for object instance identity.</summary>
  /// <param name="expression">The expression to test.</param>
  /// <param name="instance">The exact object instance to test.</param>
  /// <returns>The new binding restrictions.</returns>
  public static BindingRestrictions GetInstanceRestriction(Expression expression, object instance);

  /// <summary>Creates the binding restriction that check the expression for runtime type identity.</summary>
  /// <param name="expression">The expression to test.</param>
  /// <param name="type">The exact type to test.</param>
  /// <returns>The new binding restrictions.</returns>
  public static BindingRestrictions GetTypeRestriction(Expression expression, Type type);

  /// <summary>Merges the set of binding restrictions with the current binding restrictions.</summary>
  /// <param name="restrictions">The set of restrictions with which to merge the current binding restrictions.</param>
  /// <returns>The new set of binding restrictions.</returns>
  public BindingRestrictions Merge(BindingRestrictions restrictions);

  /// <summary>Creates the `System.Linq.Expressions.Expression` representing the binding restrictions.</summary>
  /// <returns>The expression tree representing the restrictions.</returns>
  public Expression ToExpression();
}
