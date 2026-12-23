using System.ComponentModel.Design.Serialization;

/// <summary>Provides an interface that can invoke serialization and deserialization.</summary>
public interface IDesignerSerializationService {

  /// <summary>Deserializes the specified serialization data object and returns a collection of objects represented by that data.</summary>
  /// <param name="serializationData">An object consisting of serialized data.</param>
  /// <returns>An `System.Collections.ICollection` of objects rebuilt from the specified serialization data object.</returns>
  public ICollection Deserialize(object serializationData);

  /// <summary>Serializes the specified collection of objects and stores them in a serialization data object.</summary>
  /// <param name="objects">A collection of objects to serialize.</param>
  /// <returns>An object that contains the serialized state of the specified collection of objects.</returns>
  public object Serialize(ICollection objects);
}
