using System.Data;

/// <summary>Represents the exception that is thrown when errors are generated using ADO.NET components.</summary>
public class DataException : SystemException {

  /// <summary>Initializes a new instance of the `System.Data.DataException` class. This is the parameterless constructor.</summary>
  public DataException();

  /// <summary>Initializes a new instance of the `System.Data.DataException` class with the specified string.</summary>
  /// <param name="s">The string to display when the exception is thrown.</param>
  public DataException(string s);

  /// <summary>Initializes a new instance of the `System.Data.DataException` class with the specified string and inner exception.</summary>
  /// <param name="s">The string to display when the exception is thrown.</param>
  /// <param name="innerException">A reference to an inner exception.</param>
  public DataException(string s, Exception innerException);
}
