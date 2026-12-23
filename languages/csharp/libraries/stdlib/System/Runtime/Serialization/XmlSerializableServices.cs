using System.Runtime.Serialization;

/// <summary>Contains methods for reading and writing XML.</summary>
public class XmlSerializableServices {

  /// <summary>Generates a default schema type given the specified type name and adds it to the specified schema set.</summary>
  /// <param name="schemas">An `System.Xml.Schema.XmlSchemaSet` to add the generated schema type to.</param>
  /// <param name="typeQName">An `System.Xml.XmlQualifiedName` that specifies the type name to assign the schema to.</param>
  /// <exception cref="T:System.ArgumentNullException">The `schemas` or `typeQName` argument is `null`.</exception>
  public static void AddDefaultSchema(XmlSchemaSet schemas, XmlQualifiedName typeQName);

  /// <summary>Reads a set of XML nodes from the specified reader and returns the result.</summary>
  /// <param name="xmlReader">An `System.Xml.XmlReader` used for reading.</param>
  /// <exception cref="T:System.ArgumentNullException">The `xmlReader` argument is `null`.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">While reading, a `null` node was encountered.</exception>
  /// <returns>An array of type `System.Xml.XmlNode`.</returns>
  public static XmlNode[] ReadNodes(XmlReader xmlReader);

  /// <summary>Writes the supplied nodes using the specified writer.</summary>
  /// <param name="xmlWriter">An `System.Xml.XmlWriter` used for writing.</param>
  /// <param name="nodes">An array of type `System.Xml.XmlNode` to write.</param>
  /// <exception cref="T:System.ArgumentNullException">The `xmlWriter` argument is `null`.</exception>
  public static void WriteNodes(XmlWriter xmlWriter, XmlNode[] nodes);
}
