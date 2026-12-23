using System.Xml.Schema;

/// <summary>Abstract class for all facets that are used when simple types are derived by restriction.</summary>
public class XmlSchemaFacet : XmlSchemaAnnotated {

  /// <summary>Gets or sets information that indicates that this facet is fixed.</summary>
  /// <returns>If `true`, value is fixed; otherwise, `false`. The default is `false`. Optional.</returns>
  public bool IsFixed { get; set; }

  /// <summary>Gets or sets the `value` attribute of the facet.</summary>
  /// <returns>The value attribute.</returns>
  public string Value { get; set; }
}
