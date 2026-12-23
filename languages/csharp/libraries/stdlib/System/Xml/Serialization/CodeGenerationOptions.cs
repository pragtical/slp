using System.Xml.Serialization;

/// <summary>Specifies various options to use when generating .NET types for use with an XML Web Service.</summary>
public enum CodeGenerationOptions {

  /// <summary>Represents primitive types by fields and primitive types by `System` namespace types.</summary>
  None,

  /// <summary>Represents primitive types by properties.</summary>
  GenerateProperties,

  /// <summary>Creates events for the asynchronous invocation of Web methods.</summary>
  GenerateNewAsync,

  /// <summary>Creates Begin and End methods for the asynchronous invocation of Web methods.</summary>
  GenerateOldAsync,

  /// <summary>Generates explicitly ordered serialization code as specified through the `Order` property of the `System.Xml.Serialization.XmlAnyElementAttribute`, `System.Xml.Serialization.XmlArrayAttribute`, and `System.Xml.Serialization.XmlElementAttribute` attributes.</summary>
  GenerateOrder,

  /// <summary>Enables data binding.</summary>
  EnableDataBinding,
}
