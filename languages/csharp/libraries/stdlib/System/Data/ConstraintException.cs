using System.Data;

/// <summary>Represents the exception that is thrown when attempting an action that violates a constraint.</summary>
public class ConstraintException : DataException {

  /// <summary>Initializes a new instance of the `System.Data.ConstraintException` class. This is the parameterless constructor.</summary>
  public ConstraintException();

  /// <summary>Initializes a new instance of the `System.Data.ConstraintException` class with the specified string.</summary>
  /// <param name="s">The string to display when the exception is thrown.</param>
  public ConstraintException(string s);

  /// <summary>Initializes a new instance of the `System.Data.ConstraintException` class using the specified string and inner exception.</summary>
  /// <param name="message">The string to display when the exception is thrown.</param>
  /// <param name="innerException">Gets the `Exception` instance that caused the current exception.</param>
  public ConstraintException(string message, Exception innerException);
}
