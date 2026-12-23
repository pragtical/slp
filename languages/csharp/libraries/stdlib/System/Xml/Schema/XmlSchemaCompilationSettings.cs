using System.Xml.Schema;

/// <summary>Provides schema compilation options for the `System.Xml.Schema.XmlSchemaSet` class This class cannot be inherited.</summary>
public class XmlSchemaCompilationSettings {

  /// <summary>Gets or sets a value indicating whether the `System.Xml.Schema.XmlSchemaSet` should check for Unique Particle Attribution (UPA) violations.</summary>
  /// <returns>`true` if the `System.Xml.Schema.XmlSchemaSet` should check for Unique Particle Attribution (UPA) violations; otherwise, `false`. The default is `true`.</returns>
  public bool EnableUpaCheck { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaCompilationSettings` class.</summary>
  public XmlSchemaCompilationSettings();
}
