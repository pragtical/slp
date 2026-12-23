using System;

/// <summary>The exception that is thrown when a time zone cannot be found.</summary>
public class TimeZoneNotFoundException : Exception {

  /// <summary>Initializes a new instance of the `System.TimeZoneNotFoundException` class with a system-supplied message.</summary>
  public TimeZoneNotFoundException();

  /// <summary>Initializes a new instance of the `System.TimeZoneNotFoundException` class with the specified message string.</summary>
  /// <param name="message">A string that describes the exception.</param>
  public TimeZoneNotFoundException(string message);

  /// <summary>Initializes a new instance of the `System.TimeZoneNotFoundException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">A string that describes the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception.</param>
  public TimeZoneNotFoundException(string message, Exception innerException);
}
