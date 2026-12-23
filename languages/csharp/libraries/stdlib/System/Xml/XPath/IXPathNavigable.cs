using System.Xml.XPath;

/// <summary>Provides an accessor to the `System.Xml.XPath.XPathNavigator` class.</summary>
public interface IXPathNavigable {

  /// <summary>Returns a new `System.Xml.XPath.XPathNavigator` object.</summary>
  /// <returns>An `System.Xml.XPath.XPathNavigator` object.</returns>
  public XPathNavigator CreateNavigator();
}
