using System.Xml;

/// <summary>Enables a class to return an `System.Xml.XmlNode` from the current context or position.</summary>
public interface IHasXmlNode {

  /// <summary>Returns the `System.Xml.XmlNode` for the current position.</summary>
  /// <returns>The `XmlNode` for the current position.</returns>
  public XmlNode GetNode();
}
