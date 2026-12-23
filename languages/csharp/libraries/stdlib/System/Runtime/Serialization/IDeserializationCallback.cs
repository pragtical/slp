using System.Runtime.Serialization;

/// <summary>Indicates that a class is to be notified when deserialization of the entire object graph has been completed. This interface is not called when you deserialize with `System.Xml.Serialization.XmlSerializer`.</summary>
public interface IDeserializationCallback {

  /// <summary>Runs when the entire object graph has been deserialized.</summary>
  /// <param name="sender">The object that initiated the callback. The functionality for this parameter is not currently implemented.</param>
  public void OnDeserialization(object sender);
}
