using System.Runtime.CompilerServices;

/// <summary>Specifies the kind of target to which an `System.Runtime.CompilerServices.UnsafeAccessorAttribute` is providing access.</summary>
public enum UnsafeAccessorKind {

  /// <summary>Provide access to a constructor.</summary>
  Constructor,

  /// <summary>Provide access to a method.</summary>
  Method,

  /// <summary>Provide access to a static method.</summary>
  StaticMethod,

  /// <summary>Provide access to a field.</summary>
  Field,

  /// <summary>Provide access to a static field.</summary>
  StaticField,
}
