using System.Reflection.Metadata;

/// <summary>Specifies the signature kind. The underlying values of the fields in this type correspond to the representation in the leading signature byte represented by a `System.Reflection.Metadata.SignatureHeader` structure.</summary>
public enum SignatureKind {

  /// <summary>A method reference, method definition, or standalone method signature.</summary>
  Method,

  /// <summary>A field signature.</summary>
  Field,

  /// <summary>A local variables signature.</summary>
  LocalVariables,

  /// <summary>A property signature.</summary>
  Property,

  /// <summary>A method specification signature.</summary>
  MethodSpecification,
}
