using System.Reflection.Metadata;

/// <summary>Represents a method (definition, reference, or standalone) or property signature. In the case of properties, the signature matches that of a getter with a distinguishing `System.Reflection.Metadata.SignatureHeader`.</summary>
public struct MethodSignature<TType> {

  /// <summary>Gets the number of generic type parameters for the method.</summary>
  /// <returns>The number of generic type parameters, or 0 for non-generic methods.</returns>
  public int GenericParameterCount { get; }

  /// <summary>Gets the information in the leading byte of the signature (kind, calling convention, flags).</summary>
  /// <returns>The header signature.</returns>
  public SignatureHeader Header { get; }

  /// <summary>Gets the method's parameter types.</summary>
  /// <returns>An immutable collection of parameter types.</returns>
  public ImmutableArray<TType> ParameterTypes { get; }

  /// <summary>Gets the number of parameters that are required for the method.</summary>
  /// <returns>The number of required parameters.</returns>
  public int RequiredParameterCount { get; }

  /// <summary>Gets the return type of the method.</summary>
  /// <returns>The return type.</returns>
  public TType ReturnType { get; }

  /// <summary>Initializes a new instance of the `System.Reflection.Metadata.MethodSignature` structure using the specified header, return type, and parameter information.</summary>
  /// <param name="header">The information in the leading byte of the signature (kind, calling convention, flags).</param>
  /// <param name="returnType">The return type of the method.</param>
  /// <param name="requiredParameterCount">The number of required parameters.</param>
  /// <param name="genericParameterCount">The number of generic type parameters.</param>
  /// <param name="parameterTypes">The parameter types.</param>
  public MethodSignature(SignatureHeader header, TType returnType, int requiredParameterCount, int genericParameterCount, ImmutableArray<TType> parameterTypes);
}
