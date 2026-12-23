using System.Reflection.Metadata.Ecma335;

/// <summary>Use `ParametersEncoder` from `System.Reflection.Metadata.Ecma335.ParametersEncoder`.</summary>
public struct ParametersEncoder {

  /// <summary>Access the `BlobBuilder` property `ParametersEncoder.Builder`.</summary>
  public BlobBuilder Builder { get; }

  /// <summary>Access the `bool` property `ParametersEncoder.HasVarArgs`.</summary>
  public bool HasVarArgs { get; }

  /// <summary>Call `new ParametersEncoder(builder, hasVarArgs)`.</summary>
  public ParametersEncoder(BlobBuilder builder, bool hasVarArgs = false);

  /// <summary>Call `AddParameter()` to obtain a `ParameterTypeEncoder` value.</summary>
  public ParameterTypeEncoder AddParameter();

  /// <summary>Call `StartVarArgs()` to obtain a `ParametersEncoder` value.</summary>
  public ParametersEncoder StartVarArgs();
}
