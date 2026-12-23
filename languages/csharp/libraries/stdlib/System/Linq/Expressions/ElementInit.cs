using System.Linq.Expressions;

/// <summary>Represents an initializer for a single element of an `System.Collections.IEnumerable` collection.</summary>
public class ElementInit {

  /// <summary>Gets the instance method that is used to add an element to an `System.Collections.IEnumerable` collection.</summary>
  /// <returns>A `System.Reflection.MethodInfo` that represents an instance method that adds an element to a collection.</returns>
  public MethodInfo AddMethod { get; }

  /// <summary>Gets the collection of arguments that are passed to a method that adds an element to an `System.Collections.IEnumerable` collection.</summary>
  /// <returns>A `System.Collections.ObjectModel.ReadOnlyCollection` of `System.Linq.Expressions.Expression` objects that represent the arguments for a method that adds an element to a collection.</returns>
  public ReadOnlyCollection<Expression> Arguments { get; }

  /// <summary>Returns a textual representation of an `System.Linq.Expressions.ElementInit` object.</summary>
  /// <returns>A textual representation of the `System.Linq.Expressions.ElementInit` object.</returns>
  public string ToString();

  /// <summary>Creates a new expression that is like this one, but using the supplied children. If all of the children are the same, it will return this expression.</summary>
  /// <param name="arguments">The `System.Linq.Expressions.ElementInit.Arguments` property of the result.</param>
  /// <returns>This expression if no children are changed or an expression with the updated children.</returns>
  public ElementInit Update(IEnumerable<Expression> arguments);
}
