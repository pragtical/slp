using System.Reflection;

/// <summary>Use `MethodSemanticsAttributes` from `System.Reflection.MethodSemanticsAttributes`.</summary>
public enum MethodSemanticsAttributes {

  /// <summary>Used to modify the value of the property. CLS-compliant setters are named with the `set_` prefix.</summary>
  Setter,

  /// <summary>Reads the value of the property. CLS-compliant getters are named with get_ prefix.</summary>
  Getter,

  /// <summary>Other method for a property (not a getter or setter) or an event (not an adder, remover, or raiser).</summary>
  Other,

  /// <summary>Used to add a handler for an event. Corresponds to the `AddOn` flag in the Ecma 335 CLI specification. CLS-compliant adders are named the with `add_` prefix.</summary>
  Adder,

  /// <summary>Used to remove a handler for an event. Corresponds to the `RemoveOn` flag in the Ecma 335 CLI specification. CLS-compliant removers are named with the `remove_` prefix.</summary>
  Remover,

  /// <summary>Used to indicate that an event has occurred. Corresponds to the `Fire` flag in the Ecma 335 CLI specification. CLS-compliant raisers are named with the `raise_` prefix.</summary>
  Raiser,
}
