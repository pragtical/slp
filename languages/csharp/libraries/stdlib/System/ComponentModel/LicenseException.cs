using System.ComponentModel;

/// <summary>Represents the exception thrown when a component cannot be granted a license.</summary>
public class LicenseException : SystemException {

  /// <summary>Gets the type of the component that was not granted a license.</summary>
  /// <returns>A `System.Type` that represents the type of component that was not granted a license.</returns>
  public Type LicensedType { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.LicenseException` class for the type of component that was denied a license.</summary>
  /// <param name="type">A `System.Type` that represents the type of component that was not granted a license.</param>
  public LicenseException(Type type);

  /// <summary>Initializes a new instance of the `System.ComponentModel.LicenseException` class for the type and the instance of the component that was denied a license.</summary>
  /// <param name="type">A `System.Type` that represents the type of component that was not granted a license.</param>
  /// <param name="instance">The instance of the component that was not granted a license.</param>
  public LicenseException(Type type, object instance);

  /// <summary>Initializes a new instance of the `System.ComponentModel.LicenseException` class for the type and the instance of the component that was denied a license, along with a message to display.</summary>
  /// <param name="type">A `System.Type` that represents the type of component that was not granted a license.</param>
  /// <param name="instance">The instance of the component that was not granted a license.</param>
  /// <param name="message">The exception message to display.</param>
  public LicenseException(Type type, object instance, string message);

  /// <summary>Initializes a new instance of the `System.ComponentModel.LicenseException` class for the type and the instance of the component that was denied a license, along with a message to display and the original exception thrown.</summary>
  /// <param name="type">A `System.Type` that represents the type of component that was not granted a license.</param>
  /// <param name="instance">The instance of the component that was not granted a license.</param>
  /// <param name="message">The exception message to display.</param>
  /// <param name="innerException">An `System.Exception` that represents the original exception.</param>
  public LicenseException(Type type, object instance, string message, Exception innerException);

  /// <summary>Sets the `System.Runtime.Serialization.SerializationInfo` with information about the exception.</summary>
  /// <param name="info">The `System.Runtime.Serialization.SerializationInfo` to be used for deserialization.</param>
  /// <param name="context">The destination to be used for deserialization.</param>
  /// <exception cref="T:System.ArgumentNullException">`info` is `null`.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);
}
