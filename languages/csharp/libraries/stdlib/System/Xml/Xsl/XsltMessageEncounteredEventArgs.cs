using System.Xml.Xsl;

/// <summary>Provides data for the `System.Xml.Xsl.XsltArgumentList.XsltMessageEncountered` event.</summary>
public class XsltMessageEncounteredEventArgs : EventArgs {

  /// <summary>Gets the contents of the `xsl:message` element.</summary>
  /// <returns>The contents of the `xsl:message` element.</returns>
  public string Message { get; }
}
