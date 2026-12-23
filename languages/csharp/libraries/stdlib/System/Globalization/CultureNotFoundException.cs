using System.Globalization;

/// <summary>The exception that is thrown when a method attempts to construct a culture that is not available.</summary>
public class CultureNotFoundException : ArgumentException {

  /// <summary>Gets the culture identifier that cannot be found.</summary>
  /// <returns>The invalid culture identifier.</returns>
  public Nullable<int> InvalidCultureId { get; }

  /// <summary>Gets the culture name that cannot be found.</summary>
  /// <returns>The invalid culture name.</returns>
  public string InvalidCultureName { get; }

  /// <summary>Gets the error message that explains the reason for the exception.</summary>
  /// <returns>A text string describing the details of the exception.</returns>
  public string Message { get; }

  /// <summary>Initializes a new instance of the `System.Globalization.CultureNotFoundException` class with its message string set to a system-supplied message.</summary>
  public CultureNotFoundException();

  /// <summary>Initializes a new instance of the `System.Globalization.CultureNotFoundException` class with the specified error message.</summary>
  /// <param name="message">The error message to display with this exception.</param>
  public CultureNotFoundException(string message);

  /// <summary>Initializes a new instance of the `System.Globalization.CultureNotFoundException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message to display with this exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not a null reference, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public CultureNotFoundException(string message, Exception innerException);

  /// <summary>Initializes a new instance of the `System.Globalization.CultureNotFoundException` class with a specified error message, the invalid Culture ID, and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message to display with this exception.</param>
  /// <param name="invalidCultureId">The Culture ID that cannot be found.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not a null reference, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public CultureNotFoundException(string message, int invalidCultureId, Exception innerException);

  /// <summary>Initializes a new instance of the `System.Globalization.CultureNotFoundException` class with a specified error message, the invalid Culture ID, and the name of the parameter that is the cause this exception.</summary>
  /// <param name="paramName">The name of the parameter that is the cause the current exception.</param>
  /// <param name="invalidCultureId">The Culture ID that cannot be found.</param>
  /// <param name="message">The error message to display with this exception.</param>
  public CultureNotFoundException(string paramName, int invalidCultureId, string message);

  /// <summary>Initializes a new instance of the `System.Globalization.CultureNotFoundException` class with a specified error message and the name of the parameter that is the cause this exception.</summary>
  /// <param name="paramName">The name of the parameter that is the cause of the current exception.</param>
  /// <param name="message">The error message to display with this exception.</param>
  public CultureNotFoundException(string paramName, string message);

  /// <summary>Initializes a new instance of the `System.Globalization.CultureNotFoundException` class with a specified error message, the invalid Culture Name, and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message to display with this exception.</param>
  /// <param name="invalidCultureName">The Culture Name that cannot be found.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not a null reference, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public CultureNotFoundException(string message, string invalidCultureName, Exception innerException);

  /// <summary>Initializes a new instance of the `System.Globalization.CultureNotFoundException` class with a specified error message, the invalid Culture Name, and the name of the parameter that is the cause this exception.</summary>
  /// <param name="paramName">The name of the parameter that is the cause the current exception.</param>
  /// <param name="invalidCultureName">The Culture Name that cannot be found.</param>
  /// <param name="message">The error message to display with this exception.</param>
  public CultureNotFoundException(string paramName, string invalidCultureName, string message);

  /// <summary>Sets the `System.Runtime.Serialization.SerializationInfo` object with the parameter name and additional exception information.</summary>
  /// <param name="info">The object that holds the serialized object data.</param>
  /// <param name="context">The contextual information about the source or destination.</param>
  /// <exception cref="T:System.ArgumentNullException">`info` is `null`.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);
}
