using System.Net;

/// <summary>The exception that is thrown when an error is made while using a network protocol.</summary>
public class ProtocolViolationException : InvalidOperationException {

  /// <summary>Initializes a new instance of the `System.Net.ProtocolViolationException` class.</summary>
  public ProtocolViolationException();

  /// <summary>Initializes a new instance of the `System.Net.ProtocolViolationException` class with the specified message.</summary>
  /// <param name="message">The error message string.</param>
  public ProtocolViolationException(string message);

  /// <summary>Populates a `System.Runtime.Serialization.SerializationInfo` with the data required to serialize the target object.</summary>
  /// <param name="serializationInfo">The `System.Runtime.Serialization.SerializationInfo` to populate with data.</param>
  /// <param name="streamingContext">A `System.Runtime.Serialization.StreamingContext` that specifies the destination for this serialization.</param>
  public void GetObjectData(SerializationInfo serializationInfo, StreamingContext streamingContext);
}
