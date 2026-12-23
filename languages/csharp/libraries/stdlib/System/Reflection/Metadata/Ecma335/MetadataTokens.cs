using System.Reflection.Metadata.Ecma335;

/// <summary>Use `MetadataTokens` from `System.Reflection.Metadata.Ecma335.MetadataTokens`.</summary>
public class MetadataTokens {

  /// <summary>Maximum number of tables that can be present in Ecma335 metadata.</summary>
  public static int HeapCount;

  /// <summary>Maximum number of tables that can be present in Ecma335 metadata.</summary>
  public static int TableCount;

  /// <summary>Call `MetadataTokens.AssemblyFileHandle(rowNumber)` to obtain a `AssemblyFileHandle` value.</summary>
  public static AssemblyFileHandle AssemblyFileHandle(int rowNumber);

  /// <summary>Call `MetadataTokens.AssemblyReferenceHandle(rowNumber)` to obtain a `AssemblyReferenceHandle` value.</summary>
  public static AssemblyReferenceHandle AssemblyReferenceHandle(int rowNumber);

  /// <summary>Call `MetadataTokens.BlobHandle(offset)` to obtain a `BlobHandle` value.</summary>
  public static BlobHandle BlobHandle(int offset);

  /// <summary>Call `MetadataTokens.ConstantHandle(rowNumber)` to obtain a `ConstantHandle` value.</summary>
  public static ConstantHandle ConstantHandle(int rowNumber);

  /// <summary>Call `MetadataTokens.CustomAttributeHandle(rowNumber)` to obtain a `CustomAttributeHandle` value.</summary>
  public static CustomAttributeHandle CustomAttributeHandle(int rowNumber);

  /// <summary>Call `MetadataTokens.CustomDebugInformationHandle(rowNumber)` to obtain a `CustomDebugInformationHandle` value.</summary>
  public static CustomDebugInformationHandle CustomDebugInformationHandle(int rowNumber);

  /// <summary>Call `MetadataTokens.DeclarativeSecurityAttributeHandle(rowNumber)` to obtain a `DeclarativeSecurityAttributeHandle` value.</summary>
  public static DeclarativeSecurityAttributeHandle DeclarativeSecurityAttributeHandle(int rowNumber);

  /// <summary>Call `MetadataTokens.DocumentHandle(rowNumber)` to obtain a `DocumentHandle` value.</summary>
  public static DocumentHandle DocumentHandle(int rowNumber);

  /// <summary>Call `MetadataTokens.DocumentNameBlobHandle(offset)` to obtain a `DocumentNameBlobHandle` value.</summary>
  public static DocumentNameBlobHandle DocumentNameBlobHandle(int offset);

  /// <summary>Creates an entity handle from a token value.</summary>
  /// <exception cref="T:System.ArgumentException">`token` is not a valid metadata entity token.</exception>
  public static EntityHandle EntityHandle(int token);

  /// <summary>Creates an `System.Reflection.Metadata.EntityHandle` from a token value.</summary>
  /// <exception cref="T:System.ArgumentException">`tableIndex` is not a valid table index.</exception>
  public static EntityHandle EntityHandle(TableIndex tableIndex, int rowNumber);

  /// <summary>Call `MetadataTokens.EventDefinitionHandle(rowNumber)` to obtain a `EventDefinitionHandle` value.</summary>
  public static EventDefinitionHandle EventDefinitionHandle(int rowNumber);

  /// <summary>Call `MetadataTokens.ExportedTypeHandle(rowNumber)` to obtain a `ExportedTypeHandle` value.</summary>
  public static ExportedTypeHandle ExportedTypeHandle(int rowNumber);

  /// <summary>Call `MetadataTokens.FieldDefinitionHandle(rowNumber)` to obtain a `FieldDefinitionHandle` value.</summary>
  public static FieldDefinitionHandle FieldDefinitionHandle(int rowNumber);

  /// <summary>Call `MetadataTokens.GenericParameterConstraintHandle(rowNumber)` to obtain a `GenericParameterConstraintHandle` value.</summary>
  public static GenericParameterConstraintHandle GenericParameterConstraintHandle(int rowNumber);

  /// <summary>Call `MetadataTokens.GenericParameterHandle(rowNumber)` to obtain a `GenericParameterHandle` value.</summary>
  public static GenericParameterHandle GenericParameterHandle(int rowNumber);

  /// <summary>Gets the offset of metadata heap data that corresponds to the specified `handle`.</summary>
  /// <returns>Zero based offset, or -1 if `handle` can only be interpreted in a context of a specific `System.Reflection.Metadata.MetadataReader` or `System.Reflection.Metadata.Ecma335.MetadataBuilder`.</returns>
  public static int GetHeapOffset(BlobHandle handle);

  /// <summary>Gets the offset of metadata heap data that corresponds to the specified `handle`.</summary>
  /// <returns>1-based index into the #Guid heap. Unlike other heaps, which are essentially byte arrays, the #Guid heap is an array of 16-byte GUIDs.</returns>
  public static int GetHeapOffset(GuidHandle handle);

  /// <summary>Gets the offset of metadata heap data that corresponds to the specified `handle`.</summary>
  /// <returns>An offset in the corresponding heap, or -1 if `handle` can only be interpreted in a context of a specific `System.Reflection.Metadata.MetadataReader` or `System.Reflection.Metadata.Ecma335.MetadataBuilder`.</returns>
  public static int GetHeapOffset(Handle handle);

  /// <summary>Gets the offset of metadata heap data that corresponds to the specified `handle` in the context of `reader`.</summary>
  /// <exception cref="T:System.NotSupportedException">The operation is not supported for the specified `handle`.</exception>
  /// <exception cref="T:System.ArgumentException">The `handle` is invalid.</exception>
  /// <returns>Zero based offset, or -1 if `handle` isn't a metadata heap handle.</returns>
  public static int GetHeapOffset(MetadataReader reader, Handle handle);

  /// <summary>Gets the offset of metadata heap data that corresponds to the specified `handle`.</summary>
  /// <returns>Zero-based offset, or -1 if `handle` can only be interpreted in a context of a specific `System.Reflection.Metadata.MetadataReader` or `System.Reflection.Metadata.Ecma335.MetadataBuilder`.</returns>
  public static int GetHeapOffset(StringHandle handle);

  /// <summary>Gets the offset of metadata heap data that corresponds to the specified `handle`.</summary>
  /// <returns>Zero-based offset.</returns>
  public static int GetHeapOffset(UserStringHandle handle);

  /// <summary>Gets the row number of a metadata table entry that corresponds to the specified `handle`.</summary>
  /// <returns>One based row number, or -1 if `handle` can only be interpreted in a context of a specific `System.Reflection.Metadata.MetadataReader`. See `System.Reflection.Metadata.Ecma335.MetadataTokens.GetRowNumber(System.Reflection.Metadata.MetadataReader,System.Reflection.Metadata.EntityHandle)`.</returns>
  public static int GetRowNumber(EntityHandle handle);

  /// <summary>Gets the row number of a metadata table entry that corresponds to the specified `handle` in the context of `reader`.</summary>
  /// <exception cref="T:System.ArgumentException">The `handle` is not a valid metadata table handle.</exception>
  /// <returns>One based row number.</returns>
  public static int GetRowNumber(MetadataReader reader, EntityHandle handle);

  /// <summary>Gets the metadata token of the specified `handle`.</summary>
  /// <returns>Metadata token, or 0 if `handle` can only be interpreted in a context of a specific `System.Reflection.Metadata.MetadataReader`.</returns>
  public static int GetToken(EntityHandle handle);

  /// <summary>Gets the metadata token of the specified `handle`.</summary>
  /// <exception cref="T:System.ArgumentException">Handle represents a metadata entity that doesn't have a token. A token can only be retrieved for a metadata table handle or a heap handle of type `System.Reflection.Metadata.HandleKind.UserString`.</exception>
  /// <returns>Metadata token, or 0 if `handle` can only be interpreted in a context of a specific `System.Reflection.Metadata.MetadataReader`.</returns>
  public static int GetToken(Handle handle);

  /// <summary>Gets the metadata token of the specified `handle` in the context of `reader`.</summary>
  /// <exception cref="T:System.NotSupportedException">The operation is not supported for the specified `handle`.</exception>
  /// <returns>Metadata token.</returns>
  public static int GetToken(MetadataReader reader, EntityHandle handle);

  /// <summary>Gets the metadata token of the specified `handle` in the context of `reader`.</summary>
  /// <exception cref="T:System.ArgumentException">Handle represents a metadata entity that doesn't have a token. A token can only be retrieved for a metadata table handle or a heap handle of type `System.Reflection.Metadata.HandleKind.UserString`.</exception>
  /// <exception cref="T:System.NotSupportedException">The operation is not supported for the specified `handle`.</exception>
  /// <returns>Metadata token.</returns>
  public static int GetToken(MetadataReader reader, Handle handle);

  /// <summary>Call `MetadataTokens.GuidHandle(offset)` to obtain a `GuidHandle` value.</summary>
  public static GuidHandle GuidHandle(int offset);

  /// <summary>Creates a handle from a token value.</summary>
  /// <exception cref="T:System.ArgumentException">`token` is not a valid metadata token. It must encode a metadata table entity or an offset in the `System.Reflection.Metadata.HandleKind.UserString` heap.</exception>
  public static Handle Handle(int token);

  /// <summary>Creates an `System.Reflection.Metadata.EntityHandle` from a token value.</summary>
  /// <exception cref="T:System.ArgumentException">`tableIndex` is not a valid table index.</exception>
  public static EntityHandle Handle(TableIndex tableIndex, int rowNumber);

  /// <summary>Call `MetadataTokens.ImportScopeHandle(rowNumber)` to obtain a `ImportScopeHandle` value.</summary>
  public static ImportScopeHandle ImportScopeHandle(int rowNumber);

  /// <summary>Call `MetadataTokens.InterfaceImplementationHandle(rowNumber)` to obtain a `InterfaceImplementationHandle` value.</summary>
  public static InterfaceImplementationHandle InterfaceImplementationHandle(int rowNumber);

  /// <summary>Call `MetadataTokens.LocalConstantHandle(rowNumber)` to obtain a `LocalConstantHandle` value.</summary>
  public static LocalConstantHandle LocalConstantHandle(int rowNumber);

  /// <summary>Call `MetadataTokens.LocalScopeHandle(rowNumber)` to obtain a `LocalScopeHandle` value.</summary>
  public static LocalScopeHandle LocalScopeHandle(int rowNumber);

  /// <summary>Call `MetadataTokens.LocalVariableHandle(rowNumber)` to obtain a `LocalVariableHandle` value.</summary>
  public static LocalVariableHandle LocalVariableHandle(int rowNumber);

  /// <summary>Call `MetadataTokens.ManifestResourceHandle(rowNumber)` to obtain a `ManifestResourceHandle` value.</summary>
  public static ManifestResourceHandle ManifestResourceHandle(int rowNumber);

  /// <summary>Call `MetadataTokens.MemberReferenceHandle(rowNumber)` to obtain a `MemberReferenceHandle` value.</summary>
  public static MemberReferenceHandle MemberReferenceHandle(int rowNumber);

  /// <summary>Call `MetadataTokens.MethodDebugInformationHandle(rowNumber)` to obtain a `MethodDebugInformationHandle` value.</summary>
  public static MethodDebugInformationHandle MethodDebugInformationHandle(int rowNumber);

  /// <summary>Call `MetadataTokens.MethodDefinitionHandle(rowNumber)` to obtain a `MethodDefinitionHandle` value.</summary>
  public static MethodDefinitionHandle MethodDefinitionHandle(int rowNumber);

  /// <summary>Call `MetadataTokens.MethodImplementationHandle(rowNumber)` to obtain a `MethodImplementationHandle` value.</summary>
  public static MethodImplementationHandle MethodImplementationHandle(int rowNumber);

  /// <summary>Call `MetadataTokens.MethodSpecificationHandle(rowNumber)` to obtain a `MethodSpecificationHandle` value.</summary>
  public static MethodSpecificationHandle MethodSpecificationHandle(int rowNumber);

  /// <summary>Call `MetadataTokens.ModuleReferenceHandle(rowNumber)` to obtain a `ModuleReferenceHandle` value.</summary>
  public static ModuleReferenceHandle ModuleReferenceHandle(int rowNumber);

  /// <summary>Call `MetadataTokens.ParameterHandle(rowNumber)` to obtain a `ParameterHandle` value.</summary>
  public static ParameterHandle ParameterHandle(int rowNumber);

  /// <summary>Call `MetadataTokens.PropertyDefinitionHandle(rowNumber)` to obtain a `PropertyDefinitionHandle` value.</summary>
  public static PropertyDefinitionHandle PropertyDefinitionHandle(int rowNumber);

  /// <summary>Call `MetadataTokens.StandaloneSignatureHandle(rowNumber)` to obtain a `StandaloneSignatureHandle` value.</summary>
  public static StandaloneSignatureHandle StandaloneSignatureHandle(int rowNumber);

  /// <summary>Call `MetadataTokens.StringHandle(offset)` to obtain a `StringHandle` value.</summary>
  public static StringHandle StringHandle(int offset);

  /// <summary>Gets the `System.Reflection.Metadata.Ecma335.HeapIndex` of the heap corresponding to the specified `System.Reflection.Metadata.HandleKind`.</summary>
  /// <param name="type">Handle type.</param>
  /// <param name="index">Heap index.</param>
  /// <returns>`true` if the handle type corresponds to an Ecma335 heap; `false` otherwise.</returns>
  public static bool TryGetHeapIndex(HandleKind type, out HeapIndex index);

  /// <summary>Gets the `System.Reflection.Metadata.Ecma335.TableIndex` of the table corresponding to the specified `System.Reflection.Metadata.HandleKind`.</summary>
  /// <param name="type">Handle type.</param>
  /// <param name="index">Table index.</param>
  /// <returns>`true` if the handle type corresponds to an Ecma335 or Portable PDB table; `false` otherwise.</returns>
  public static bool TryGetTableIndex(HandleKind type, out TableIndex index);

  /// <summary>Call `MetadataTokens.TypeDefinitionHandle(rowNumber)` to obtain a `TypeDefinitionHandle` value.</summary>
  public static TypeDefinitionHandle TypeDefinitionHandle(int rowNumber);

  /// <summary>Call `MetadataTokens.TypeReferenceHandle(rowNumber)` to obtain a `TypeReferenceHandle` value.</summary>
  public static TypeReferenceHandle TypeReferenceHandle(int rowNumber);

  /// <summary>Call `MetadataTokens.TypeSpecificationHandle(rowNumber)` to obtain a `TypeSpecificationHandle` value.</summary>
  public static TypeSpecificationHandle TypeSpecificationHandle(int rowNumber);

  /// <summary>Call `MetadataTokens.UserStringHandle(offset)` to obtain a `UserStringHandle` value.</summary>
  public static UserStringHandle UserStringHandle(int offset);
}
