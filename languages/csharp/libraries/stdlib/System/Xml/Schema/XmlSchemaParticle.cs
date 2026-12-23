using System.Xml.Schema;

/// <summary>Abstract class for that is the base class for all particle types (e.g. `System.Xml.Schema.XmlSchemaAny`).</summary>
public class XmlSchemaParticle : XmlSchemaAnnotated {

  /// <summary>Gets or sets the maximum number of times the particle can occur.</summary>
  /// <returns>The maximum number of times the particle can occur. The default is 1.</returns>
  public decimal MaxOccurs { get; set; }

  /// <summary>Gets or sets the number as a string value. Maximum number of times the particle can occur.</summary>
  /// <returns>The number as a string value. `String.Empty` indicates that `MaxOccurs` is equal to the default value. The default is a null reference.</returns>
  public string MaxOccursString { get; set; }

  /// <summary>Gets or sets the minimum number of times the particle can occur.</summary>
  /// <returns>The minimum number of times the particle can occur. The default is 1.</returns>
  public decimal MinOccurs { get; set; }

  /// <summary>Gets or sets the number as a string value. The minimum number of times the particle can occur.</summary>
  /// <returns>The number as a string value. `String.Empty` indicates that `MinOccurs` is equal to the default value. The default is a null reference.</returns>
  public string MinOccursString { get; set; }
}
