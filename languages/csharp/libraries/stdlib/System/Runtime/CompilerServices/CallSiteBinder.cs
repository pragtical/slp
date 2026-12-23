using System.Runtime.CompilerServices;

/// <summary>Class responsible for runtime binding of the dynamic operations on the dynamic call site.</summary>
public class CallSiteBinder {

  /// <summary>Gets a label that can be used to cause the binding to be updated. It indicates that the expression's binding is no longer valid. This is typically used when the "version" of a dynamic object has changed.</summary>
  /// <returns>The `System.Linq.Expressions.LabelTarget` object representing a label that can be used to trigger the binding update.</returns>
  public static LabelTarget UpdateLabel { get; }

  /// <summary>Performs the runtime binding of the dynamic operation on a set of arguments.</summary>
  /// <param name="args">An array of arguments to the dynamic operation.</param>
  /// <param name="parameters">The array of `System.Linq.Expressions.ParameterExpression` instances that represent the parameters of the call site in the binding process.</param>
  /// <param name="returnLabel">A LabelTarget used to return the result of the dynamic binding.</param>
  /// <returns>An Expression that performs tests on the dynamic operation arguments, and performs the dynamic operation if the tests are valid. If the tests fail on subsequent occurrences of the dynamic operation, Bind will be called again to produce a new `System.Linq.Expressions.Expression` for the new argument types.</returns>
  public Expression Bind(object[] args, ReadOnlyCollection<ParameterExpression> parameters, LabelTarget returnLabel);

  /// <summary>Provides low-level runtime binding support. Classes can override this and provide a direct delegate for the implementation of rule. This can enable saving rules to disk, having specialized rules available at runtime, or providing a different caching policy.</summary>
  /// <param name="site">The CallSite the bind is being performed for.</param>
  /// <param name="args">The arguments for the binder.</param>
  /// <returns>A new delegate that replaces the CallSite Target.</returns>
  public T BindDelegate<T>(CallSite<T> site, object[] args);
}
