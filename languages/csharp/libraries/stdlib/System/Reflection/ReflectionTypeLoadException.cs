using System.Reflection;

/// <summary>The exception that is thrown by the `System.Reflection.Module.GetTypes` method if any of the classes in a module cannot be loaded. This class cannot be inherited.</summary>
public class ReflectionTypeLoadException : SystemException {

  /// <summary>Gets the array of exceptions thrown by the class loader.</summary>
  /// <returns>An array of type `Exception` containing the exceptions thrown by the class loader. The null values in the `System.Reflection.ReflectionTypeLoadException.Types` array of this instance line up with the exceptions in this array.</returns>
  public Exception[] LoaderExceptions { get; }

  /// <summary>Gets the error message for this exception.</summary>
  /// <returns>A string containing the error message for this exception.</returns>
  public string Message { get; }

  /// <summary>Gets the array of classes that were defined in the module and loaded.</summary>
  /// <returns>An array of type `Type` containing the classes that were defined in the module and loaded. This array can contain some `null` values.</returns>
  public Type[] Types { get; }

  /// <summary>Initializes a new instance of the `System.Reflection.ReflectionTypeLoadException` class with the given classes and their associated exceptions.</summary>
  /// <param name="classes">An array of type `Type` containing the classes that were defined in the module and loaded. This array can contain null reference (`Nothing` in Visual Basic) values.</param>
  /// <param name="exceptions">An array of type `Exception` containing the exceptions that were thrown by the class loader. The null reference (`Nothing` in Visual Basic) values in the `classes` array line up with the exceptions in this `exceptions` array.</param>
  public ReflectionTypeLoadException(Type[] classes, Exception[] exceptions);

  /// <summary>Initializes a new instance of the `System.Reflection.ReflectionTypeLoadException` class with the given classes, their associated exceptions, and exception descriptions.</summary>
  /// <param name="classes">An array of type `Type` containing the classes that were defined in the module and loaded. This array can contain null reference (`Nothing` in Visual Basic) values.</param>
  /// <param name="exceptions">An array of type `Exception` containing the exceptions that were thrown by the class loader. The null reference (`Nothing` in Visual Basic) values in the `classes` array line up with the exceptions in this `exceptions` array.</param>
  /// <param name="message">A `String` describing the reason the exception was thrown.</param>
  public ReflectionTypeLoadException(Type[] classes, Exception[] exceptions, string message);

  /// <summary>Provides an `System.Runtime.Serialization.ISerializable` implementation for serialized objects.</summary>
  /// <param name="info">The information and data needed to serialize or deserialize an object.</param>
  /// <param name="context">The context for the serialization.</param>
  /// <exception cref="T:System.ArgumentNullException">`info` is `null`.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Returns the fully qualified name of this exception and the messages for all the loader exceptions.</summary>
  /// <returns>A string containing the fully qualified name of this exception and the exception messages for its loader exceptions.</returns>
  public string ToString();
}
