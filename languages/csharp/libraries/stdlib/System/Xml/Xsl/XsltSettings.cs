using System.Xml.Xsl;

/// <summary>Specifies the XSLT features to support during execution of the XSLT style sheet.</summary>
public class XsltSettings {

  /// <summary>Gets an `System.Xml.Xsl.XsltSettings` object with default settings. Support for the XSLT `document()` function and embedded script blocks is disabled.</summary>
  /// <returns>An `System.Xml.Xsl.XsltSettings` object with the `System.Xml.Xsl.XsltSettings.EnableDocumentFunction` and `System.Xml.Xsl.XsltSettings.EnableScript` properties set to `false`.</returns>
  public static XsltSettings Default { get; }

  /// <summary>Gets or sets a value indicating whether to enable support for the XSLT `document()` function.</summary>
  /// <returns>`true` to support the XSLT `document()` function; otherwise, `false`. The default is `false`.</returns>
  public bool EnableDocumentFunction { get; set; }

  /// <summary>Gets or sets a value indicating whether to enable support for embedded script blocks.</summary>
  /// <returns>`true` to support script blocks in XSLT style sheets; otherwise, `false`. The default is `false`.</returns>
  public bool EnableScript { get; set; }

  /// <summary>Gets an `System.Xml.Xsl.XsltSettings` object that enables support for the XSLT `document()` function and embedded script blocks.</summary>
  /// <returns>An `System.Xml.Xsl.XsltSettings` object with the `System.Xml.Xsl.XsltSettings.EnableDocumentFunction` and `System.Xml.Xsl.XsltSettings.EnableScript` properties set to `true`.</returns>
  public static XsltSettings TrustedXslt { get; }

  /// <summary>Initializes a new instance of the `System.Xml.Xsl.XsltSettings` class with default settings.</summary>
  public XsltSettings();

  /// <summary>Initializes a new instance of the `System.Xml.Xsl.XsltSettings` class with the specified settings.</summary>
  /// <param name="enableDocumentFunction">`true` to enable support for the XSLT `document()` function; otherwise, `false`.</param>
  /// <param name="enableScript">`true` to enable support for embedded scripts blocks; otherwise, `false`.</param>
  public XsltSettings(bool enableDocumentFunction, bool enableScript);
}
