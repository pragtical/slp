using System.Reflection.Metadata;

/// <summary>Indicates whether a `System.Reflection.Metadata.StandaloneSignature` represents a standalone method or local variable signature.</summary>
public enum StandaloneSignatureKind {

  /// <summary>The `System.Reflection.Metadata.StandaloneSignature` represents a standalone method signature.</summary>
  Method,

  /// <summary>The `System.Reflection.Metadata.MemberReference` references a local variable signature.</summary>
  LocalVariables,
}
