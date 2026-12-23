using System.ComponentModel;

/// <summary>Specifies an exception that is handled as a warning instead of an error.</summary>
public class WarningException : SystemException {

  /// <summary>Gets the Help topic associated with the warning.</summary>
  /// <returns>The Help topic associated with the warning.</returns>
  public string HelpTopic { get; }

  /// <summary>Gets the Help file associated with the warning.</summary>
  /// <returns>The Help file associated with the warning.</returns>
  public string HelpUrl { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.WarningException` class.</summary>
  public WarningException();

  /// <summary>Initializes a new instance of the `System.ComponentModel.WarningException` class with the specified message and no Help file.</summary>
  /// <param name="message">The message to display to the end user.</param>
  public WarningException(string message);

  /// <summary>Initializes a new instance of the `System.ComponentModel.WarningException` class with the specified detailed description and the specified exception.</summary>
  /// <param name="message">A detailed description of the error.</param>
  /// <param name="innerException">A reference to the inner exception that is the cause of this exception.</param>
  public WarningException(string message, Exception innerException);

  /// <summary>Initializes a new instance of the `System.ComponentModel.WarningException` class with the specified message, and with access to the specified Help file.</summary>
  /// <param name="message">The message to display to the end user.</param>
  /// <param name="helpUrl">The Help file to display if the user requests help.</param>
  public WarningException(string message, string helpUrl);

  /// <summary>Initializes a new instance of the `System.ComponentModel.WarningException` class with the specified message, and with access to the specified Help file and topic.</summary>
  /// <param name="message">The message to display to the end user.</param>
  /// <param name="helpUrl">The Help file to display if the user requests help.</param>
  /// <param name="helpTopic">The Help topic to display if the user requests help.</param>
  public WarningException(string message, string helpUrl, string helpTopic);

  /// <summary>Sets the `System.Runtime.Serialization.SerializationInfo` with the parameter name and additional exception information.</summary>
  /// <param name="info">Stores the data that was being used to serialize or deserialize the object that the `System.ComponentModel.Design.Serialization.CodeDomSerializer` was serializing or deserializing.</param>
  /// <param name="context">Describes the source and destination of the stream that generated the exception, as well as a means for serialization to retain that context and an additional caller-defined context.</param>
  /// <exception cref="T:System.ArgumentNullException">`info` is `null`.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);
}
