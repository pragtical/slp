using System;

/// <summary>The exception that is thrown when time zone information is invalid.</summary>
public class InvalidTimeZoneException : Exception {

  /// <summary>Initializes a new instance of the `System.InvalidTimeZoneException` class with a system-supplied message.</summary>
  public InvalidTimeZoneException();

  /// <summary>Initializes a new instance of the `System.InvalidTimeZoneException` class with the specified message string.</summary>
  /// <param name="message">A string that describes the exception.</param>
  public InvalidTimeZoneException(string message);

  /// <summary>Initializes a new instance of the `System.InvalidTimeZoneException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">A string that describes the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception.</param>
  public InvalidTimeZoneException(string message, Exception innerException);
}
