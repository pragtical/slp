using System.Xml.Serialization;

/// <summary>Defines the reader, writer, and methods for pre-generated, typed serializers.</summary>
public class XmlSerializerImplementation {

  /// <summary>Gets the XML reader object that is used by the serializer.</summary>
  /// <returns>An `System.Xml.Serialization.XmlSerializationReader` that is used to read an XML document or data stream.</returns>
  public XmlSerializationReader Reader { get; }

  /// <summary>Gets the collection of methods that is used to read a data stream.</summary>
  /// <returns>A `System.Collections.Hashtable` that contains the methods.</returns>
  public Hashtable ReadMethods { get; }

  /// <summary>Gets the collection of typed serializers that is found in the assembly.</summary>
  /// <returns>A `System.Collections.Hashtable` that contains the typed serializers.</returns>
  public Hashtable TypedSerializers { get; }

  /// <summary>Gets the collection of methods that is used to write to a data stream.</summary>
  /// <returns>A `System.Collections.Hashtable` that contains the methods.</returns>
  public Hashtable WriteMethods { get; }

  /// <summary>Gets the XML writer object for the serializer.</summary>
  /// <returns>An `System.Xml.Serialization.XmlSerializationWriter` that is used to write to an XML data stream or document.</returns>
  public XmlSerializationWriter Writer { get; }

  /// <summary>Gets a value that determines whether a type can be serialized.</summary>
  /// <param name="type">The type to be serialized.</param>
  /// <returns>`true` if the type can be serialized; otherwise, `false`.</returns>
  public bool CanSerialize(Type type);

  /// <summary>Returns a serializer for the specified type.</summary>
  /// <param name="type">The type to be serialized.</param>
  /// <returns>An instance of a type derived from the `System.Xml.Serialization.XmlSerializer` class.</returns>
  public XmlSerializer GetSerializer(Type type);
}
