using System.Reflection.Metadata.Ecma335;

/// <summary>The MetadataBuilder class writes metadata for an assembly in a highly performant manner. It is designed for use by compilers and other assembly generation tools.</summary>
public class MetadataBuilder {

  /// <summary>Creates a builder for metadata tables and heaps.</summary>
  /// <param name="userStringHeapStartOffset">The start offset of the User String heap. The cumulative size of User String heaps of all previous EnC generations should be 0 unless the metadata is EnC delta metadata.</param>
  /// <param name="stringHeapStartOffset">The start offset of the String heap. The cumulative size of String heaps of all previous EnC generations should be 0 unless the metadata is EnC delta metadata.</param>
  /// <param name="blobHeapStartOffset">The start offset of the Blob heap. The cumulative size of Blob heaps of all previous EnC generations should be 0 unless the metadata is EnC delta metadata.</param>
  /// <param name="guidHeapStartOffset">The start offset of the Guid heap. The cumulative size of Guid heaps of all previous EnC generations should be 0 unless the metadata is EnC delta metadata.</param>
  /// <exception cref="T:System.Reflection.Metadata.ImageFormatLimitationException">Offset is too big.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Offset is negative.</exception>
  /// <exception cref="T:System.ArgumentException">`guidHeapStartOffset` is not a multiple of size of GUID.</exception>
  public MetadataBuilder(int userStringHeapStartOffset = 0, int stringHeapStartOffset = 0, int blobHeapStartOffset = 0, int guidHeapStartOffset = 0);

  /// <summary>Call `AddAssembly(name, version, culture, publicKey, flags, hashAlgorithm)` to obtain a `AssemblyDefinitionHandle` value.</summary>
  public AssemblyDefinitionHandle AddAssembly(StringHandle name, Version version, StringHandle culture, BlobHandle publicKey, AssemblyFlags flags, AssemblyHashAlgorithm hashAlgorithm);

  /// <summary>Call `AddAssemblyFile(name, hashValue, containsMetadata)` to obtain a `AssemblyFileHandle` value.</summary>
  public AssemblyFileHandle AddAssemblyFile(StringHandle name, BlobHandle hashValue, bool containsMetadata);

  /// <summary>Call `AddAssemblyReference(name, version, culture, publicKeyOrToken, flags, hashValue)` to obtain a `AssemblyReferenceHandle` value.</summary>
  public AssemblyReferenceHandle AddAssemblyReference(StringHandle name, Version version, StringHandle culture, BlobHandle publicKeyOrToken, AssemblyFlags flags, BlobHandle hashValue);

  /// <summary>Adds a default value for a parameter, field or property.</summary>
  /// <param name="parent">The parent entity handle, which can be one of the following: `System.Reflection.Metadata.ParameterHandle`, `System.Reflection.Metadata.FieldDefinitionHandle`, or `System.Reflection.Metadata.PropertyDefinitionHandle`.</param>
  /// <param name="value">The constant value.</param>
  /// <exception cref="T:System.ArgumentException">`parent` doesn't have the expected handle kind.</exception>
  /// <returns>A handle to the added constant.</returns>
  public ConstantHandle AddConstant(EntityHandle parent, object value);

  /// <summary>Adds a custom attribute.</summary>
  /// <param name="parent">An entity to attach the custom attribute to: a `System.Reflection.Metadata.MethodDefinitionHandle`, `System.Reflection.Metadata.FieldDefinitionHandle`, `System.Reflection.Metadata.TypeReferenceHandle`, `System.Reflection.Metadata.TypeDefinitionHandle`, `System.Reflection.Metadata.ParameterHandle`, `System.Reflection.Metadata.InterfaceImplementationHandle`, `System.Reflection.Metadata.MemberReferenceHandle`, `System.Reflection.Metadata.ModuleDefinitionHandle`, `System.Reflection.Metadata.DeclarativeSecurityAttributeHandle`, `System.Reflection.Metadata.PropertyDefinitionHandle`, `System.Reflection.Metadata.EventDefinitionHandle`, `System.Reflection.Metadata.StandaloneSignatureHandle`, `System.Reflection.Metadata.ModuleReferenceHandle`, `System.Reflection.Metadata.TypeSpecificationHandle`, `System.Reflection.Metadata.AssemblyDefinitionHandle`, `System.Reflection.Metadata.AssemblyReferenceHandle`, `System.Reflection.Metadata.AssemblyFileHandle`, `System.Reflection.Metadata.ExportedTypeHandle`, `System.Reflection.Metadata.ManifestResourceHandle`, `System.Reflection.Metadata.GenericParameterHandle`, `System.Reflection.Metadata.GenericParameterConstraintHandle`, or a `System.Reflection.Metadata.MethodSpecificationHandle`.</param>
  /// <param name="constructor">A custom attribute constructor: a `System.Reflection.Metadata.MethodDefinitionHandle` or `System.Reflection.Metadata.MemberReferenceHandle`.</param>
  /// <param name="value">A custom attribute value blob.</param>
  /// <exception cref="T:System.ArgumentException">`parent` doesn't have the expected handle kind.</exception>
  /// <returns>A handle to the added custom attribute.</returns>
  public CustomAttributeHandle AddCustomAttribute(EntityHandle parent, EntityHandle constructor, BlobHandle value);

  /// <summary>Adds custom debug information.</summary>
  /// <param name="parent">An entity to attach the debug information to: a `System.Reflection.Metadata.MethodDefinitionHandle`, `System.Reflection.Metadata.FieldDefinitionHandle`, `System.Reflection.Metadata.TypeReferenceHandle`, `System.Reflection.Metadata.TypeDefinitionHandle`, `System.Reflection.Metadata.ParameterHandle`, `System.Reflection.Metadata.InterfaceImplementationHandle`, `System.Reflection.Metadata.MemberReferenceHandle`, `System.Reflection.Metadata.ModuleDefinitionHandle`, `System.Reflection.Metadata.DeclarativeSecurityAttributeHandle`, `System.Reflection.Metadata.PropertyDefinitionHandle`, `System.Reflection.Metadata.EventDefinitionHandle`, `System.Reflection.Metadata.StandaloneSignatureHandle`, `System.Reflection.Metadata.ModuleReferenceHandle`, `System.Reflection.Metadata.TypeSpecificationHandle`, `System.Reflection.Metadata.AssemblyDefinitionHandle`, `System.Reflection.Metadata.AssemblyReferenceHandle`, `System.Reflection.Metadata.AssemblyFileHandle`, `System.Reflection.Metadata.ExportedTypeHandle`, `System.Reflection.Metadata.ManifestResourceHandle`, `System.Reflection.Metadata.GenericParameterHandle`, `System.Reflection.Metadata.GenericParameterConstraintHandle`, `System.Reflection.Metadata.MethodSpecificationHandle`, `System.Reflection.Metadata.DocumentHandle`, `System.Reflection.Metadata.LocalScopeHandle`, `System.Reflection.Metadata.LocalVariableHandle`, `System.Reflection.Metadata.LocalConstantHandle`, or a `System.Reflection.Metadata.ImportScopeHandle`.</param>
  /// <param name="kind">The information kind. Determines the structure of the `value` blob.</param>
  /// <param name="value">The custom debug information blob.</param>
  /// <exception cref="T:System.ArgumentException">`parent` doesn't have the expected handle kind.</exception>
  /// <returns>A handle to the added custom debug information.</returns>
  public CustomDebugInformationHandle AddCustomDebugInformation(EntityHandle parent, GuidHandle kind, BlobHandle value);

  /// <summary>Adds a declarative security attribute to a type, method, or assembly.</summary>
  /// <param name="parent">The parent entity handle, which can be one of the following: a `System.Reflection.Metadata.TypeDefinitionHandle`, `System.Reflection.Metadata.MethodDefinitionHandle`, or a `System.Reflection.Metadata.AssemblyDefinitionHandle`.</param>
  /// <param name="action">A declarative security action.</param>
  /// <param name="permissionSet">The permission set blob.</param>
  /// <exception cref="T:System.ArgumentException">`parent` doesn't have the expected handle kind.</exception>
  /// <returns>A handle to the added declarative security attribute.</returns>
  public DeclarativeSecurityAttributeHandle AddDeclarativeSecurityAttribute(EntityHandle parent, DeclarativeSecurityAction action, BlobHandle permissionSet);

  /// <summary>Adds document debug information.</summary>
  /// <param name="name">The document name blob.</param>
  /// <param name="hashAlgorithm">THe GUID of the hash algorithm used to calculate the value of `hash`.</param>
  /// <param name="hash">The hash of the document content.</param>
  /// <param name="language">The GUID of the language.</param>
  /// <returns>A handle to the added document.</returns>
  public DocumentHandle AddDocument(BlobHandle name, GuidHandle hashAlgorithm, BlobHandle hash, GuidHandle language);

  /// <summary>Call `AddEncLogEntry(entity, code)`.</summary>
  public void AddEncLogEntry(EntityHandle entity, EditAndContinueOperation code);

  /// <summary>Call `AddEncMapEntry(entity)`.</summary>
  public void AddEncMapEntry(EntityHandle entity);

  /// <summary>Adds an event definition.</summary>
  /// <param name="attributes">The event attributes.</param>
  /// <param name="name">The event name.</param>
  /// <param name="type">The type of the event: a `System.Reflection.Metadata.TypeDefinitionHandle`, `System.Reflection.Metadata.TypeReferenceHandle`, or `System.Reflection.Metadata.TypeSpecificationHandle`.</param>
  /// <exception cref="T:System.ArgumentException">`type` doesn't have the expected handle kind.</exception>
  /// <returns>A handle to the added event definition.</returns>
  public EventDefinitionHandle AddEvent(EventAttributes attributes, StringHandle name, EntityHandle type);

  /// <summary>Call `AddEventMap(declaringType, eventList)`.</summary>
  public void AddEventMap(TypeDefinitionHandle declaringType, EventDefinitionHandle eventList);

  /// <summary>Adds an exported type.</summary>
  /// <param name="attributes">The type attributes.</param>
  /// <param name="namespace">The type namespace.</param>
  /// <param name="name">The type name.</param>
  /// <param name="implementation">The implementation entity handle, which can be one of the following: an `System.Reflection.Metadata.AssemblyFileHandle`, `System.Reflection.Metadata.ExportedTypeHandle`, or `System.Reflection.Metadata.AssemblyReferenceHandle`.</param>
  /// <param name="typeDefinitionId">The type definition ID.</param>
  /// <exception cref="T:System.ArgumentException">`implementation` doesn't have the expected handle kind.</exception>
  /// <returns>A handle to the added exported type.</returns>
  public ExportedTypeHandle AddExportedType(TypeAttributes attributes, StringHandle namespace, StringHandle name, EntityHandle implementation, int typeDefinitionId);

  /// <summary>Adds a field definition.</summary>
  /// <param name="attributes">The field attributes.</param>
  /// <param name="name">The field name.</param>
  /// <param name="signature">The field signature. Use `System.Reflection.Metadata.Ecma335.BlobEncoder.FieldSignature` to construct the blob.</param>
  /// <returns>A handle to the added field definition.</returns>
  public FieldDefinitionHandle AddFieldDefinition(FieldAttributes attributes, StringHandle name, BlobHandle signature);

  /// <summary>Defines a field layout of a field definition.</summary>
  /// <param name="field">The field definition handle.</param>
  /// <param name="offset">The byte offset of the field within the declaring type instance.</param>
  public void AddFieldLayout(FieldDefinitionHandle field, int offset);

  /// <summary>Adds a mapping from a field to its initial value stored in the PE image.</summary>
  /// <param name="field">The field definition handle.</param>
  /// <param name="offset">The offset within the block in the PE image that stores initial values of mapped fields (usually in the .text section).</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is negative.</exception>
  public void AddFieldRelativeVirtualAddress(FieldDefinitionHandle field, int offset);

  /// <summary>Adds a generic parameter definition.</summary>
  /// <param name="parent">The parent entity handle, which can be either a `System.Reflection.Metadata.TypeDefinitionHandle` or `System.Reflection.Metadata.MethodDefinitionHandle`.</param>
  /// <param name="attributes">The generic parameter attributes.</param>
  /// <param name="name">The parameter name.</param>
  /// <param name="index">The zero-based parameter index.</param>
  /// <exception cref="T:System.ArgumentException">`parent` doesn't have the expected handle kind.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is greater than `System.UInt16.MaxValue`.</exception>
  /// <returns>A handle to the added generic parameter.</returns>
  public GenericParameterHandle AddGenericParameter(EntityHandle parent, GenericParameterAttributes attributes, StringHandle name, int index);

  /// <summary>Adds a type constraint to a generic parameter.</summary>
  /// <param name="genericParameter">The generic parameter to constrain.</param>
  /// <param name="constraint">The type constraint, which can be one of the following: a `System.Reflection.Metadata.TypeDefinitionHandle`, `System.Reflection.Metadata.TypeReferenceHandle` or a `System.Reflection.Metadata.TypeSpecificationHandle`.</param>
  /// <exception cref="T:System.ArgumentException">`genericParameter` doesn't have the expected handle kind.</exception>
  /// <returns>A handle to the added generic parameter constraint.</returns>
  public GenericParameterConstraintHandle AddGenericParameterConstraint(GenericParameterHandle genericParameter, EntityHandle constraint);

  /// <summary>Adds local scope debug information.</summary>
  /// <param name="parentScope">The parent scope handle.</param>
  /// <param name="imports">The import scope handle.</param>
  /// <returns>A handle to the added import scope.</returns>
  public ImportScopeHandle AddImportScope(ImportScopeHandle parentScope, BlobHandle imports);

  /// <summary>Adds an interface implementation to a type.</summary>
  /// <param name="type">The type implementing the interface.</param>
  /// <param name="implementedInterface">The interface being implemented, which can be one of the following: `System.Reflection.Metadata.TypeDefinitionHandle`, `System.Reflection.Metadata.TypeReferenceHandle`, or `System.Reflection.Metadata.TypeSpecificationHandle`.</param>
  /// <exception cref="T:System.ArgumentException">`implementedInterface` doesn't have the expected handle kind.</exception>
  /// <returns>A handle to the added interface implementation.</returns>
  public InterfaceImplementationHandle AddInterfaceImplementation(TypeDefinitionHandle type, EntityHandle implementedInterface);

  /// <summary>Adds local constant debug information.</summary>
  /// <param name="name">The name of the variable.</param>
  /// <param name="signature">The LocalConstantSig blob.</param>
  /// <returns>A handle to the added local constant.</returns>
  public LocalConstantHandle AddLocalConstant(StringHandle name, BlobHandle signature);

  /// <summary>Adds local scope debug information.</summary>
  /// <param name="method">The containing method.</param>
  /// <param name="importScope">The handle of the associated import scope.</param>
  /// <param name="variableList">If the scope declares variables, set this to the handle of the first one. Otherwise, set this to the handle of the first variable declared by the next scope definition. If no scope defines any variables, `System.Reflection.Metadata.Ecma335.MetadataTokens.LocalVariableHandle(1)`.</param>
  /// <param name="constantList">If the scope declares constants, set this the handle of the first one. Otherwise, set this to the handle of the first constant declared by the next scope definition. If no scope defines any constants, `System.Reflection.Metadata.Ecma335.MetadataTokens.LocalConstantHandle(1)`.</param>
  /// <param name="startOffset">The offset of the first instruction covered by the scope.</param>
  /// <param name="length">The length (in bytes) of the scope.</param>
  /// <returns>A handle to the added local scope.</returns>
  public LocalScopeHandle AddLocalScope(MethodDefinitionHandle method, ImportScopeHandle importScope, LocalVariableHandle variableList, LocalConstantHandle constantList, int startOffset, int length);

  /// <summary>Adds local variable debug information.</summary>
  /// <param name="attributes">The local variable attributes.</param>
  /// <param name="index">The zero-base index of the local variable in the local signature.</param>
  /// <param name="name">The name of the variable.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is greater than `System.UInt16.MaxValue`.</exception>
  /// <returns>A handle to the added local variable.</returns>
  public LocalVariableHandle AddLocalVariable(LocalVariableAttributes attributes, int index, StringHandle name);

  /// <summary>Adds a manifest resource.</summary>
  /// <param name="attributes">The manifest resource attributes.</param>
  /// <param name="name">The name of the manifest resource.</param>
  /// <param name="implementation">The implementation entity handle, which can be one of the following: `System.Reflection.Metadata.AssemblyFileHandle`, `System.Reflection.Metadata.AssemblyReferenceHandle`, or `null`.</param>
  /// <param name="offset">Specifies the byte offset within the referenced file at which this resource record begins.</param>
  /// <exception cref="T:System.ArgumentException">`implementation` doesn't have the expected handle kind.</exception>
  /// <returns>A handle to the added manifest resource.</returns>
  public ManifestResourceHandle AddManifestResource(ManifestResourceAttributes attributes, StringHandle name, EntityHandle implementation, uint offset);

  /// <summary>Adds marshalling information to a field or a parameter.</summary>
  /// <param name="parent">The parent entity handle, which can be one of the following: `System.Reflection.Metadata.ParameterHandle` or `System.Reflection.Metadata.FieldDefinitionHandle`.</param>
  /// <param name="descriptor">The descriptor blob.</param>
  /// <exception cref="T:System.ArgumentException">`parent` doesn't have the expected handle kind.</exception>
  public void AddMarshallingDescriptor(EntityHandle parent, BlobHandle descriptor);

  /// <summary>Adds a MemberRef table row.</summary>
  /// <param name="parent">The containing entity, which can be one of the following: `System.Reflection.Metadata.TypeDefinitionHandle`, `System.Reflection.Metadata.TypeReferenceHandle`, `System.Reflection.Metadata.ModuleReferenceHandle`, `System.Reflection.Metadata.MethodDefinitionHandle`, or `System.Reflection.Metadata.TypeSpecificationHandle`.</param>
  /// <param name="name">The member name.</param>
  /// <param name="signature">The member signature.</param>
  /// <exception cref="T:System.ArgumentException">`parent` doesn't have the expected handle kind.</exception>
  /// <returns>A handle to the added member reference.</returns>
  public MemberReferenceHandle AddMemberReference(EntityHandle parent, StringHandle name, BlobHandle signature);

  /// <summary>Adds method debug information.</summary>
  /// <param name="document">The handle of a single document containing all sequence points of the method, or `null` if the method doesn't have sequence points or spans multiple documents.</param>
  /// <param name="sequencePoints">The sequence Points blob, or `null` if the method doesn't have sequence points.</param>
  /// <returns>A handle to the added method debug information.</returns>
  public MethodDebugInformationHandle AddMethodDebugInformation(DocumentHandle document, BlobHandle sequencePoints);

  /// <summary>Adds a method definition.</summary>
  /// <param name="attributes">The method attributes.</param>
  /// <param name="implAttributes">The method implementation attributes.</param>
  /// <param name="name">The method name.</param>
  /// <param name="signature">The method signature.</param>
  /// <param name="bodyOffset">Offset within the block in the PE image that stores method bodies (the IL stream), or -1 if the method doesn't have a body.</param>
  /// <param name="parameterList">If the method declares parameters in the Params table, set this to the handle of the first one. Otherwise, set this to the handle of the first parameter declared by the next method definition. If no parameters are declared in the module, `System.Reflection.Metadata.Ecma335.MetadataTokens.ParameterHandle(1)`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`bodyOffset` is less than -1.</exception>
  /// <returns>A handle to the added method definition.</returns>
  public MethodDefinitionHandle AddMethodDefinition(MethodAttributes attributes, MethodImplAttributes implAttributes, StringHandle name, BlobHandle signature, int bodyOffset, ParameterHandle parameterList);

  /// <summary>Defines an implementation for a method declaration within a type.</summary>
  /// <param name="type">The type definition.</param>
  /// <param name="methodBody">The method body entity handle, which can be one of the following: `System.Reflection.Metadata.MethodDefinitionHandle` or `System.Reflection.Metadata.MemberReferenceHandle`.</param>
  /// <param name="methodDeclaration">The method declaration entity handle, which can be one of the following: `System.Reflection.Metadata.MethodDefinitionHandle` or `System.Reflection.Metadata.MemberReferenceHandle`.</param>
  /// <exception cref="T:System.ArgumentException">`methodBody` or `methodDeclaration` doesn't have the expected handle kind.</exception>
  /// <returns>A handle to the added method implementation.</returns>
  public MethodImplementationHandle AddMethodImplementation(TypeDefinitionHandle type, EntityHandle methodBody, EntityHandle methodDeclaration);

  /// <summary>Adds import information to a method definition.</summary>
  /// <param name="method">The method definition handle.</param>
  /// <param name="attributes">The method import attributes.</param>
  /// <param name="name">The unmanaged method name.</param>
  /// <param name="module">The module containing the unmanaged method.</param>
  public void AddMethodImport(MethodDefinitionHandle method, MethodImportAttributes attributes, StringHandle name, ModuleReferenceHandle module);

  /// <summary>Associates a method (a getter, a setter, an adder, etc.) with a property or an event.</summary>
  /// <param name="association">The association entity handle, which can be one of the following: `System.Reflection.Metadata.EventDefinitionHandle` or `System.Reflection.Metadata.PropertyDefinitionHandle`.</param>
  /// <param name="semantics">The method semantics attributes.</param>
  /// <param name="methodDefinition">The method definition.</param>
  /// <exception cref="T:System.ArgumentException">`association` doesn't have the expected handle kind.</exception>
  public void AddMethodSemantics(EntityHandle association, MethodSemanticsAttributes semantics, MethodDefinitionHandle methodDefinition);

  /// <summary>Adds a method specification (an instantiation).</summary>
  /// <param name="method">The generic method entity handle, which can be one of the following: `System.Reflection.Metadata.MethodDefinitionHandle` or `System.Reflection.Metadata.MemberReferenceHandle`.</param>
  /// <param name="instantiation">The instantiation blob encoding the generic arguments of the method.</param>
  /// <exception cref="T:System.ArgumentException">`method` doesn't have the expected handle kind.</exception>
  /// <returns>A handle to the added method specification.</returns>
  public MethodSpecificationHandle AddMethodSpecification(EntityHandle method, BlobHandle instantiation);

  /// <summary>Call `AddModule(generation, moduleName, mvid, encId, encBaseId)` to obtain a `ModuleDefinitionHandle` value.</summary>
  public ModuleDefinitionHandle AddModule(int generation, StringHandle moduleName, GuidHandle mvid, GuidHandle encId, GuidHandle encBaseId);

  /// <summary>Call `AddModuleReference(moduleName)` to obtain a `ModuleReferenceHandle` value.</summary>
  public ModuleReferenceHandle AddModuleReference(StringHandle moduleName);

  /// <summary>Defines a nesting relationship to specified type definitions.</summary>
  /// <param name="type">The nested type definition handle.</param>
  /// <param name="enclosingType">The enclosing type definition handle.</param>
  public void AddNestedType(TypeDefinitionHandle type, TypeDefinitionHandle enclosingType);

  /// <summary>Adds a parameter definition.</summary>
  /// <param name="attributes">The parameter attributes.</param>
  /// <param name="name">Optional. The parameter name.</param>
  /// <param name="sequenceNumber">The sequence number of the parameter. A value of 0 refers to the owner method's return type; its parameters are then numbered from 1 onward.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`sequenceNumber` is greater than `System.UInt16.MaxValue`.</exception>
  /// <returns>A handle to the added parameter.</returns>
  public ParameterHandle AddParameter(ParameterAttributes attributes, StringHandle name, int sequenceNumber);

  /// <summary>Adds a property definition.</summary>
  /// <param name="attributes">The property attributes.</param>
  /// <param name="name">The property name.</param>
  /// <param name="signature">The signature of the property.</param>
  /// <returns>A handle to the added property definition.</returns>
  public PropertyDefinitionHandle AddProperty(PropertyAttributes attributes, StringHandle name, BlobHandle signature);

  /// <summary>Call `AddPropertyMap(declaringType, propertyList)`.</summary>
  public void AddPropertyMap(TypeDefinitionHandle declaringType, PropertyDefinitionHandle propertyList);

  /// <summary>Call `AddStandaloneSignature(signature)` to obtain a `StandaloneSignatureHandle` value.</summary>
  public StandaloneSignatureHandle AddStandaloneSignature(BlobHandle signature);

  /// <summary>Adds state machine method debug information.</summary>
  /// <param name="moveNextMethod">The handle of the `MoveNext` method of the state machine (the compiler-generated method).</param>
  /// <param name="kickoffMethod">The handle of the kickoff method (the user defined iterator/async method).</param>
  public void AddStateMachineMethod(MethodDefinitionHandle moveNextMethod, MethodDefinitionHandle kickoffMethod);

  /// <summary>Adds a type definition.</summary>
  /// <param name="attributes">The type attributes.</param>
  /// <param name="namespace">The type namespace.</param>
  /// <param name="name">The type name.</param>
  /// <param name="baseType">The base type entity handle, which can be one of the following: `System.Reflection.Metadata.TypeDefinitionHandle`, `System.Reflection.Metadata.TypeReferenceHandle`, `System.Reflection.Metadata.TypeSpecificationHandle`, or `null`.</param>
  /// <param name="fieldList">If the type declares fields, set this to the handle of the first one. Otherwise, set this to the handle of the first field declared by the next type definition. If no type defines any fields in the module, `System.Reflection.Metadata.Ecma335.MetadataTokens.FieldDefinitionHandle(1)`.</param>
  /// <param name="methodList">If the type declares methods, the handle of the first one. Otherwise, the handle of the first method declared by the next type definition. If no type defines any methods in the module, `System.Reflection.Metadata.Ecma335.MetadataTokens.MethodDefinitionHandle(1)`.</param>
  /// <exception cref="T:System.ArgumentException">`baseType` doesn't have the expected handle kind.</exception>
  /// <returns>A handle to the added type definition.</returns>
  public TypeDefinitionHandle AddTypeDefinition(TypeAttributes attributes, StringHandle namespace, StringHandle name, EntityHandle baseType, FieldDefinitionHandle fieldList, MethodDefinitionHandle methodList);

  /// <summary>Defines a type layout of a type definition.</summary>
  /// <param name="type">The type definition.</param>
  /// <param name="packingSize">Specifies that fields should be placed within the type instance at byte addresses which are a multiple of `packingSize`, or at natural alignment for that field type, whichever is smaller. Its value should be one of the following: 0, 1, 2, 4, 8, 16, 32, 64, or 128. A value of zero indicates that the packing size used should match the default for the current platform.</param>
  /// <param name="size">Indicates a minimum size of the type instance and is intended to allow for padding. The amount of memory allocated is the maximum of the size calculated from the layout and `size`. Note that if this directive applies to a value type, then the size will be less than 1 MB.</param>
  public void AddTypeLayout(TypeDefinitionHandle type, ushort packingSize, uint size);

  /// <summary>Adds a type reference.</summary>
  /// <param name="resolutionScope">The entity declaring the target type, which can be one of the following: `System.Reflection.Metadata.ModuleDefinitionHandle`, `System.Reflection.Metadata.ModuleReferenceHandle`, `System.Reflection.Metadata.AssemblyReferenceHandle`, `System.Reflection.Metadata.TypeReferenceHandle`, or `null`.</param>
  /// <param name="namespace">The type reference namespace.</param>
  /// <param name="name">The type reference name.</param>
  /// <exception cref="T:System.ArgumentException">`resolutionScope` doesn't have the expected handle kind.</exception>
  /// <returns>A handle to the added type reference.</returns>
  public TypeReferenceHandle AddTypeReference(EntityHandle resolutionScope, StringHandle namespace, StringHandle name);

  /// <summary>Call `AddTypeSpecification(signature)` to obtain a `TypeSpecificationHandle` value.</summary>
  public TypeSpecificationHandle AddTypeSpecification(BlobHandle signature);

  /// <summary>Adds the specified blob to the Blob heap, if it's not there already.</summary>
  /// <param name="value">The array containing the blob.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <returns>A handle to the added or existing blob.</returns>
  public BlobHandle GetOrAddBlob(byte[] value);

  /// <summary>Adds the specified blob from a byte array to the Blob heap, if it's not there already.</summary>
  /// <param name="value">The array containing the blob.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <returns>A handle to the added or existing blob.</returns>
  public BlobHandle GetOrAddBlob(ImmutableArray<byte> value);

  /// <summary>Adds the specified blob from an immutable byte array to the Blob heap, if it's not there already.</summary>
  /// <param name="value">The blob builder instance containing the blob.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <returns>A handle to the added or existing blob.</returns>
  public BlobHandle GetOrAddBlob(BlobBuilder value);

  /// <summary>Encodes a string using UTF16 encoding to a blob and adds it to the Blob heap, if it's not there already.</summary>
  /// <param name="value">The string to add.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <returns>A handle to the added or existing blob.</returns>
  public BlobHandle GetOrAddBlobUTF16(string value);

  /// <summary>Encodes a string using UTF8 encoding to a blob and adds it to the Blob heap, if it's not there already.</summary>
  /// <param name="value">The value to add.</param>
  /// <param name="allowUnpairedSurrogates">`true` to encode the unpaired surrogates as specified; `false` to replace them with the U+FFFD character.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <returns>A handle to the added or existing blob.</returns>
  public BlobHandle GetOrAddBlobUTF8(string value, bool allowUnpairedSurrogates = true);

  /// <summary>Encodes a constant value to a blob and adds it to the Blob heap, if it's not there already. Uses UTF16 to encode string constants.</summary>
  /// <param name="value">The constant value to add.</param>
  /// <returns>A handle to the added or existing blob.</returns>
  public BlobHandle GetOrAddConstantBlob(object value);

  /// <summary>Encodes a debug document name and adds it to the Blob heap, if it's not there already.</summary>
  /// <param name="value">The document name to add.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <returns>A handle to the added or existing document name blob.</returns>
  public BlobHandle GetOrAddDocumentName(string value);

  /// <summary>Adds the specified Guid to the Guid heap, if it's not there already.</summary>
  /// <param name="guid">The Guid to add.</param>
  /// <returns>A handle to the added or existing Guid.</returns>
  public GuidHandle GetOrAddGuid(Guid guid);

  /// <summary>Adds the specified string to the string heap, if it's not there already.</summary>
  /// <param name="value">The string to add.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <returns>A handle to the added or existing string.</returns>
  public StringHandle GetOrAddString(string value);

  /// <summary>Adds the specified string to the user string heap, if it's not there already.</summary>
  /// <param name="value">The string to add.</param>
  /// <exception cref="T:System.Reflection.Metadata.ImageFormatLimitationException">The remaining space on the heap is too small to fit the string.</exception>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <returns>A handle to the added or existing string. This value may be used in `System.Reflection.Metadata.Ecma335.InstructionEncoder.LoadString(System.Reflection.Metadata.UserStringHandle)`.</returns>
  public UserStringHandle GetOrAddUserString(string value);

  /// <summary>Returns the current number of items in the specified table.</summary>
  /// <param name="table">The table index.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`table` is not a valid table index.</exception>
  /// <returns>The number of items in the table.</returns>
  public int GetRowCount(TableIndex table);

  /// <summary>Returns the current number of items in each table.</summary>
  /// <returns>An array of size `System.Reflection.Metadata.Ecma335.MetadataTokens.TableCount`, with each item filled with the current row count of the corresponding table.</returns>
  public ImmutableArray<int> GetRowCounts();

  /// <summary>Reserves space on the Guid heap for a GUID.</summary>
  /// <exception cref="T:System.Reflection.Metadata.ImageFormatLimitationException">The remaining space on the heap is too small to fit the string.</exception>
  /// <returns>A handle to the reserved Guid and a `System.Reflection.Metadata.Blob` representing the GUID blob as stored on the heap.</returns>
  public ReservedBlob<GuidHandle> ReserveGuid();

  /// <summary>Reserves space on the user string heap for a string of the specified length.</summary>
  /// <param name="length">The number of characters to reserve.</param>
  /// <exception cref="T:System.Reflection.Metadata.ImageFormatLimitationException">The remaining space on the heap is too small to fit the string.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`length` is negative.</exception>
  /// <returns>A handle to the reserved user string and a `System.Reflection.Metadata.Blob` representing the entire User String blob (including its length and terminal character). The handle may be used in `System.Reflection.Metadata.Ecma335.InstructionEncoder.LoadString(System.Reflection.Metadata.UserStringHandle)`. Use `System.Reflection.Metadata.BlobWriter.WriteUserString(System.String)` to fill in the blob content.</returns>
  public ReservedBlob<UserStringHandle> ReserveUserString(int length);

  /// <summary>Sets the capacity of the specified heap.</summary>
  /// <param name="heap">The heap index.</param>
  /// <param name="byteCount">The number of bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`heap` is not a valid heap index. -or- `byteCount` is negative.</exception>
  public void SetCapacity(HeapIndex heap, int byteCount);

  /// <summary>Sets the capacity of the specified table.</summary>
  /// <param name="table">The table index.</param>
  /// <param name="rowCount">The number of rows in the table.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`table` is not a valid table index. -or- `rowCount` is negative.</exception>
  public void SetCapacity(TableIndex table, int rowCount);
}
