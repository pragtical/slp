using System.Reflection.Metadata;

/// <summary>Reads metadata as defined by the ECMA 335 CLI specification.</summary>
public class MetadataReader {

  /// <summary>Access the `AssemblyFileHandleCollection` property `MetadataReader.AssemblyFiles`.</summary>
  public AssemblyFileHandleCollection AssemblyFiles { get; }

  /// <summary>Access the `AssemblyReferenceHandleCollection` property `MetadataReader.AssemblyReferences`.</summary>
  public AssemblyReferenceHandleCollection AssemblyReferences { get; }

  /// <summary>Access the `CustomAttributeHandleCollection` property `MetadataReader.CustomAttributes`.</summary>
  public CustomAttributeHandleCollection CustomAttributes { get; }

  /// <summary>Access the `CustomDebugInformationHandleCollection` property `MetadataReader.CustomDebugInformation`.</summary>
  public CustomDebugInformationHandleCollection CustomDebugInformation { get; }

  /// <summary>Gets the information decoded from #Pdb stream, or `null` if the stream is not present.</summary>
  /// <returns>The information decoded from #Pdb stream, or `null` if the stream is not present.</returns>
  public DebugMetadataHeader DebugMetadataHeader { get; }

  /// <summary>Access the `DeclarativeSecurityAttributeHandleCollection` property `MetadataReader.DeclarativeSecurityAttributes`.</summary>
  public DeclarativeSecurityAttributeHandleCollection DeclarativeSecurityAttributes { get; }

  /// <summary>Access the `DocumentHandleCollection` property `MetadataReader.Documents`.</summary>
  public DocumentHandleCollection Documents { get; }

  /// <summary>Access the `EventDefinitionHandleCollection` property `MetadataReader.EventDefinitions`.</summary>
  public EventDefinitionHandleCollection EventDefinitions { get; }

  /// <summary>Access the `ExportedTypeHandleCollection` property `MetadataReader.ExportedTypes`.</summary>
  public ExportedTypeHandleCollection ExportedTypes { get; }

  /// <summary>Access the `FieldDefinitionHandleCollection` property `MetadataReader.FieldDefinitions`.</summary>
  public FieldDefinitionHandleCollection FieldDefinitions { get; }

  /// <summary>Access the `ImportScopeCollection` property `MetadataReader.ImportScopes`.</summary>
  public ImportScopeCollection ImportScopes { get; }

  /// <summary>Gets a value that indicates whether the metadata represents an assembly.</summary>
  /// <returns>`true` if the metadata represents an assembly; otherwise, `false`.</returns>
  public bool IsAssembly { get; }

  /// <summary>Access the `LocalConstantHandleCollection` property `MetadataReader.LocalConstants`.</summary>
  public LocalConstantHandleCollection LocalConstants { get; }

  /// <summary>Access the `LocalScopeHandleCollection` property `MetadataReader.LocalScopes`.</summary>
  public LocalScopeHandleCollection LocalScopes { get; }

  /// <summary>Access the `LocalVariableHandleCollection` property `MetadataReader.LocalVariables`.</summary>
  public LocalVariableHandleCollection LocalVariables { get; }

  /// <summary>Access the `ManifestResourceHandleCollection` property `MetadataReader.ManifestResources`.</summary>
  public ManifestResourceHandleCollection ManifestResources { get; }

  /// <summary>Access the `MemberReferenceHandleCollection` property `MetadataReader.MemberReferences`.</summary>
  public MemberReferenceHandleCollection MemberReferences { get; }

  /// <summary>Gets the metadata kind.</summary>
  /// <returns>One of the enumeration values that specifies the metadata kind.</returns>
  public MetadataKind MetadataKind { get; }

  /// <summary>Gets the length of the underlying data.</summary>
  /// <returns>The length of the underlying data.</returns>
  public int MetadataLength { get; }

  /// <summary>Gets the pointer to the underlying data.</summary>
  /// <returns>The pointer to the underlying data.</returns>
  public byte* MetadataPointer { get; }

  /// <summary>Gets the version string read from metadata header.</summary>
  /// <returns>The version string read from metadata header.</returns>
  public string MetadataVersion { get; }

  /// <summary>Access the `MethodDebugInformationHandleCollection` property `MetadataReader.MethodDebugInformation`.</summary>
  public MethodDebugInformationHandleCollection MethodDebugInformation { get; }

  /// <summary>Access the `MethodDefinitionHandleCollection` property `MetadataReader.MethodDefinitions`.</summary>
  public MethodDefinitionHandleCollection MethodDefinitions { get; }

  /// <summary>Gets the `System.Reflection.Metadata.MetadataReaderOptions` passed to the constructor.</summary>
  /// <returns>A bitwise combination of the enumeration values that describes the `System.Reflection.Metadata.MetadataReaderOptions` enum value.</returns>
  public MetadataReaderOptions Options { get; }

  /// <summary>Access the `PropertyDefinitionHandleCollection` property `MetadataReader.PropertyDefinitions`.</summary>
  public PropertyDefinitionHandleCollection PropertyDefinitions { get; }

  /// <summary>Gets the comparer used to compare strings stored in metadata.</summary>
  /// <returns>The comparer used to compare strings stored in metadata.</returns>
  public MetadataStringComparer StringComparer { get; }

  /// <summary>Access the `TypeDefinitionHandleCollection` property `MetadataReader.TypeDefinitions`.</summary>
  public TypeDefinitionHandleCollection TypeDefinitions { get; }

  /// <summary>Access the `TypeReferenceHandleCollection` property `MetadataReader.TypeReferences`.</summary>
  public TypeReferenceHandleCollection TypeReferences { get; }

  /// <summary>Gets the decoder used by the reader to produce string instances from UTF8-encoded byte sequences.</summary>
  /// <returns>The decoder used by the reader to produce string instances from UTF8-encoded byte sequences.</returns>
  public MetadataStringDecoder UTF8Decoder { get; }

  /// <summary>Initializes a new instance of the `System.Reflection.Metadata.MetadataReader` class from the metadata stored at the given memory location.</summary>
  /// <param name="metadata">A pointer to the first byte in a block of metadata.</param>
  /// <param name="length">The number of bytes in the block.</param>
  public MetadataReader(byte* metadata, int length);

  /// <summary>Initializes a new instance of the `System.Reflection.Metadata.MetadataReader` class from the metadata stored at the given memory location.</summary>
  public MetadataReader(byte* metadata, int length, MetadataReaderOptions options);

  /// <summary>Initializes a new instance of the `System.Reflection.Metadata.MetadataReader` class from the metadata stored at the given memory location.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`length` is not positive.</exception>
  /// <exception cref="T:System.ArgumentNullException">`metadata` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The encoding of `utf8Decoder` is not `System.Text.UTF8Encoding`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current platform is big-endian.</exception>
  /// <exception cref="T:System.BadImageFormatException">Bad metadata header.</exception>
  public MetadataReader(byte* metadata, int length, MetadataReaderOptions options, MetadataStringDecoder utf8Decoder);

  /// <summary>Call `GetAssemblyDefinition()` to obtain a `AssemblyDefinition` value.</summary>
  public AssemblyDefinition GetAssemblyDefinition();

  /// <summary>Call `GetAssemblyFile(handle)` to obtain a `AssemblyFile` value.</summary>
  public AssemblyFile GetAssemblyFile(AssemblyFileHandle handle);

  /// <summary>Gets the `System.Reflection.AssemblyName` for a given file.</summary>
  /// <param name="assemblyFile">The path to the assembly for which `System.Reflection.AssemblyName` is to be returned.</param>
  /// <exception cref="T:System.ArgumentNullException">`assemblyFile` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`assemblyFile` is invalid.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyFile` is not found.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyFile` is not a valid assembly.</exception>
  /// <returns>An `System.Reflection.AssemblyName` that represents the given `assemblyFile`.</returns>
  public static AssemblyName GetAssemblyName(string assemblyFile);

  /// <summary>Call `GetAssemblyReference(handle)` to obtain a `AssemblyReference` value.</summary>
  public AssemblyReference GetAssemblyReference(AssemblyReferenceHandle handle);

  /// <summary>Call `GetBlobBytes(handle)` to obtain a `byte[]` value.</summary>
  public byte[] GetBlobBytes(BlobHandle handle);

  /// <summary>Call `GetBlobContent(handle)` to obtain a `ImmutableArray&lt;byte&gt;` value.</summary>
  public ImmutableArray<byte> GetBlobContent(BlobHandle handle);

  /// <summary>Call `GetBlobReader(handle)` to obtain a `BlobReader` value.</summary>
  public BlobReader GetBlobReader(BlobHandle handle);

  /// <summary>Call `GetBlobReader(handle)` to obtain a `BlobReader` value.</summary>
  public BlobReader GetBlobReader(StringHandle handle);

  /// <summary>Call `GetConstant(handle)` to obtain a `Constant` value.</summary>
  public Constant GetConstant(ConstantHandle handle);

  /// <summary>Call `GetCustomAttribute(handle)` to obtain a `CustomAttribute` value.</summary>
  public CustomAttribute GetCustomAttribute(CustomAttributeHandle handle);

  /// <summary>Call `GetCustomAttributes(handle)` to obtain a `CustomAttributeHandleCollection` value.</summary>
  public CustomAttributeHandleCollection GetCustomAttributes(EntityHandle handle);

  /// <summary>Call `GetCustomDebugInformation(handle)` to obtain a `CustomDebugInformation` value.</summary>
  public CustomDebugInformation GetCustomDebugInformation(CustomDebugInformationHandle handle);

  /// <summary>Call `GetCustomDebugInformation(handle)` to obtain a `CustomDebugInformationHandleCollection` value.</summary>
  public CustomDebugInformationHandleCollection GetCustomDebugInformation(EntityHandle handle);

  /// <summary>Call `GetDeclarativeSecurityAttribute(handle)` to obtain a `DeclarativeSecurityAttribute` value.</summary>
  public DeclarativeSecurityAttribute GetDeclarativeSecurityAttribute(DeclarativeSecurityAttributeHandle handle);

  /// <summary>Call `GetDocument(handle)` to obtain a `Document` value.</summary>
  public Document GetDocument(DocumentHandle handle);

  /// <summary>Call `GetEventDefinition(handle)` to obtain a `EventDefinition` value.</summary>
  public EventDefinition GetEventDefinition(EventDefinitionHandle handle);

  /// <summary>Call `GetExportedType(handle)` to obtain a `ExportedType` value.</summary>
  public ExportedType GetExportedType(ExportedTypeHandle handle);

  /// <summary>Call `GetFieldDefinition(handle)` to obtain a `FieldDefinition` value.</summary>
  public FieldDefinition GetFieldDefinition(FieldDefinitionHandle handle);

  /// <summary>Call `GetGenericParameter(handle)` to obtain a `GenericParameter` value.</summary>
  public GenericParameter GetGenericParameter(GenericParameterHandle handle);

  /// <summary>Call `GetGenericParameterConstraint(handle)` to obtain a `GenericParameterConstraint` value.</summary>
  public GenericParameterConstraint GetGenericParameterConstraint(GenericParameterConstraintHandle handle);

  /// <summary>Call `GetGuid(handle)` to obtain a `Guid` value.</summary>
  public Guid GetGuid(GuidHandle handle);

  /// <summary>Call `GetImportScope(handle)` to obtain a `ImportScope` value.</summary>
  public ImportScope GetImportScope(ImportScopeHandle handle);

  /// <summary>Call `GetInterfaceImplementation(handle)` to obtain a `InterfaceImplementation` value.</summary>
  public InterfaceImplementation GetInterfaceImplementation(InterfaceImplementationHandle handle);

  /// <summary>Call `GetLocalConstant(handle)` to obtain a `LocalConstant` value.</summary>
  public LocalConstant GetLocalConstant(LocalConstantHandle handle);

  /// <summary>Call `GetLocalScope(handle)` to obtain a `LocalScope` value.</summary>
  public LocalScope GetLocalScope(LocalScopeHandle handle);

  /// <summary>Call `GetLocalScopes(handle)` to obtain a `LocalScopeHandleCollection` value.</summary>
  public LocalScopeHandleCollection GetLocalScopes(MethodDebugInformationHandle handle);

  /// <summary>Call `GetLocalScopes(handle)` to obtain a `LocalScopeHandleCollection` value.</summary>
  public LocalScopeHandleCollection GetLocalScopes(MethodDefinitionHandle handle);

  /// <summary>Call `GetLocalVariable(handle)` to obtain a `LocalVariable` value.</summary>
  public LocalVariable GetLocalVariable(LocalVariableHandle handle);

  /// <summary>Call `GetManifestResource(handle)` to obtain a `ManifestResource` value.</summary>
  public ManifestResource GetManifestResource(ManifestResourceHandle handle);

  /// <summary>Call `GetMemberReference(handle)` to obtain a `MemberReference` value.</summary>
  public MemberReference GetMemberReference(MemberReferenceHandle handle);

  /// <summary>Call `GetMethodDebugInformation(handle)` to obtain a `MethodDebugInformation` value.</summary>
  public MethodDebugInformation GetMethodDebugInformation(MethodDebugInformationHandle handle);

  /// <summary>Call `GetMethodDebugInformation(handle)` to obtain a `MethodDebugInformation` value.</summary>
  public MethodDebugInformation GetMethodDebugInformation(MethodDefinitionHandle handle);

  /// <summary>Call `GetMethodDefinition(handle)` to obtain a `MethodDefinition` value.</summary>
  public MethodDefinition GetMethodDefinition(MethodDefinitionHandle handle);

  /// <summary>Call `GetMethodImplementation(handle)` to obtain a `MethodImplementation` value.</summary>
  public MethodImplementation GetMethodImplementation(MethodImplementationHandle handle);

  /// <summary>Call `GetMethodSpecification(handle)` to obtain a `MethodSpecification` value.</summary>
  public MethodSpecification GetMethodSpecification(MethodSpecificationHandle handle);

  /// <summary>Call `GetModuleDefinition()` to obtain a `ModuleDefinition` value.</summary>
  public ModuleDefinition GetModuleDefinition();

  /// <summary>Call `GetModuleReference(handle)` to obtain a `ModuleReference` value.</summary>
  public ModuleReference GetModuleReference(ModuleReferenceHandle handle);

  /// <summary>Call `GetNamespaceDefinition(handle)` to obtain a `NamespaceDefinition` value.</summary>
  public NamespaceDefinition GetNamespaceDefinition(NamespaceDefinitionHandle handle);

  /// <summary>Call `GetNamespaceDefinitionRoot()` to obtain a `NamespaceDefinition` value.</summary>
  public NamespaceDefinition GetNamespaceDefinitionRoot();

  /// <summary>Call `GetParameter(handle)` to obtain a `Parameter` value.</summary>
  public Parameter GetParameter(ParameterHandle handle);

  /// <summary>Call `GetPropertyDefinition(handle)` to obtain a `PropertyDefinition` value.</summary>
  public PropertyDefinition GetPropertyDefinition(PropertyDefinitionHandle handle);

  /// <summary>Call `GetStandaloneSignature(handle)` to obtain a `StandaloneSignature` value.</summary>
  public StandaloneSignature GetStandaloneSignature(StandaloneSignatureHandle handle);

  /// <summary>Call `GetString(handle)` to obtain a `string` value.</summary>
  public string GetString(DocumentNameBlobHandle handle);

  /// <summary>Call `GetString(handle)` to obtain a `string` value.</summary>
  public string GetString(NamespaceDefinitionHandle handle);

  /// <summary>Call `GetString(handle)` to obtain a `string` value.</summary>
  public string GetString(StringHandle handle);

  /// <summary>Call `GetTypeDefinition(handle)` to obtain a `TypeDefinition` value.</summary>
  public TypeDefinition GetTypeDefinition(TypeDefinitionHandle handle);

  /// <summary>Call `GetTypeReference(handle)` to obtain a `TypeReference` value.</summary>
  public TypeReference GetTypeReference(TypeReferenceHandle handle);

  /// <summary>Call `GetTypeSpecification(handle)` to obtain a `TypeSpecification` value.</summary>
  public TypeSpecification GetTypeSpecification(TypeSpecificationHandle handle);

  /// <summary>Call `GetUserString(handle)` to obtain a `string` value.</summary>
  public string GetUserString(UserStringHandle handle);
}
