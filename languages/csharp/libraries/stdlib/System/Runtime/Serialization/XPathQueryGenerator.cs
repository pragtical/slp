using System.Runtime.Serialization;

/// <summary>When given a class representing a data contract, and metadata representing a member of the contract, produces an XPath query for the member.</summary>
public class XPathQueryGenerator {

  /// <summary>Creates an XPath from a data contract using the specified contract data type, array of metadata elements, the top level element, and namespaces.</summary>
  /// <param name="type">The type that represents a data contract.</param>
  /// <param name="pathToMember">The metadata, generated using the `erload:System.Type.GetMember` method of the `System.Type` class, that points to the specific data member used to generate the query.</param>
  /// <param name="rootElementXpath">The top level element in the xpath.</param>
  /// <param name="namespaces">The XML namespaces and their prefixes found in the data contract.</param>
  /// <returns>`System.String` The XPath generated from the type and member data.</returns>
  public static string CreateFromDataContractSerializer(Type type, MemberInfo[] pathToMember, StringBuilder rootElementXpath, out XmlNamespaceManager namespaces);

  /// <summary>Creates an XPath from a data contract using the specified data contract type, array of metadata elements, and namespaces.</summary>
  /// <param name="type">The type that represents a data contract.</param>
  /// <param name="pathToMember">The metadata, generated using the `erload:System.Type.GetMember` method of the `System.Type` class, that points to the specific data member used to generate the query.</param>
  /// <param name="namespaces">The XML namespaces and their prefixes found in the data contract.</param>
  /// <returns>`System.String` The XPath generated from the type and member data.</returns>
  public static string CreateFromDataContractSerializer(Type type, MemberInfo[] pathToMember, out XmlNamespaceManager namespaces);
}
