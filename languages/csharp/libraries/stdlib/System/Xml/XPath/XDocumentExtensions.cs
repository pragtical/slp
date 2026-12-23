using System.Xml.XPath;

/// <summary>Extends the `System.Xml.Linq.XDocument` class by providing a method for navigating and editing an XML node.</summary>
public class XDocumentExtensions {

  /// <summary>Returns an accessor that allows you to navigate and edit the specified `System.Xml.Linq.XNode`.</summary>
  /// <param name="node">The XML node to navigate.</param>
  /// <returns>An interface that provides an accessor to the `System.Xml.XPath.XPathNavigator` class.</returns>
  public static IXPathNavigable ToXPathNavigable(XNode node);
}
