using System.Security.Cryptography;

/// <summary>Specifies Cryptography Next Generation (CNG) key property options.</summary>
public enum CngPropertyOptions {

  /// <summary>The property should be persisted.</summary>
  Persist,

  /// <summary>The referenced property has no options.</summary>
  None,

  /// <summary>The property is not specified by CNG. Use this option to avoid future name conflicts with CNG properties.</summary>
  CustomProperty,
}
