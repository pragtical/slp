using System.Data.SqlTypes;

/// <summary>The `System.Data.SqlTypes.SqlNotFilledException` class is not intended for use as a stand-alone component, but as a class from which other classes derive standard functionality.</summary>
public class SqlNotFilledException : SqlTypeException {

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlNotFilledException` class.</summary>
  public SqlNotFilledException();

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlNotFilledException` class.</summary>
  /// <param name="message">The string to display when the exception is thrown.</param>
  public SqlNotFilledException(string message);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlNotFilledException` class.</summary>
  /// <param name="message">The string to display when the exception is thrown.</param>
  /// <param name="e">A reference to an inner exception.</param>
  public SqlNotFilledException(string message, Exception e);
}
