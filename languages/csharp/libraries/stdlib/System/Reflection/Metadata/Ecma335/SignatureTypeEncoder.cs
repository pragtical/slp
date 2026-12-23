using System.Reflection.Metadata.Ecma335;

/// <summary>Encodes a type in a signature.</summary>
public struct SignatureTypeEncoder {

  /// <summary>The `System.Reflection.Metadata.BlobBuilder` where the signature is written to.</summary>
  public BlobBuilder Builder { get; }

  /// <summary>Creates a `System.Reflection.Metadata.Ecma335.SignatureTypeEncoder`.</summary>
  /// <param name="builder">The `System.Reflection.Metadata.BlobBuilder` where the signature will be written.</param>
  public SignatureTypeEncoder(BlobBuilder builder);

  /// <summary>Encodes an array type.</summary>
  /// <param name="elementType">Called first, to encode the type of the element.</param>
  /// <param name="arrayShape">Called second, to encode the shape of the array.</param>
  /// <exception cref="T:System.ArgumentNullException">`elementType` or `arrayShape` is `null`.</exception>
  public void Array(Action<SignatureTypeEncoder> elementType, Action<ArrayShapeEncoder> arrayShape);

  /// <summary>Encodes an array type. Returns a pair of encoders that must be used in the order they appear in the parameter list.</summary>
  /// <param name="elementType">Use first, to encode the type of the element.</param>
  /// <param name="arrayShape">Use second, to encode the shape of the array.</param>
  public void Array(out SignatureTypeEncoder elementType, out ArrayShapeEncoder arrayShape);

  /// <summary>Encodes `System.Boolean`.</summary>
  public void Boolean();

  /// <summary>Encodes `System.Byte`.</summary>
  public void Byte();

  /// <summary>Encodes `System.Char`.</summary>
  public void Char();

  /// <summary>Starts a signature of a type with custom modifiers.</summary>
  public CustomModifiersEncoder CustomModifiers();

  /// <summary>Encodes `System.Double`.</summary>
  public void Double();

  /// <summary>Starts a function pointer signature.</summary>
  /// <param name="convention">Calling convention.</param>
  /// <param name="attributes">Function pointer attributes.</param>
  /// <param name="genericParameterCount">Generic parameter count.</param>
  /// <exception cref="T:System.ArgumentException">`attributes` is invalid.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`genericParameterCount` is not in range [0, 0xffff].</exception>
  public MethodSignatureEncoder FunctionPointer(SignatureCallingConvention convention = 0, FunctionPointerAttributes attributes = 0, int genericParameterCount = 0);

  /// <summary>Starts a generic instantiation signature.</summary>
  /// <param name="genericType">`System.Reflection.Metadata.TypeDefinitionHandle` or `System.Reflection.Metadata.TypeReferenceHandle`.</param>
  /// <param name="genericArgumentCount">Generic argument count.</param>
  /// <param name="isValueType">`true` to mark the type as value type, `false` to mark it as a reference type in the signature.</param>
  /// <exception cref="T:System.ArgumentException">`genericType` doesn't have the expected handle kind.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`genericArgumentCount` is not in range [1, 0xffff].</exception>
  public GenericTypeArgumentsEncoder GenericInstantiation(EntityHandle genericType, int genericArgumentCount, bool isValueType);

  /// <summary>Encodes a reference to type parameter of a containing generic method.</summary>
  /// <param name="parameterIndex">Parameter index.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`parameterIndex` is not in range [0, 0xffff].</exception>
  public void GenericMethodTypeParameter(int parameterIndex);

  /// <summary>Encodes a reference to type parameter of a containing generic type.</summary>
  /// <param name="parameterIndex">Parameter index.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`parameterIndex` is not in range [0, 0xffff].</exception>
  public void GenericTypeParameter(int parameterIndex);

  /// <summary>Encodes `System.Int16`.</summary>
  public void Int16();

  /// <summary>Encodes `System.Int32`.</summary>
  public void Int32();

  /// <summary>Encodes `System.Int64`.</summary>
  public void Int64();

  /// <summary>Encodes `System.IntPtr`.</summary>
  public void IntPtr();

  /// <summary>Encodes `System.Object`.</summary>
  public void Object();

  /// <summary>Starts pointer signature.</summary>
  public SignatureTypeEncoder Pointer();

  /// <summary>Writes primitive type code.</summary>
  /// <param name="type">Any primitive type code except for `System.Reflection.Metadata.PrimitiveTypeCode.TypedReference` and `System.Reflection.Metadata.PrimitiveTypeCode.Void`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`type` is not valid in this context.</exception>
  public void PrimitiveType(PrimitiveTypeCode type);

  /// <summary>Encodes `System.SByte`.</summary>
  public void SByte();

  /// <summary>Encodes `System.Single`.</summary>
  public void Single();

  /// <summary>Encodes `System.String`.</summary>
  public void String();

  /// <summary>Starts SZ array (vector) signature.</summary>
  public SignatureTypeEncoder SZArray();

  /// <summary>Encodes a reference to a type.</summary>
  /// <param name="type">`System.Reflection.Metadata.TypeDefinitionHandle` or `System.Reflection.Metadata.TypeReferenceHandle`.</param>
  /// <param name="isValueType">`true` to mark the type as value type, `false` to mark it as a reference type in the signature.</param>
  /// <exception cref="T:System.ArgumentException">`type` doesn't have the expected handle kind.</exception>
  public void Type(EntityHandle type, bool isValueType);

  /// <summary>Encodes `System.TypedReference`.</summary>
  public void TypedReference();

  /// <summary>Encodes `System.UInt16`.</summary>
  public void UInt16();

  /// <summary>Encodes `System.UInt32`.</summary>
  public void UInt32();

  /// <summary>Encodes `System.UInt64`.</summary>
  public void UInt64();

  /// <summary>Encodes `System.UIntPtr`.</summary>
  public void UIntPtr();

  /// <summary>Encodes a void pointer (`void*`).</summary>
  public void VoidPointer();
}
