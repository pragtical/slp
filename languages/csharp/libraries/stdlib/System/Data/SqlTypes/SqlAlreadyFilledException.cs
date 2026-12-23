using System.Data.SqlTypes;

/// <summary>The `System.Data.SqlTypes.SqlAlreadyFilledException` class is not intended for use as a stand-alone component, but as a class from which other classes derive standard functionality.</summary>
public class SqlAlreadyFilledException : SqlTypeException {

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlAlreadyFilledException` class.</summary>
  public SqlAlreadyFilledException();

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlAlreadyFilledException` class.</summary>
  /// <param name="message">The string to display when the exception is thrown.</param>
  public SqlAlreadyFilledException(string message);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlAlreadyFilledException` class.</summary>
  /// <param name="message">The string to display when the exception is thrown.</param>
  /// <param name="e">A reference to an inner exception.</param>
  public SqlAlreadyFilledException(string message, Exception e);
}
