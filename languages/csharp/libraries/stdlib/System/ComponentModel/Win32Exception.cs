using System.ComponentModel;

/// <summary>Throws an exception for a Win32 error code.</summary>
public class Win32Exception : ExternalException {

  /// <summary>Gets the Win32 error code associated with this exception.</summary>
  /// <returns>The Win32 error code associated with this exception.</returns>
  public int NativeErrorCode { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.Win32Exception` class with the last Win32 error that occurred.</summary>
  public Win32Exception();

  /// <summary>Initializes a new instance of the `System.ComponentModel.Win32Exception` class with the specified error.</summary>
  /// <param name="error">The Win32 error code associated with this exception.</param>
  public Win32Exception(int error);

  /// <summary>Initializes a new instance of the `System.ComponentModel.Win32Exception` class with the specified error and the specified detailed description.</summary>
  /// <param name="error">The Win32 error code associated with this exception.</param>
  /// <param name="message">A detailed description of the error.</param>
  public Win32Exception(int error, string message);

  /// <summary>Initializes a new instance of the `System.ComponentModel.Win32Exception` class with the specified detailed description.</summary>
  /// <param name="message">A detailed description of the error.</param>
  public Win32Exception(string message);

  /// <summary>Initializes a new instance of the `System.ComponentModel.Win32Exception` class with the specified detailed description and the specified exception.</summary>
  /// <param name="message">A detailed description of the error.</param>
  /// <param name="innerException">A reference to the inner exception that is the cause of this exception.</param>
  public Win32Exception(string message, Exception innerException);

  /// <summary>Sets the `System.Runtime.Serialization.SerializationInfo` object with the file name and line number at which this `System.ComponentModel.Win32Exception` occurred.</summary>
  /// <param name="info">A `System.Runtime.Serialization.SerializationInfo`.</param>
  /// <param name="context">The contextual information about the source or destination.</param>
  /// <exception cref="T:System.ArgumentNullException">`info` is `null`.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Returns a string that contains the `System.ComponentModel.Win32Exception.NativeErrorCode`, or `System.Exception.HResult`, or both.</summary>
  /// <returns>A string that represents the `System.ComponentModel.Win32Exception.NativeErrorCode`, or `System.Exception.HResult`, or both.</returns>
  public string ToString();
}
