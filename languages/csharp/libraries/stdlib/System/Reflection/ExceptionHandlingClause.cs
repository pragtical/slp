using System.Reflection;

/// <summary>Represents a clause in a structured exception-handling block.</summary>
public class ExceptionHandlingClause {

  /// <summary>Gets the type of exception handled by this clause.</summary>
  /// <exception cref="T:System.InvalidOperationException">Invalid use of property for the object's current state.</exception>
  /// <returns>A `System.Type` object that represents that type of exception handled by this clause, or `null` if the `System.Reflection.ExceptionHandlingClause.Flags` property is `System.Reflection.ExceptionHandlingClauseOptions.Filter` or `System.Reflection.ExceptionHandlingClauseOptions.Finally`.</returns>
  public Type CatchType { get; }

  /// <summary>Gets the offset within the method body, in bytes, of the user-supplied filter code.</summary>
  /// <exception cref="T:System.InvalidOperationException">Cannot get the offset because the exception handling clause is not a filter.</exception>
  /// <returns>The offset within the method body, in bytes, of the user-supplied filter code. The value of this property has no meaning if the `System.Reflection.ExceptionHandlingClause.Flags` property has any value other than `System.Reflection.ExceptionHandlingClauseOptions.Filter`.</returns>
  public int FilterOffset { get; }

  /// <summary>Gets a value indicating whether this exception-handling clause is a finally clause, a type-filtered clause, or a user-filtered clause.</summary>
  /// <returns>An `System.Reflection.ExceptionHandlingClauseOptions` value that indicates what kind of action this clause performs.</returns>
  public ExceptionHandlingClauseOptions Flags { get; }

  /// <summary>Gets the length, in bytes, of the body of this exception-handling clause.</summary>
  /// <returns>An integer that represents the length, in bytes, of the MSIL that forms the body of this exception-handling clause.</returns>
  public int HandlerLength { get; }

  /// <summary>Gets the offset within the method body, in bytes, of this exception-handling clause.</summary>
  /// <returns>An integer that represents the offset within the method body, in bytes, of this exception-handling clause.</returns>
  public int HandlerOffset { get; }

  /// <summary>The total length, in bytes, of the try block that includes this exception-handling clause.</summary>
  /// <returns>The total length, in bytes, of the try block that includes this exception-handling clause.</returns>
  public int TryLength { get; }

  /// <summary>The offset within the method, in bytes, of the try block that includes this exception-handling clause.</summary>
  /// <returns>An integer that represents the offset within the method, in bytes, of the try block that includes this exception-handling clause.</returns>
  public int TryOffset { get; }

  /// <summary>A string representation of the exception-handling clause.</summary>
  /// <returns>A string that lists appropriate property values for the filter clause type.</returns>
  public string ToString();
}
