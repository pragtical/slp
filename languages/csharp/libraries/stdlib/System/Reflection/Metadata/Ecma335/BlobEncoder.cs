using System.Reflection.Metadata.Ecma335;

/// <summary>Use `BlobEncoder` from `System.Reflection.Metadata.Ecma335.BlobEncoder`.</summary>
public struct BlobEncoder {

  /// <summary>Access the `BlobBuilder` property `BlobEncoder.Builder`.</summary>
  public BlobBuilder Builder { get; }

  /// <summary>Call `new BlobEncoder(builder)`.</summary>
  public BlobEncoder(BlobBuilder builder);

  /// <summary>Encodes custom attribute signature blob.</summary>
  /// <param name="fixedArguments">Called first, to encode fixed arguments.</param>
  /// <param name="namedArguments">Called second, to encode named arguments.</param>
  /// <exception cref="T:System.ArgumentNullException">`fixedArguments` or `namedArguments` is `null`.</exception>
  public void CustomAttributeSignature(Action<FixedArgumentsEncoder> fixedArguments, Action<CustomAttributeNamedArgumentsEncoder> namedArguments);

  /// <summary>Encodes custom attribute signature blob. Returns a pair of encoders that must be used in the order they appear in the parameter list.</summary>
  /// <param name="fixedArguments">Use first, to encode fixed arguments.</param>
  /// <param name="namedArguments">Use second, to encode named arguments.</param>
  public void CustomAttributeSignature(out FixedArgumentsEncoder fixedArguments, out CustomAttributeNamedArgumentsEncoder namedArguments);

  /// <summary>Encodes Field Signature blob, with additional support for encoding ref fields, custom modifiers and typed references.</summary>
  /// <returns>Encoder of the field type.</returns>
  public FieldTypeEncoder Field();

  /// <summary>Encodes field signature blob.</summary>
  /// <returns>Encoder of the field type.</returns>
  public SignatureTypeEncoder FieldSignature();

  /// <summary>Encodes local variable signature.</summary>
  /// <param name="variableCount">Number of local variables.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`variableCount` is not in range [0, 0x1fffffff].</exception>
  /// <returns>Encoder of a sequence of local variables.</returns>
  public LocalVariablesEncoder LocalVariableSignature(int variableCount);

  /// <summary>Encodes method signature blob.</summary>
  /// <param name="convention">Calling convention.</param>
  /// <param name="genericParameterCount">Number of generic parameters.</param>
  /// <param name="isInstanceMethod">`true` to encode an instance method signature, `false` to encode a static method signature.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`genericParameterCount` is not in range [0, 0xffff].</exception>
  /// <returns>An encoder of the rest of the signature including return value and parameters.</returns>
  public MethodSignatureEncoder MethodSignature(SignatureCallingConvention convention = 0, int genericParameterCount = 0, bool isInstanceMethod = false);

  /// <summary>Encodes method specification signature blob.</summary>
  /// <param name="genericArgumentCount">Number of generic arguments.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`genericArgumentCount` is not in range [0, 0xffff].</exception>
  /// <returns>Encoder of generic arguments.</returns>
  public GenericTypeArgumentsEncoder MethodSpecificationSignature(int genericArgumentCount);

  /// <summary>Encodes permission set arguments.</summary>
  /// <param name="argumentCount">Number of arguments in the set.</param>
  /// <returns>Encoder of the arguments of the set.</returns>
  public NamedArgumentsEncoder PermissionSetArguments(int argumentCount);

  /// <summary>Encodes a permission set blob.</summary>
  /// <param name="attributeCount">Number of attributes in the set.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`attributeCount` is not in range [0, 0x1fffffff].</exception>
  /// <returns>Permission set encoder.</returns>
  public PermissionSetEncoder PermissionSetBlob(int attributeCount);

  /// <summary>Encodes property signature blob.</summary>
  /// <param name="isInstanceProperty">`true` to encode an instance property signature, `false` to encode a static property signature.</param>
  /// <returns>An encoder of the rest of the signature including return value and parameters, which has the same structure as method signature.</returns>
  public MethodSignatureEncoder PropertySignature(bool isInstanceProperty = false);

  /// <summary>Encodes type specification signature.</summary>
  /// <returns>Type encoder of the structured type represented by the type specification (it shall not encode a primitive type).</returns>
  public SignatureTypeEncoder TypeSpecificationSignature();
}
