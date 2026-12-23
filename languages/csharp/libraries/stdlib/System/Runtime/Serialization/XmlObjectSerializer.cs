using System.Runtime.Serialization;

/// <summary>Provides the base class used to serialize objects as XML streams or documents. This class is abstract.</summary>
public class XmlObjectSerializer {

  /// <summary>Gets a value that specifies whether the `System.Xml.XmlDictionaryReader` is positioned over an XML element that can be read.</summary>
  /// <param name="reader">An `System.Xml.XmlDictionaryReader` used to read the XML stream or document.</param>
  /// <returns>`true` if the reader can read the data; otherwise, `false`.</returns>
  public bool IsStartObject(XmlDictionaryReader reader);

  /// <summary>Gets a value that specifies whether the `System.Xml.XmlReader` is positioned over an XML element that can be read.</summary>
  /// <param name="reader">An `System.Xml.XmlReader` used to read the XML stream or document.</param>
  /// <returns>`true` if the reader is positioned over the starting element; otherwise, `false`.</returns>
  public bool IsStartObject(XmlReader reader);

  /// <summary>Reads the XML stream or document with a `System.IO.Stream` and returns the deserialized object.</summary>
  /// <param name="stream">A `System.IO.Stream` used to read the XML stream or document.</param>
  /// <returns>The deserialized object.</returns>
  public object ReadObject(Stream stream);

  /// <summary>Reads the XML document or stream with an `System.Xml.XmlDictionaryReader` and returns the deserialized object.</summary>
  /// <param name="reader">An `System.Xml.XmlDictionaryReader` used to read the XML document.</param>
  /// <returns>The deserialized object.</returns>
  public object ReadObject(XmlDictionaryReader reader);

  /// <summary>Reads the XML stream or document with an `System.Xml.XmlDictionaryReader` and returns the deserialized object; it also enables you to specify whether the serializer can read the data before attempting to read it.</summary>
  /// <param name="reader">An `System.Xml.XmlDictionaryReader` used to read the XML document.</param>
  /// <param name="verifyObjectName">`true` to check whether the enclosing XML element name and namespace correspond to the root name and root namespace; otherwise, `false` to skip the verification.</param>
  /// <returns>The deserialized object.</returns>
  public object ReadObject(XmlDictionaryReader reader, bool verifyObjectName);

  /// <summary>Reads the XML document or stream with an `System.Xml.XmlReader` and returns the deserialized object.</summary>
  /// <param name="reader">An `System.Xml.XmlReader` used to read the XML stream or document.</param>
  /// <returns>The deserialized object.</returns>
  public object ReadObject(XmlReader reader);

  /// <summary>Reads the XML document or stream with an `System.Xml.XmlReader` and returns the deserialized object; it also enables you to specify whether the serializer can read the data before attempting to read it.</summary>
  /// <param name="reader">An `System.Xml.XmlReader` used to read the XML document or stream.</param>
  /// <param name="verifyObjectName">`true` to check whether the enclosing XML element name and namespace correspond to the root name and root namespace; `false` to skip the verification.</param>
  /// <returns>The deserialized object.</returns>
  public object ReadObject(XmlReader reader, bool verifyObjectName);

  /// <summary>Writes the end of the object data as a closing XML element to the XML document or stream with an `System.Xml.XmlDictionaryWriter`.</summary>
  /// <param name="writer">An `System.Xml.XmlDictionaryWriter` used to write the XML document or stream.</param>
  /// <exception cref="T:System.Runtime.Serialization.InvalidDataContractException">the type being serialized does not conform to data contract rules. For example, the `System.Runtime.Serialization.DataContractAttribute` attribute has not been applied to the type.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">there is a problem with the instance being serialized.</exception>
  /// <exception cref="T:System.ServiceModel.QuotaExceededException">the maximum number of objects to serialize has been exceeded. Check the `System.Runtime.Serialization.DataContractSerializer.MaxItemsInObjectGraph` property.</exception>
  public void WriteEndObject(XmlDictionaryWriter writer);

  /// <summary>Writes the end of the object data as a closing XML element to the XML document or stream with an `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">An `System.Xml.XmlWriter` used to write the XML document or stream.</param>
  /// <exception cref="T:System.Runtime.Serialization.InvalidDataContractException">the type being serialized does not conform to data contract rules. For example, the `System.Runtime.Serialization.DataContractAttribute` attribute has not been applied to the type.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">there is a problem with the instance being serialized.</exception>
  /// <exception cref="T:System.ServiceModel.QuotaExceededException">the maximum number of objects to serialize has been exceeded. Check the `System.Runtime.Serialization.DataContractSerializer.MaxItemsInObjectGraph` property.</exception>
  public void WriteEndObject(XmlWriter writer);

  /// <summary>Writes the complete content (start, content, and end) of the object to the XML document or stream with the specified `System.IO.Stream`.</summary>
  /// <param name="stream">A `System.IO.Stream` used to write the XML document or stream.</param>
  /// <param name="graph">The object that contains the data to write to the stream.</param>
  /// <exception cref="T:System.Runtime.Serialization.InvalidDataContractException">the type being serialized does not conform to data contract rules. For example, the `System.Runtime.Serialization.DataContractAttribute` attribute has not been applied to the type.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">there is a problem with the instance being serialized.</exception>
  /// <exception cref="T:System.ServiceModel.QuotaExceededException">the maximum number of objects to serialize has been exceeded. Check the `System.Runtime.Serialization.DataContractSerializer.MaxItemsInObjectGraph` property.</exception>
  public void WriteObject(Stream stream, object graph);

  /// <summary>Writes the complete content (start, content, and end) of the object to the XML document or stream with the specified `System.Xml.XmlDictionaryWriter`.</summary>
  /// <param name="writer">An `System.Xml.XmlDictionaryWriter` used to write the content to the XML document or stream.</param>
  /// <param name="graph">The object that contains the content to write.</param>
  /// <exception cref="T:System.Runtime.Serialization.InvalidDataContractException">the type being serialized does not conform to data contract rules. For example, the `System.Runtime.Serialization.DataContractAttribute` attribute has not been applied to the type.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">there is a problem with the instance being serialized.</exception>
  /// <exception cref="T:System.ServiceModel.QuotaExceededException">the maximum number of objects to serialize has been exceeded. Check the `System.Runtime.Serialization.DataContractSerializer.MaxItemsInObjectGraph` property.</exception>
  public void WriteObject(XmlDictionaryWriter writer, object graph);

  /// <summary>Writes the complete content (start, content, and end) of the object to the XML document or stream with the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">An `System.Xml.XmlWriter` used to write the XML document or stream.</param>
  /// <param name="graph">The object that contains the content to write.</param>
  /// <exception cref="T:System.Runtime.Serialization.InvalidDataContractException">the type being serialized does not conform to data contract rules. For example, the `System.Runtime.Serialization.DataContractAttribute` attribute has not been applied to the type.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">there is a problem with the instance being serialized.</exception>
  /// <exception cref="T:System.ServiceModel.QuotaExceededException">the maximum number of objects to serialize has been exceeded. Check the `System.Runtime.Serialization.DataContractSerializer.MaxItemsInObjectGraph` property.</exception>
  public void WriteObject(XmlWriter writer, object graph);

  /// <summary>Writes only the content of the object to the XML document or stream using the specified `System.Xml.XmlDictionaryWriter`.</summary>
  /// <param name="writer">An `System.Xml.XmlDictionaryWriter` used to write the XML document or stream.</param>
  /// <param name="graph">The object that contains the content to write.</param>
  /// <exception cref="T:System.Runtime.Serialization.InvalidDataContractException">the type being serialized does not conform to data contract rules. For example, the `System.Runtime.Serialization.DataContractAttribute` attribute has not been applied to the type.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">there is a problem with the instance being serialized.</exception>
  /// <exception cref="T:System.ServiceModel.QuotaExceededException">the maximum number of objects to serialize has been exceeded. Check the `System.Runtime.Serialization.DataContractSerializer.MaxItemsInObjectGraph` property.</exception>
  public void WriteObjectContent(XmlDictionaryWriter writer, object graph);

  /// <summary>Writes only the content of the object to the XML document or stream with the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">An `System.Xml.XmlWriter` used to write the XML document or stream.</param>
  /// <param name="graph">The object that contains the content to write.</param>
  /// <exception cref="T:System.Runtime.Serialization.InvalidDataContractException">the type being serialized does not conform to data contract rules. For example, the `System.Runtime.Serialization.DataContractAttribute` attribute has not been applied to the type.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">there is a problem with the instance being serialized.</exception>
  /// <exception cref="T:System.ServiceModel.QuotaExceededException">the maximum number of objects to serialize has been exceeded. Check the `System.Runtime.Serialization.DataContractSerializer.MaxItemsInObjectGraph` property.</exception>
  public void WriteObjectContent(XmlWriter writer, object graph);

  /// <summary>Writes the start of the object's data as an opening XML element using the specified `System.Xml.XmlDictionaryWriter`.</summary>
  /// <param name="writer">An `System.Xml.XmlDictionaryWriter` used to write the XML document.</param>
  /// <param name="graph">The object to serialize.</param>
  /// <exception cref="T:System.Runtime.Serialization.InvalidDataContractException">the type being serialized does not conform to data contract rules. For example, the `System.Runtime.Serialization.DataContractAttribute` attribute has not been applied to the type.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">there is a problem with the instance being serialized.</exception>
  /// <exception cref="T:System.ServiceModel.QuotaExceededException">the maximum number of objects to serialize has been exceeded. Check the `System.Runtime.Serialization.DataContractSerializer.MaxItemsInObjectGraph` property.</exception>
  public void WriteStartObject(XmlDictionaryWriter writer, object graph);

  /// <summary>Writes the start of the object's data as an opening XML element using the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">An `System.Xml.XmlWriter` used to write the XML document.</param>
  /// <param name="graph">The object to serialize.</param>
  /// <exception cref="T:System.Runtime.Serialization.InvalidDataContractException">the type being serialized does not conform to data contract rules. For example, the `System.Runtime.Serialization.DataContractAttribute` attribute has not been applied to the type.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">there is a problem with the instance being serialized.</exception>
  /// <exception cref="T:System.ServiceModel.QuotaExceededException">the maximum number of objects to serialize has been exceeded. Check the `System.Runtime.Serialization.DataContractSerializer.MaxItemsInObjectGraph` property.</exception>
  public void WriteStartObject(XmlWriter writer, object graph);
}
