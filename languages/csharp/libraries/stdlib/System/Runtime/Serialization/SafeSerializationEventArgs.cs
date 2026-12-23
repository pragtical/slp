using System.Runtime.Serialization;

/// <summary>Provides data for the `System.Exception.SerializeObjectState` event.</summary>
public class SafeSerializationEventArgs : EventArgs {

  /// <summary>Gets or sets an object that describes the source and destination of a serialized stream.</summary>
  /// <returns>An object that describes the source and destination of a serialized stream.</returns>
  public StreamingContext StreamingContext { get; }

  /// <summary>Stores the state of the exception.</summary>
  /// <param name="serializedState">A state object that is serialized with the instance.</param>
  public void AddSerializedState(ISafeSerializationData serializedState);
}
