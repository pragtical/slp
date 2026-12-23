using System.Reflection.Metadata.Ecma335;

/// <summary>Use `CustomModifiersEncoder` from `System.Reflection.Metadata.Ecma335.CustomModifiersEncoder`.</summary>
public struct CustomModifiersEncoder {

  /// <summary>Access the `BlobBuilder` property `CustomModifiersEncoder.Builder`.</summary>
  public BlobBuilder Builder { get; }

  /// <summary>Call `new CustomModifiersEncoder(builder)`.</summary>
  public CustomModifiersEncoder(BlobBuilder builder);

  /// <summary>Encodes a custom modifier.</summary>
  /// <param name="type">`System.Reflection.Metadata.TypeDefinitionHandle`, `System.Reflection.Metadata.TypeReferenceHandle` or `System.Reflection.Metadata.TypeSpecificationHandle`.</param>
  /// <param name="isOptional">Is optional modifier.</param>
  /// <exception cref="T:System.ArgumentException">`type` is `null` or of an unexpected kind.</exception>
  /// <returns>Encoder of subsequent modifiers.</returns>
  public CustomModifiersEncoder AddModifier(EntityHandle type, bool isOptional);
}
