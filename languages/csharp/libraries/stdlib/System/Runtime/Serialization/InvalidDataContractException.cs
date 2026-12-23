using System.Runtime.Serialization;

/// <summary>The exception that is thrown when the `System.Runtime.Serialization.DataContractSerializer` or `System.Runtime.Serialization.NetDataContractSerializer` encounters an invalid data contract during serialization and deserialization.</summary>
public class InvalidDataContractException : Exception {

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.InvalidDataContractException` class.</summary>
  public InvalidDataContractException();

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.InvalidDataContractException` class with the specified error message.</summary>
  /// <param name="message">A description of the error.</param>
  public InvalidDataContractException(string message);

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.InvalidDataContractException` class with the specified error message and inner exception.</summary>
  /// <param name="message">A description of the error.</param>
  /// <param name="innerException">The original `System.Exception`.</param>
  public InvalidDataContractException(string message, Exception innerException);
}
