using System.Runtime.Serialization;

/// <summary>Serializes and deserializes an instance of a type into an XML stream or document using a supplied data contract. This class cannot be inherited.</summary>
public class DataContractSerializer : XmlObjectSerializer {

  /// <summary>Gets the component used to dynamically map `xsi:type` declarations to known contract types.</summary>
  /// <returns>An implementation of the `System.Runtime.Serialization.DataContractResolver` class.</returns>
  public DataContractResolver DataContractResolver { get; }

  /// <summary>Gets a value that specifies whether to ignore data supplied by an extension of the class when the class is being serialized or deserialized.</summary>
  /// <returns>`true` to omit the extension data; otherwise, `false`.</returns>
  public bool IgnoreExtensionDataObject { get; }

  /// <summary>Gets a collection of types that may be present in the object graph serialized using this instance of the `System.Runtime.Serialization.DataContractSerializer`.</summary>
  /// <returns>A `System.Collections.ObjectModel.ReadOnlyCollection` that contains the expected types passed in as known types to the `System.Runtime.Serialization.DataContractSerializer` constructor.</returns>
  public ReadOnlyCollection<Type> KnownTypes { get; }

  /// <summary>Gets the maximum number of items in an object graph to serialize or deserialize.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The number of items exceeds the maximum value.</exception>
  /// <returns>The maximum number of items to serialize or deserialize. The default is `System.Int32.MaxValue`.</returns>
  public int MaxItemsInObjectGraph { get; }

  /// <summary>Gets a value that specifies whether to use non-standard XML constructs to preserve object reference data.</summary>
  /// <returns>`true` to keep the references; otherwise, `false`.</returns>
  public bool PreserveObjectReferences { get; }

  /// <summary>Gets a value that specifies whether read-only types are serialized.</summary>
  /// <returns>`true` if read-only types are serialized; `false` if all types are serialized.</returns>
  public bool SerializeReadOnlyTypes { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.DataContractSerializer` class to serialize or deserialize an object of the specified type.</summary>
  /// <param name="type">The type of the instances that are serialized or deserialized.</param>
  public DataContractSerializer(Type type);

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.DataContractSerializer` class to serialize or deserialize an object of the specified type, and a collection of known types that may be present in the object graph.</summary>
  /// <param name="type">The type of the instances that are serialized or deserialized.</param>
  /// <param name="knownTypes">An `System.Collections.Generic.IEnumerable` of `System.Type` that contains the types that may be present in the object graph.</param>
  public DataContractSerializer(Type type, IEnumerable<Type> knownTypes);

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.DataContractSerializer` class to serialize or deserialize an object of the specified type and settings.</summary>
  /// <param name="type">The type of the instance to serialize or deserialize.</param>
  /// <param name="settings">The serializer settings.</param>
  public DataContractSerializer(Type type, DataContractSerializerSettings settings);

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.DataContractSerializer` class to serialize or deserialize an object of the specified type using the supplied XML root element and namespace.</summary>
  /// <param name="type">The type of the instances that are serialized or deserialized.</param>
  /// <param name="rootName">The name of the XML element that encloses the content to serialize or deserialize.</param>
  /// <param name="rootNamespace">The namespace of the XML element that encloses the content to serialize or deserialize.</param>
  public DataContractSerializer(Type type, string rootName, string rootNamespace);

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.DataContractSerializer` class to serialize or deserialize an object of the specified type. This method also specifies the root XML element and namespace in two string parameters as well as a list of known types that may be present in the object graph.</summary>
  /// <param name="type">The type of the instances that are serialized or deserialized.</param>
  /// <param name="rootName">The root element name of the content.</param>
  /// <param name="rootNamespace">The namespace of the root element.</param>
  /// <param name="knownTypes">An `System.Collections.Generic.IEnumerable` of `System.Type` that contains the types that may be present in the object graph.</param>
  public DataContractSerializer(Type type, string rootName, string rootNamespace, IEnumerable<Type> knownTypes);

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.DataContractSerializer` class to serialize or deserialize an object of the specified type using the XML root element and namespace specified through the parameters of type `System.Xml.XmlDictionaryString`.</summary>
  /// <param name="type">The type of the instances that are serialized or deserialized.</param>
  /// <param name="rootName">An `System.Xml.XmlDictionaryString` that contains the root element name of the content.</param>
  /// <param name="rootNamespace">An `System.Xml.XmlDictionaryString` that contains the namespace of the root element.</param>
  public DataContractSerializer(Type type, XmlDictionaryString rootName, XmlDictionaryString rootNamespace);

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.DataContractSerializer` class to serialize or deserialize an object of the specified type. This method also specifies the root XML element and namespace in two `System.Xml.XmlDictionaryString` parameters as well as a list of known types that may be present in the object graph.</summary>
  /// <param name="type">The type of the instances that are serialized or deserialized.</param>
  /// <param name="rootName">An `System.Xml.XmlDictionaryString` that contains the root element name of the content.</param>
  /// <param name="rootNamespace">An `System.Xml.XmlDictionaryString` that contains the namespace of the root element.</param>
  /// <param name="knownTypes">A `System.Collections.Generic.IEnumerable` of `System.Type` that contains the known types that may be present in the object graph.</param>
  public DataContractSerializer(Type type, XmlDictionaryString rootName, XmlDictionaryString rootNamespace, IEnumerable<Type> knownTypes);

  /// <summary>Determines whether the `System.Xml.XmlDictionaryReader` is positioned on an object that can be deserialized.</summary>
  /// <param name="reader">An `System.Xml.XmlDictionaryReader` used to read the XML stream.</param>
  /// <returns>`true` if the reader is at the start element of the stream to read; otherwise, `false`.</returns>
  public bool IsStartObject(XmlDictionaryReader reader);

  /// <summary>Determines whether the `System.Xml.XmlReader` is positioned on an object that can be deserialized.</summary>
  /// <param name="reader">The `System.Xml.XmlReader` used to read the XML stream.</param>
  /// <returns>`true` if the reader is at the start element of the stream to read; otherwise, `false`.</returns>
  public bool IsStartObject(XmlReader reader);

  /// <summary>Reads the XML stream with an `System.Xml.XmlDictionaryReader` and returns the deserialized object, and also specifies whether a check is made to verify the object name before reading its value.</summary>
  /// <param name="reader">The `System.Xml.XmlDictionaryReader` used to read the XML stream.</param>
  /// <param name="verifyObjectName">`true` to check whether the name of the object corresponds to the root name value supplied in the constructor; otherwise, `false`.</param>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">The `verifyObjectName` parameter is set to `true`, and the element name and namespace do not correspond to the values set in the constructor.</exception>
  /// <returns>The deserialized object.</returns>
  public object ReadObject(XmlDictionaryReader reader, bool verifyObjectName);

  /// <summary>Reads an XML document or document stream and returns the deserialized object. The method includes a parameter to specify whether the object name is verified is validated, and a resolver for mapping `xsi:type` declarations at runtime.</summary>
  /// <param name="reader">The XML reader used to read the content.</param>
  /// <param name="verifyObjectName">`true` to verify the object name; otherwise, `false`.</param>
  /// <param name="dataContractResolver">An implementation of the `System.Runtime.Serialization.DataContractResolver` to map `xsi:type` declarations to data contract types.</param>
  /// <returns>The deserialized object.</returns>
  public object ReadObject(XmlDictionaryReader reader, bool verifyObjectName, DataContractResolver dataContractResolver);

  /// <summary>Reads the XML stream with an `System.Xml.XmlReader` and returns the deserialized object.</summary>
  /// <param name="reader">The `System.Xml.XmlReader` used to read the XML stream.</param>
  /// <returns>The deserialized object.</returns>
  public object ReadObject(XmlReader reader);

  /// <summary>Reads the XML stream with an `System.Xml.XmlReader` and returns the deserialized object, and also specifies whether a check is made to verify the object name before reading its value.</summary>
  /// <param name="reader">The `System.Xml.XmlReader` used to read the XML stream.</param>
  /// <param name="verifyObjectName">`true` to check whether the name of the object corresponds to the root name value supplied in the constructor; otherwise, `false`.</param>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">The `verifyObjectName` parameter is set to `true`, and the element name and namespace do not correspond to the values set in the constructor.</exception>
  /// <returns>The deserialized object.</returns>
  public object ReadObject(XmlReader reader, bool verifyObjectName);

  /// <summary>Writes the closing XML element using an `System.Xml.XmlDictionaryWriter`.</summary>
  /// <param name="writer">The `System.Xml.XmlDictionaryWriter` used to write the stream.</param>
  /// <exception cref="T:System.Runtime.Serialization.InvalidDataContractException">The type being serialized does not conform to data contract rules. For example, the `System.Runtime.Serialization.DataContractAttribute` attribute has not been applied to the type.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">There is a problem with the instance being written.</exception>
  public void WriteEndObject(XmlDictionaryWriter writer);

  /// <summary>Writes the closing XML element using an `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">The `System.Xml.XmlWriter` used to write the stream.</param>
  /// <exception cref="T:System.Runtime.Serialization.InvalidDataContractException">The type being serialized does not conform to data contract rules. For example, the `System.Runtime.Serialization.DataContractAttribute` attribute has not been applied to the type.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">There is a problem with the instance being written.</exception>
  public void WriteEndObject(XmlWriter writer);

  /// <summary>Writes all the object data (starting XML element, content, and enclosing element) to an XML document or stream using the specified XmlDictionaryWriter. The method includes a resolver for mapping `xsi:type` declarations at runtime.</summary>
  /// <param name="writer">An XmlDictionaryWriter used to write the content to the XML document or stream.</param>
  /// <param name="graph">The object that contains the content to write.</param>
  /// <param name="dataContractResolver">An implementation of the `System.Runtime.Serialization.DataContractResolver` used to map `xsi:type` declarations to known data contracts.</param>
  public void WriteObject(XmlDictionaryWriter writer, object graph, DataContractResolver dataContractResolver);

  /// <summary>Writes all the object data (starting XML element, content, and closing element) to an XML document or stream with an `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">The `System.Xml.XmlWriter` used to write the XML document or stream.</param>
  /// <param name="graph">The object that contains the data to write to the stream.</param>
  /// <exception cref="T:System.Runtime.Serialization.InvalidDataContractException">The type being serialized does not conform to data contract rules. For example, the `System.Runtime.Serialization.DataContractAttribute` attribute has not been applied to the type.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">There is a problem with the instance being written.</exception>
  public void WriteObject(XmlWriter writer, object graph);

  /// <summary>Writes the XML content using an `System.Xml.XmlDictionaryWriter`.</summary>
  /// <param name="writer">The `System.Xml.XmlDictionaryWriter` used to write the stream.</param>
  /// <param name="graph">The object to write to the stream.</param>
  /// <exception cref="T:System.Runtime.Serialization.InvalidDataContractException">The type being serialized does not conform to data contract rules. For example, the `System.Runtime.Serialization.DataContractAttribute` attribute has not been applied to the type.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">There is a problem with the instance being written.</exception>
  public void WriteObjectContent(XmlDictionaryWriter writer, object graph);

  /// <summary>Writes the XML content using an `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">The `System.Xml.XmlWriter` used to write the stream.</param>
  /// <param name="graph">The object to write to the stream.</param>
  /// <exception cref="T:System.Runtime.Serialization.InvalidDataContractException">The type being serialized does not conform to data contract rules. For example, the `System.Runtime.Serialization.DataContractAttribute` attribute has not been applied to the type.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">There is a problem with the instance being written.</exception>
  public void WriteObjectContent(XmlWriter writer, object graph);

  /// <summary>Writes the opening XML element using an `System.Xml.XmlDictionaryWriter`.</summary>
  /// <param name="writer">The `System.Xml.XmlDictionaryWriter` used to write the XML start element.</param>
  /// <param name="graph">The object to write.</param>
  public void WriteStartObject(XmlDictionaryWriter writer, object graph);

  /// <summary>Writes the opening XML element using an `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">The `System.Xml.XmlWriter` used to write the XML start element.</param>
  /// <param name="graph">The object to write.</param>
  public void WriteStartObject(XmlWriter writer, object graph);
}
