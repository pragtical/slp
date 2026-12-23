using System.Runtime.Serialization;

/// <summary>Provides a data structure to store extra data encountered by the `System.Runtime.Serialization.XmlObjectSerializer` during deserialization of a type marked with the `System.Runtime.Serialization.DataContractAttribute` attribute.</summary>
public interface IExtensibleDataObject {

  /// <summary>Gets or sets the structure that contains extra data.</summary>
  /// <returns>An `System.Runtime.Serialization.ExtensionDataObject` that contains data that is not recognized as belonging to the data contract.</returns>
  public ExtensionDataObject ExtensionData { get; set; }
}
