using System.Xml.Schema;

/// <summary>Provides different methods for preventing derivation.</summary>
public enum XmlSchemaDerivationMethod {

  /// <summary>Override default derivation method to allow any derivation.</summary>
  Empty,

  /// <summary>Refers to derivations by `Substitution`.</summary>
  Substitution,

  /// <summary>Refers to derivations by `Extension`.</summary>
  Extension,

  /// <summary>Refers to derivations by `Restriction`.</summary>
  Restriction,

  /// <summary>Refers to derivations by `List`.</summary>
  List,

  /// <summary>Refers to derivations by `Union`.</summary>
  Union,

  /// <summary>`#all`. Refers to all derivation methods.</summary>
  All,

  /// <summary>Accepts the default derivation method.</summary>
  None,
}
