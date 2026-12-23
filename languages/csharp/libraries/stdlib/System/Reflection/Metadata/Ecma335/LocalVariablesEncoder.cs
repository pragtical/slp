using System.Reflection.Metadata.Ecma335;

/// <summary>Use `LocalVariablesEncoder` from `System.Reflection.Metadata.Ecma335.LocalVariablesEncoder`.</summary>
public struct LocalVariablesEncoder {

  /// <summary>Access the `BlobBuilder` property `LocalVariablesEncoder.Builder`.</summary>
  public BlobBuilder Builder { get; }

  /// <summary>Call `new LocalVariablesEncoder(builder)`.</summary>
  public LocalVariablesEncoder(BlobBuilder builder);

  /// <summary>Call `AddVariable()` to obtain a `LocalVariableTypeEncoder` value.</summary>
  public LocalVariableTypeEncoder AddVariable();
}
