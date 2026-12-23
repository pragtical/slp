using System.Reflection.Metadata;

/// <summary>Use `MethodDefinition` from `System.Reflection.Metadata.MethodDefinition`.</summary>
public struct MethodDefinition {

  /// <summary>Access the `MethodAttributes` property `MethodDefinition.Attributes`.</summary>
  public MethodAttributes Attributes { get; }

  /// <summary>Access the `MethodImplAttributes` property `MethodDefinition.ImplAttributes`.</summary>
  public MethodImplAttributes ImplAttributes { get; }

  /// <summary>Access the `StringHandle` property `MethodDefinition.Name`.</summary>
  public StringHandle Name { get; }

  /// <summary>Access the `int` property `MethodDefinition.RelativeVirtualAddress`.</summary>
  public int RelativeVirtualAddress { get; }

  /// <summary>Access the `BlobHandle` property `MethodDefinition.Signature`.</summary>
  public BlobHandle Signature { get; }

  /// <summary>Call `DecodeSignature(provider, genericContext)` to obtain a `MethodSignature&lt;TType&gt;` value.</summary>
  public MethodSignature<TType> DecodeSignature<TType,TGenericContext>(ISignatureTypeProvider<TType,TGenericContext> provider, TGenericContext genericContext);

  /// <summary>Call `GetCustomAttributes()` to obtain a `CustomAttributeHandleCollection` value.</summary>
  public CustomAttributeHandleCollection GetCustomAttributes();

  /// <summary>Call `GetDeclarativeSecurityAttributes()` to obtain a `DeclarativeSecurityAttributeHandleCollection` value.</summary>
  public DeclarativeSecurityAttributeHandleCollection GetDeclarativeSecurityAttributes();

  /// <summary>Returns a handle to the type that declares this method.</summary>
  public TypeDefinitionHandle GetDeclaringType();

  /// <summary>Call `GetGenericParameters()` to obtain a `GenericParameterHandleCollection` value.</summary>
  public GenericParameterHandleCollection GetGenericParameters();

  /// <summary>Call `GetImport()` to obtain a `MethodImport` value.</summary>
  public MethodImport GetImport();

  /// <summary>Call `GetParameters()` to obtain a `ParameterHandleCollection` value.</summary>
  public ParameterHandleCollection GetParameters();
}
