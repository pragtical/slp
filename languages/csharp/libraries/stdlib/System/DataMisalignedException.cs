using System;

/// <summary>The exception that is thrown when a unit of data is read from or written to an address that is not a multiple of the data size. This class cannot be inherited.</summary>
public class DataMisalignedException : SystemException {

  /// <summary>Initializes a new instance of the `System.DataMisalignedException` class.</summary>
  public DataMisalignedException();

  /// <summary>Initializes a new instance of the `System.DataMisalignedException` class using the specified error message.</summary>
  /// <param name="message">A `System.String` object that describes the error. The content of `message` is intended to be understood by humans. The caller of this constructor is required to ensure that this string has been localized for the current system culture.</param>
  public DataMisalignedException(string message);

  /// <summary>Initializes a new instance of the `System.DataMisalignedException` class using the specified error message and underlying exception.</summary>
  /// <param name="message">A `System.String` object that describes the error. The content of `message` is intended to be understood by humans. The caller of this constructor is required to ensure that this string has been localized for the current system culture.</param>
  /// <param name="innerException">The exception that is the cause of the current `System.DataMisalignedException`. If the `innerException` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public DataMisalignedException(string message, Exception innerException);
}
