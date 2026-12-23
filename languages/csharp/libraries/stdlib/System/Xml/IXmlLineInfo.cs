using System.Xml;

/// <summary>Provides an interface to enable a class to return line and position information.</summary>
public interface IXmlLineInfo {

  /// <summary>Gets the current line number.</summary>
  /// <returns>The current line number or 0 if no line information is available (for example, `System.Xml.IXmlLineInfo.HasLineInfo` returns `false`).</returns>
  public int LineNumber { get; }

  /// <summary>Gets the current line position.</summary>
  /// <returns>The current line position or 0 if no line information is available (for example, `System.Xml.IXmlLineInfo.HasLineInfo` returns `false`).</returns>
  public int LinePosition { get; }

  /// <summary>Gets a value indicating whether the class can return line information.</summary>
  /// <returns>`true` if `System.Xml.IXmlLineInfo.LineNumber` and `System.Xml.IXmlLineInfo.LinePosition` can be provided; otherwise, `false`.</returns>
  public bool HasLineInfo();
}
