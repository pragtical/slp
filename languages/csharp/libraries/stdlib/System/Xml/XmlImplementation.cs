using System.Xml;

/// <summary>Defines the context for a set of `System.Xml.XmlDocument` objects.</summary>
public class XmlImplementation {

  /// <summary>Initializes a new instance of the `System.Xml.XmlImplementation` class.</summary>
  public XmlImplementation();

  /// <summary>Initializes a new instance of the `System.Xml.XmlImplementation` class with the `System.Xml.XmlNameTable` specified.</summary>
  /// <param name="nt">An `System.Xml.XmlNameTable` object.</param>
  public XmlImplementation(XmlNameTable nt);

  /// <summary>Creates a new `System.Xml.XmlDocument`.</summary>
  /// <returns>The new `XmlDocument` object.</returns>
  public XmlDocument CreateDocument();

  /// <summary>Tests if the Document Object Model (DOM) implementation implements a specific feature.</summary>
  /// <param name="strFeature">The package name of the feature to test. This name is not case-sensitive.</param>
  /// <param name="strVersion">This is the version number of the package name to test. If the version is not specified (`null`), supporting any version of the feature causes the method to return `true`.</param>
  /// <returns>`true` if the feature is implemented in the specified version; otherwise, `false`. The following table shows the combinations that cause `HasFeature` to return `true`. ``` strFeature`` strVersion```` XML`` 1.0```` XML`` 2.0```</returns>
  public bool HasFeature(string strFeature, string strVersion);
}
