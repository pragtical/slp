using System.Net;

/// <summary>The exception that is thrown when an error is made adding a `System.Net.Cookie` to a `System.Net.CookieContainer`.</summary>
public class CookieException : FormatException {

  /// <summary>Initializes a new instance of the `System.Net.CookieException` class.</summary>
  public CookieException();

  /// <summary>Initializes a new instance of the `System.Net.CookieException` class with the specified error message.</summary>
  /// <param name="message">A `System.String` that describes the error that occurred.</param>
  public CookieException(string message);

  /// <summary>Initializes a new instance of the `System.Net.CookieException` class with the specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">A `System.String` that describes the error that occurred.</param>
  /// <param name="innerException">The exception that is the cause of the current exception.</param>
  public CookieException(string message, Exception innerException);

  /// <summary>Populates a `System.Runtime.Serialization.SerializationInfo` instance with the data needed to serialize the `System.Net.CookieException`.</summary>
  /// <param name="serializationInfo">The object that holds the serialized object data. The `System.Runtime.Serialization.SerializationInfo` to populate with data.</param>
  /// <param name="streamingContext">The contextual information about the source or destination. A `System.Runtime.Serialization.StreamingContext` that specifies the destination for this serialization.</param>
  public void GetObjectData(SerializationInfo serializationInfo, StreamingContext streamingContext);
}
