using System.Reflection.Metadata.Ecma335;

/// <summary>Provides an encoder for method signatures.</summary>
public struct MethodSignatureEncoder {

  /// <summary>Access the `BlobBuilder` property `MethodSignatureEncoder.Builder`.</summary>
  public BlobBuilder Builder { get; }

  /// <summary>Access the `bool` property `MethodSignatureEncoder.HasVarArgs`.</summary>
  public bool HasVarArgs { get; }

  /// <summary>Call `new MethodSignatureEncoder(builder, hasVarArgs)`.</summary>
  public MethodSignatureEncoder(BlobBuilder builder, bool hasVarArgs);

  /// <summary>Encodes the provided return type and parameters.</summary>
  /// <param name="parameterCount">The number of parameters.</param>
  /// <param name="returnType">The method that is called first to encode the return type.</param>
  /// <param name="parameters">The method that is called second to encode the parameters.</param>
  /// <exception cref="T:System.ArgumentNullException">`returnType` or `parameters` is `null`.</exception>
  public void Parameters(int parameterCount, Action<ReturnTypeEncoder> returnType, Action<ParametersEncoder> parameters);

  /// <summary>Encodes the provided return type and parameters, which must be used in the order they appear in the parameter list.</summary>
  /// <param name="parameterCount">The number of parameters.</param>
  /// <param name="returnType">The method that is called first to encode the return types.</param>
  /// <param name="parameters">The method that is called second to encode the parameters.</param>
  public void Parameters(int parameterCount, out ReturnTypeEncoder returnType, out ParametersEncoder parameters);
}
