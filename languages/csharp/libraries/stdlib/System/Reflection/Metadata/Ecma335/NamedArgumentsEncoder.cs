using System.Reflection.Metadata.Ecma335;

/// <summary>Use `NamedArgumentsEncoder` from `System.Reflection.Metadata.Ecma335.NamedArgumentsEncoder`.</summary>
public struct NamedArgumentsEncoder {

  /// <summary>Access the `BlobBuilder` property `NamedArgumentsEncoder.Builder`.</summary>
  public BlobBuilder Builder { get; }

  /// <summary>Initializes a new instance of the `System.Reflection.Metadata.Ecma335.NamedArgumentsEncoder` structure.</summary>
  /// <param name="builder">A builder for encoding the named argument.</param>
  public NamedArgumentsEncoder(BlobBuilder builder);

  /// <summary>Encodes a named argument (a field or property).</summary>
  /// <param name="isField">`true` to encode a field, `false` to encode a property.</param>
  /// <param name="type">The method to call first to encode the type of the argument.</param>
  /// <param name="name">The method to call second to encode the name of the field or property.</param>
  /// <param name="literal">The method to call third to encode the literal value of the argument.</param>
  /// <exception cref="T:System.ArgumentNullException">`type`, `name` or `literal` is `null`.</exception>
  public void AddArgument(bool isField, Action<NamedArgumentTypeEncoder> type, Action<NameEncoder> name, Action<LiteralEncoder> literal);

  /// <summary>Encodes a named argument (a field or property) and returns three encoders that must be used in the order they appear in the parameter list.</summary>
  /// <param name="isField">`true` to encode a field, `false` to encode a property.</param>
  /// <param name="type">The method to call first to encode the type of the argument.</param>
  /// <param name="name">The method to call second to encode the name of the field or property.</param>
  /// <param name="literal">The method to call third to encode the literal value of the argument.</param>
  public void AddArgument(bool isField, out NamedArgumentTypeEncoder type, out NameEncoder name, out LiteralEncoder literal);
}
