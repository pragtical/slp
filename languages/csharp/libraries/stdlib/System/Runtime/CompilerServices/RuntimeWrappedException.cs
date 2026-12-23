using System.Runtime.CompilerServices;

/// <summary>Wraps an exception that does not derive from the `System.Exception` class. This class cannot be inherited.</summary>
public class RuntimeWrappedException : Exception {

  /// <summary>Gets the object that was wrapped by the `System.Runtime.CompilerServices.RuntimeWrappedException` object.</summary>
  /// <returns>The object that was wrapped by the `System.Runtime.CompilerServices.RuntimeWrappedException` object.</returns>
  public object WrappedException { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.RuntimeWrappedException` that contains the inner exception object.</summary>
  /// <param name="thrownObject">The exception getting wrapped.</param>
  public RuntimeWrappedException(object thrownObject);

  /// <summary>Sets the `System.Runtime.Serialization.SerializationInfo` object with information about the exception.</summary>
  /// <param name="info">The `System.Runtime.Serialization.SerializationInfo` object that holds the serialized object data about the exception being thrown.</param>
  /// <param name="context">The `System.Runtime.Serialization.StreamingContext` object that contains contextual information about the source or destination.</param>
  /// <exception cref="T:System.ArgumentNullException">The `info` parameter is `null`.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);
}
