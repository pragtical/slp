using System.Runtime.Serialization;

/// <summary>Manages serialization processes at run time. This class cannot be inherited.</summary>
public class SerializationObjectManager {

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.SerializationObjectManager` class.</summary>
  /// <param name="context">An instance of the `System.Runtime.Serialization.StreamingContext` class that contains information about the current serialization operation.</param>
  public SerializationObjectManager(StreamingContext context);

  /// <summary>Invokes the OnSerializing callback event if the type of the object has one; and registers the object for raising the OnSerialized event if the type of the object has one.</summary>
  public void RaiseOnSerializedEvent();

  /// <summary>Registers the object upon which events will be raised.</summary>
  /// <param name="obj">The object to register.</param>
  public void RegisterObject(object obj);
}
