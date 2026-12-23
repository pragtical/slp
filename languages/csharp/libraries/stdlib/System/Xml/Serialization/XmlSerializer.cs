using System.Xml.Serialization;

/// <summary>Serializes and deserializes objects into and from XML documents. The `System.Xml.Serialization.XmlSerializer` enables you to control how objects are encoded into XML.</summary>
public class XmlSerializer {

  /// <summary>Occurs when the `System.Xml.Serialization.XmlSerializer` encounters an XML attribute of unknown type during deserialization.</summary>
  public event XmlAttributeEventHandler UnknownAttribute;

  /// <summary>Occurs when the `System.Xml.Serialization.XmlSerializer` encounters an XML element of unknown type during deserialization.</summary>
  public event XmlElementEventHandler UnknownElement;

  /// <summary>Occurs when the `System.Xml.Serialization.XmlSerializer` encounters an XML node of unknown type during deserialization.</summary>
  public event XmlNodeEventHandler UnknownNode;

  /// <summary>Occurs during deserialization of a SOAP-encoded XML stream, when the `System.Xml.Serialization.XmlSerializer` encounters a recognized type that is not used or is unreferenced.</summary>
  public event UnreferencedObjectEventHandler UnreferencedObject;

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlSerializer` class that can serialize objects of the specified type into XML documents, and deserialize XML documents into objects of the specified type.</summary>
  /// <param name="type">The type of the object that this `System.Xml.Serialization.XmlSerializer` can serialize.</param>
  public XmlSerializer(Type type);

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlSerializer` class that can serialize objects of the specified type into XML documents, and deserialize XML documents into objects of the specified type. Specifies the default namespace for all the XML elements.</summary>
  /// <param name="type">The type of the object that this `System.Xml.Serialization.XmlSerializer` can serialize.</param>
  /// <param name="defaultNamespace">The default namespace to use for all the XML elements.</param>
  public XmlSerializer(Type type, string defaultNamespace);

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlSerializer` class that can serialize objects of the specified type into XML documents, and deserialize XML documents into object of a specified type. If a property or field returns an array, the `extraTypes` parameter specifies objects that can be inserted into the array.</summary>
  /// <param name="type">The type of the object that this `System.Xml.Serialization.XmlSerializer` can serialize.</param>
  /// <param name="extraTypes">A `System.Type` array of additional object types to serialize.</param>
  public XmlSerializer(Type type, Type[] extraTypes);

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlSerializer` class that can serialize objects of the specified type into XML documents, and deserialize XML documents into objects of the specified type. Each object to be serialized can itself contain instances of classes, which this overload can override with other classes.</summary>
  /// <param name="type">The type of the object to serialize.</param>
  /// <param name="overrides">An `System.Xml.Serialization.XmlAttributeOverrides`.</param>
  public XmlSerializer(Type type, XmlAttributeOverrides overrides);

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlSerializer` class that can serialize objects of type `System.Object` into XML document instances, and deserialize XML document instances into objects of type `System.Object`. Each object to be serialized can itself contain instances of classes, which this overload overrides with other classes. This overload also specifies the default namespace for all the XML elements and the class to use as the XML root element.</summary>
  /// <param name="type">The type of the object that this `System.Xml.Serialization.XmlSerializer` can serialize.</param>
  /// <param name="overrides">An `System.Xml.Serialization.XmlAttributeOverrides` that extends or overrides the behavior of the class specified in the `type` parameter.</param>
  /// <param name="extraTypes">A `System.Type` array of additional object types to serialize.</param>
  /// <param name="root">An `System.Xml.Serialization.XmlRootAttribute` that defines the XML root element properties.</param>
  /// <param name="defaultNamespace">The default namespace of all XML elements in the XML document.</param>
  public XmlSerializer(Type type, XmlAttributeOverrides overrides, Type[] extraTypes, XmlRootAttribute root, string defaultNamespace);

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlSerializer` class that can serialize objects of type `System.Object` into XML document instances, and deserialize XML document instances into objects of type `System.Object`. Each object to be serialized can itself contain instances of classes, which this overload overrides with other classes. This overload also specifies the default namespace for all the XML elements and the class to use as the XML root element.</summary>
  /// <param name="type">The type of the object that this `System.Xml.Serialization.XmlSerializer` can serialize.</param>
  /// <param name="overrides">An `System.Xml.Serialization.XmlAttributeOverrides` that extends or overrides the behavior of the class specified in the `type` parameter.</param>
  /// <param name="extraTypes">A `System.Type` array of additional object types to serialize.</param>
  /// <param name="root">An `System.Xml.Serialization.XmlRootAttribute` that defines the XML root element properties.</param>
  /// <param name="defaultNamespace">The default namespace of all XML elements in the XML document.</param>
  /// <param name="location">The location of the types.</param>
  public XmlSerializer(Type type, XmlAttributeOverrides overrides, Type[] extraTypes, XmlRootAttribute root, string defaultNamespace, string location);

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlSerializer` class that can serialize objects of the specified type into XML documents, and deserialize an XML document into object of the specified type. It also specifies the class to use as the XML root element.</summary>
  /// <param name="type">The type of the object that this `System.Xml.Serialization.XmlSerializer` can serialize.</param>
  /// <param name="root">An `System.Xml.Serialization.XmlRootAttribute` that represents the XML root element.</param>
  public XmlSerializer(Type type, XmlRootAttribute root);

  /// <summary>Initializes an instance of the `System.Xml.Serialization.XmlSerializer` class using an object that maps one type to another.</summary>
  /// <param name="xmlTypeMapping">An `System.Xml.Serialization.XmlTypeMapping` that maps one type to another.</param>
  public XmlSerializer(XmlTypeMapping xmlTypeMapping);

  /// <summary>Gets a value that indicates whether this `System.Xml.Serialization.XmlSerializer` can deserialize a specified XML document.</summary>
  /// <param name="xmlReader">An `System.Xml.XmlReader` that points to the document to deserialize.</param>
  /// <returns>`true` if this `System.Xml.Serialization.XmlSerializer` can deserialize the object that the `System.Xml.XmlReader` points to; otherwise, `false`.</returns>
  public bool CanDeserialize(XmlReader xmlReader);

  /// <summary>Deserializes the XML document contained by the specified `System.IO.Stream`.</summary>
  /// <param name="stream">The `System.IO.Stream` that contains the XML document to deserialize.</param>
  /// <returns>The `System.Object` being deserialized.</returns>
  public object Deserialize(Stream stream);

  /// <summary>Deserializes the XML document contained by the specified `System.IO.TextReader`.</summary>
  /// <param name="textReader">The `System.IO.TextReader` that contains the XML document to deserialize.</param>
  /// <exception cref="T:System.InvalidOperationException">An error occurred during deserialization. The original exception is available using the `System.Exception.InnerException` property.</exception>
  /// <returns>The `System.Object` being deserialized.</returns>
  public object Deserialize(TextReader textReader);

  /// <summary>Deserializes the XML document contained by the specified `System.Xml.XmlReader`.</summary>
  /// <param name="xmlReader">The `System.Xml.XmlReader` that contains the XML document to deserialize.</param>
  /// <exception cref="T:System.InvalidOperationException">An error occurred during deserialization. The original exception is available using the `System.Exception.InnerException` property.</exception>
  /// <returns>The `System.Object` being deserialized.</returns>
  public object Deserialize(XmlReader xmlReader);

  /// <summary>Deserializes the XML document contained by the specified `System.Xml.XmlReader` and encoding style.</summary>
  /// <param name="xmlReader">The `System.Xml.XmlReader` that contains the XML document to deserialize.</param>
  /// <param name="encodingStyle">The encoding style of the serialized XML.</param>
  /// <exception cref="T:System.InvalidOperationException">An error occurred during deserialization. The original exception is available using the `System.Exception.InnerException` property.</exception>
  /// <returns>The deserialized object.</returns>
  public object Deserialize(XmlReader xmlReader, string encodingStyle);

  /// <summary>Deserializes the object using the data contained by the specified `System.Xml.XmlReader`.</summary>
  /// <param name="xmlReader">An instance of the `System.Xml.XmlReader` class used to read the document.</param>
  /// <param name="encodingStyle">The encoding used.</param>
  /// <param name="events">An instance of the `System.Xml.Serialization.XmlDeserializationEvents` class.</param>
  /// <returns>The object being deserialized.</returns>
  public object Deserialize(XmlReader xmlReader, string encodingStyle, XmlDeserializationEvents events);

  /// <summary>Deserializes an XML document contained by the specified `System.Xml.XmlReader` and allows the overriding of events that occur during deserialization.</summary>
  /// <param name="xmlReader">The `System.Xml.XmlReader` that contains the document to deserialize.</param>
  /// <param name="events">An instance of the `System.Xml.Serialization.XmlDeserializationEvents` class.</param>
  /// <returns>The `System.Object` being deserialized.</returns>
  public object Deserialize(XmlReader xmlReader, XmlDeserializationEvents events);

  /// <summary>Returns an array of `System.Xml.Serialization.XmlSerializer` objects created from an array of `System.Xml.Serialization.XmlTypeMapping` objects.</summary>
  /// <param name="mappings">An array of `System.Xml.Serialization.XmlTypeMapping` that maps one type to another.</param>
  /// <returns>An array of `System.Xml.Serialization.XmlSerializer` objects.</returns>
  public static XmlSerializer[] FromMappings(XmlMapping[] mappings);

  /// <summary>Returns an instance of the `System.Xml.Serialization.XmlSerializer` class from the specified mappings.</summary>
  /// <param name="mappings">An array of `System.Xml.Serialization.XmlMapping` objects.</param>
  /// <param name="type">The `System.Type` of the deserialized object.</param>
  /// <returns>An instance of the `System.Xml.Serialization.XmlSerializer` class.</returns>
  public static XmlSerializer[] FromMappings(XmlMapping[] mappings, Type type);

  /// <summary>Returns an array of `System.Xml.Serialization.XmlSerializer` objects created from an array of types.</summary>
  /// <param name="types">An array of `System.Type` objects.</param>
  /// <returns>An array of `System.Xml.Serialization.XmlSerializer` objects.</returns>
  public static XmlSerializer[] FromTypes(Type[] types);

  /// <summary>Returns the name of the assembly that contains one or more versions of the `System.Xml.Serialization.XmlSerializer` especially created to serialize or deserialize the specified type.</summary>
  /// <param name="type">The `System.Type` you are deserializing.</param>
  /// <returns>The name of the assembly that contains an `System.Xml.Serialization.XmlSerializer` for the type.</returns>
  public static string GetXmlSerializerAssemblyName(Type type);

  /// <summary>Returns the name of the assembly that contains the serializer for the specified type in the specified namespace.</summary>
  /// <param name="type">The `System.Type` you are interested in.</param>
  /// <param name="defaultNamespace">The namespace of the type.</param>
  /// <returns>The name of the assembly that contains specially built serializers.</returns>
  public static string GetXmlSerializerAssemblyName(Type type, string defaultNamespace);

  /// <summary>Serializes the specified `System.Object` and writes the XML document to a file using the specified `System.IO.Stream`.</summary>
  /// <param name="stream">The `System.IO.Stream` used to write the XML document.</param>
  /// <param name="o">The `System.Object` to serialize.</param>
  /// <exception cref="T:System.InvalidOperationException">An error occurred during serialization. The original exception is available using the `System.Exception.InnerException` property.</exception>
  public void Serialize(Stream stream, object o);

  /// <summary>Serializes the specified `System.Object` and writes the XML document to a file using the specified `System.IO.Stream` that references the specified namespaces.</summary>
  /// <param name="stream">The `System.IO.Stream` used to write the XML document.</param>
  /// <param name="o">The `System.Object` to serialize.</param>
  /// <param name="namespaces">The `System.Xml.Serialization.XmlSerializerNamespaces` referenced by the object.</param>
  /// <exception cref="T:System.InvalidOperationException">An error occurred during serialization. The original exception is available using the `System.Exception.InnerException` property.</exception>
  public void Serialize(Stream stream, object o, XmlSerializerNamespaces namespaces);

  /// <summary>Serializes the specified `System.Object` and writes the XML document to a file using the specified `System.IO.TextWriter`.</summary>
  /// <param name="textWriter">The `System.IO.TextWriter` used to write the XML document.</param>
  /// <param name="o">The `System.Object` to serialize.</param>
  public void Serialize(TextWriter textWriter, object o);

  /// <summary>Serializes the specified `System.Object` and writes the XML document to a file using the specified `System.IO.TextWriter` and references the specified namespaces.</summary>
  /// <param name="textWriter">The `System.IO.TextWriter` used to write the XML document.</param>
  /// <param name="o">The `System.Object` to serialize.</param>
  /// <param name="namespaces">The `System.Xml.Serialization.XmlSerializerNamespaces` that contains namespaces for the generated XML document.</param>
  /// <exception cref="T:System.InvalidOperationException">An error occurred during serialization. The original exception is available using the `System.Exception.InnerException` property.</exception>
  public void Serialize(TextWriter textWriter, object o, XmlSerializerNamespaces namespaces);

  /// <summary>Serializes the specified `System.Object` and writes the XML document to a file using the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="xmlWriter">The `System.Xml.XmlWriter` used to write the XML document.</param>
  /// <param name="o">The `System.Object` to serialize.</param>
  /// <exception cref="T:System.InvalidOperationException">An error occurred during serialization. The original exception is available using the `System.Exception.InnerException` property.</exception>
  public void Serialize(XmlWriter xmlWriter, object o);

  /// <summary>Serializes the specified `System.Object` and writes the XML document to a file using the specified `System.Xml.XmlWriter` and references the specified namespaces.</summary>
  /// <param name="xmlWriter">The `System.Xml.XmlWriter` used to write the XML document.</param>
  /// <param name="o">The `System.Object` to serialize.</param>
  /// <param name="namespaces">The `System.Xml.Serialization.XmlSerializerNamespaces` referenced by the object.</param>
  /// <exception cref="T:System.InvalidOperationException">An error occurred during serialization. The original exception is available using the `System.Exception.InnerException` property.</exception>
  public void Serialize(XmlWriter xmlWriter, object o, XmlSerializerNamespaces namespaces);

  /// <summary>Serializes the specified object and writes the XML document to a file using the specified `System.Xml.XmlWriter` and references the specified namespaces and encoding style.</summary>
  /// <param name="xmlWriter">The `System.Xml.XmlWriter` used to write the XML document.</param>
  /// <param name="o">The object to serialize.</param>
  /// <param name="namespaces">The `System.Xml.Serialization.XmlSerializerNamespaces` referenced by the object.</param>
  /// <param name="encodingStyle">The encoding style of the serialized XML.</param>
  /// <exception cref="T:System.InvalidOperationException">An error occurred during serialization. The original exception is available using the `System.Exception.InnerException` property.</exception>
  public void Serialize(XmlWriter xmlWriter, object o, XmlSerializerNamespaces namespaces, string encodingStyle);

  /// <summary>Serializes the specified `System.Object` and writes the XML document to a file using the specified `System.Xml.XmlWriter`, XML namespaces, and encoding.</summary>
  /// <param name="xmlWriter">The `System.Xml.XmlWriter` used to write the XML document.</param>
  /// <param name="o">The object to serialize.</param>
  /// <param name="namespaces">An instance of the `XmlSerializerNamespaces` that contains namespaces and prefixes to use.</param>
  /// <param name="encodingStyle">The encoding used in the document.</param>
  /// <param name="id">For SOAP encoded messages, the base used to generate id attributes.</param>
  public void Serialize(XmlWriter xmlWriter, object o, XmlSerializerNamespaces namespaces, string encodingStyle, string id);
}
