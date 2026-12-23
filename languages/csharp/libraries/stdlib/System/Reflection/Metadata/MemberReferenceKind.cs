using System.Reflection.Metadata;

/// <summary>Specifies constants that indicate whether a `System.Reflection.Metadata.MemberReference` references a method or field.</summary>
public enum MemberReferenceKind {

  /// <summary>The `System.Reflection.Metadata.MemberReference` references a method.</summary>
  Method,

  /// <summary>The `System.Reflection.Metadata.MemberReference` references a field.</summary>
  Field,
}
