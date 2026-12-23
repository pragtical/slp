using System.ComponentModel.Design.Serialization;

/// <summary>Provides the base class for storing serialization data for the `System.ComponentModel.Design.Serialization.ComponentSerializationService`.</summary>
public class SerializationStore {

  /// <summary>Gets a collection of errors that occurred during serialization or deserialization.</summary>
  /// <returns>An `System.Collections.ICollection` that contains errors that occurred during serialization or deserialization.</returns>
  public ICollection Errors { get; }

  /// <summary>Closes the serialization store.</summary>
  public void Close();

  /// <summary>Saves the store to the given stream.</summary>
  /// <param name="stream">The stream to which the store will be serialized.</param>
  public void Save(Stream stream);
}
