using System.Diagnostics.Contracts;

/// <summary>Contains static methods for representing program contracts such as preconditions, postconditions, and object invariants.</summary>
public class Contract {

  /// <summary>Occurs when a contract fails.</summary>
  public static event EventHandler<ContractFailedEventArgs> ContractFailed;

  /// <summary>Checks for a condition; if the condition is `false`, follows the escalation policy set for the analyzer.</summary>
  /// <param name="condition">The conditional expression to test.</param>
  public static void Assert(bool condition);

  /// <summary>Checks for a condition; if the condition is `false`, follows the escalation policy set by the analyzer and displays the specified message.</summary>
  /// <param name="condition">The conditional expression to test.</param>
  /// <param name="userMessage">A message to display if the condition is not met.</param>
  public static void Assert(bool condition, string userMessage);

  /// <summary>Instructs code analysis tools to assume that the specified condition is `true`, even if it cannot be statically proven to always be `true`.</summary>
  /// <param name="condition">The conditional expression to assume `true`.</param>
  public static void Assume(bool condition);

  /// <summary>Instructs code analysis tools to assume that a condition is `true`, even if it cannot be statically proven to always be `true`, and displays a message if the assumption fails.</summary>
  /// <param name="condition">The conditional expression to assume `true`.</param>
  /// <param name="userMessage">The message to post if the assumption fails.</param>
  public static void Assume(bool condition, string userMessage);

  /// <summary>Marks the end of the contract section when a method's contracts contain only preconditions in the `if`-`then`-`throw` form.</summary>
  public static void EndContractBlock();

  /// <summary>Specifies a postcondition contract for the enclosing method or property.</summary>
  /// <param name="condition">The conditional expression to test. The expression may include `System.Diagnostics.Contracts.Contract.OldValue()`, `System.Diagnostics.Contracts.Contract.ValueAtReturn(@)`, and `System.Diagnostics.Contracts.Contract.Result` values.</param>
  public static void Ensures(bool condition);

  /// <summary>Specifies a postcondition contract for a provided exit condition and a message to display if the condition is `false`.</summary>
  /// <param name="condition">The conditional expression to test. The expression may include `System.Diagnostics.Contracts.Contract.OldValue()` and `System.Diagnostics.Contracts.Contract.Result` values.</param>
  /// <param name="userMessage">The message to display if the expression is not `true`.</param>
  public static void Ensures(bool condition, string userMessage);

  /// <summary>Specifies a postcondition contract for the enclosing method or property, based on the provided exception and condition.</summary>
  /// <param name="condition">The conditional expression to test.</param>
  public static void EnsuresOnThrow<TException>(bool condition);

  /// <summary>Specifies a postcondition contract and a message to display if the condition is `false` for the enclosing method or property, based on the provided exception and condition.</summary>
  /// <param name="condition">The conditional expression to test.</param>
  /// <param name="userMessage">The message to display if the expression is `false`.</param>
  public static void EnsuresOnThrow<TException>(bool condition, string userMessage);

  /// <summary>Determines whether a specified test is true for any integer within a range of integers.</summary>
  /// <param name="fromInclusive">The first integer to pass to `predicate`.</param>
  /// <param name="toExclusive">One more than the last integer to pass to `predicate`.</param>
  /// <param name="predicate">The function to evaluate for any value of the integer in the specified range.</param>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`toExclusive` is less than `fromInclusive`.</exception>
  /// <returns>`true` if `predicate` returns `true` for any integer starting from `fromInclusive` to `toExclusive` - 1.</returns>
  public static bool Exists(int fromInclusive, int toExclusive, Predicate<int> predicate);

  /// <summary>Determines whether an element within a collection of elements exists within a function.</summary>
  /// <param name="collection">The collection from which elements of type `T` will be drawn to pass to `predicate`.</param>
  /// <param name="predicate">The function to evaluate for an element in `collection`.</param>
  /// <exception cref="T:System.ArgumentNullException">`collection` or `predicate` is `null`.</exception>
  /// <returns>`true` if and only if `predicate` returns `true` for any element of type `T` in `collection`.</returns>
  public static bool Exists<T>(IEnumerable<T> collection, Predicate<T> predicate);

  /// <summary>Determines whether a particular condition is valid for all integers in a specified range.</summary>
  /// <param name="fromInclusive">The first integer to pass to `predicate`.</param>
  /// <param name="toExclusive">One more than the last integer to pass to `predicate`.</param>
  /// <param name="predicate">The function to evaluate for the existence of the integers in the specified range.</param>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`toExclusive` is less than `fromInclusive`.</exception>
  /// <returns>`true` if `predicate` returns `true` for all integers starting from `fromInclusive` to `toExclusive` - 1.</returns>
  public static bool ForAll(int fromInclusive, int toExclusive, Predicate<int> predicate);

  /// <summary>Determines whether all the elements in a collection exist within a function.</summary>
  /// <param name="collection">The collection from which elements of type `T` will be drawn to pass to `predicate`.</param>
  /// <param name="predicate">The function to evaluate for the existence of all the elements in `collection`.</param>
  /// <exception cref="T:System.ArgumentNullException">`collection` or `predicate` is `null`.</exception>
  /// <returns>`true` if and only if `predicate` returns `true` for all elements of type `T` in `collection`.</returns>
  public static bool ForAll<T>(IEnumerable<T> collection, Predicate<T> predicate);

  /// <summary>Specifies an invariant contract for the enclosing method or property.</summary>
  /// <param name="condition">The conditional expression to test.</param>
  public static void Invariant(bool condition);

  /// <summary>Specifies an invariant contract for the enclosing method or property, and displays a message if the condition for the contract fails.</summary>
  /// <param name="condition">The conditional expression to test.</param>
  /// <param name="userMessage">The message to display if the condition is `false`.</param>
  public static void Invariant(bool condition, string userMessage);

  /// <summary>Represents values as they were at the start of a method or property.</summary>
  /// <param name="value">The value to represent (field or parameter).</param>
  /// <returns>The value of the parameter or field at the start of a method or property.</returns>
  public static T OldValue<T>(T value);

  /// <summary>Specifies a precondition contract for the enclosing method or property.</summary>
  /// <param name="condition">The conditional expression to test.</param>
  public static void Requires(bool condition);

  /// <summary>Specifies a precondition contract for the enclosing method or property, and displays a message if the condition for the contract fails.</summary>
  /// <param name="condition">The conditional expression to test.</param>
  /// <param name="userMessage">The message to display if the condition is `false`.</param>
  public static void Requires(bool condition, string userMessage);

  /// <summary>Specifies a precondition contract for the enclosing method or property, and throws an exception if the condition for the contract fails.</summary>
  /// <param name="condition">The conditional expression to test.</param>
  public static void Requires<TException>(bool condition);

  /// <summary>Specifies a precondition contract for the enclosing method or property, and throws an exception with the provided message if the condition for the contract fails.</summary>
  /// <param name="condition">The conditional expression to test.</param>
  /// <param name="userMessage">The message to display if the condition is `false`.</param>
  public static void Requires<TException>(bool condition, string userMessage);

  /// <summary>Represents the return value of a method or property.</summary>
  /// <returns>Return value of the enclosing method or property.</returns>
  public static T Result<T>();

  /// <summary>Represents the final (output) value of an `out` parameter when returning from a method.</summary>
  /// <param name="value">The `out` parameter.</param>
  /// <returns>The output value of the `out` parameter.</returns>
  public static T ValueAtReturn<T>(out T value);
}
