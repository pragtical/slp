using System.Reflection.Metadata.Ecma335;

/// <summary>Use `CodedIndex` from `System.Reflection.Metadata.Ecma335.CodedIndex`.</summary>
public class CodedIndex {

  /// <summary>Calculates a CustomAttributeType coded index for the specified handle.</summary>
  /// <param name="handle">`System.Reflection.Metadata.MethodDefinitionHandle` or `System.Reflection.Metadata.MemberReferenceHandle`.</param>
  /// <exception cref="T:System.ArgumentException">The handle type is unexpected.</exception>
  public static int CustomAttributeType(EntityHandle handle);

  /// <summary>Calculates a HasConstant coded index for the specified handle.</summary>
  /// <param name="handle">`System.Reflection.Metadata.ParameterHandle`, `System.Reflection.Metadata.FieldDefinitionHandle`, or `System.Reflection.Metadata.PropertyDefinitionHandle`.</param>
  /// <exception cref="T:System.ArgumentException">The handle type is unexpected.</exception>
  public static int HasConstant(EntityHandle handle);

  /// <summary>Calculates a HasCustomAttribute coded index for the specified handle.</summary>
  /// <param name="handle">`System.Reflection.Metadata.MethodDefinitionHandle`, `System.Reflection.Metadata.FieldDefinitionHandle`, `System.Reflection.Metadata.TypeReferenceHandle`, `System.Reflection.Metadata.TypeDefinitionHandle`, `System.Reflection.Metadata.ParameterHandle`, `System.Reflection.Metadata.InterfaceImplementationHandle`, `System.Reflection.Metadata.MemberReferenceHandle`, `System.Reflection.Metadata.ModuleDefinitionHandle`, `System.Reflection.Metadata.DeclarativeSecurityAttributeHandle`, `System.Reflection.Metadata.PropertyDefinitionHandle`, `System.Reflection.Metadata.EventDefinitionHandle`, `System.Reflection.Metadata.StandaloneSignatureHandle`, `System.Reflection.Metadata.ModuleReferenceHandle`, `System.Reflection.Metadata.TypeSpecificationHandle`, `System.Reflection.Metadata.AssemblyDefinitionHandle`, `System.Reflection.Metadata.AssemblyReferenceHandle`, `System.Reflection.Metadata.AssemblyFileHandle`, `System.Reflection.Metadata.ExportedTypeHandle`, `System.Reflection.Metadata.ManifestResourceHandle`, `System.Reflection.Metadata.GenericParameterHandle`, `System.Reflection.Metadata.GenericParameterConstraintHandle` or `System.Reflection.Metadata.MethodSpecificationHandle`.</param>
  /// <exception cref="T:System.ArgumentException">The handle type is unexpected.</exception>
  public static int HasCustomAttribute(EntityHandle handle);

  /// <summary>Calculates a HasCustomDebugInformation coded index for the specified handle.</summary>
  /// <param name="handle">`System.Reflection.Metadata.MethodDefinitionHandle`, `System.Reflection.Metadata.FieldDefinitionHandle`, `System.Reflection.Metadata.TypeReferenceHandle`, `System.Reflection.Metadata.TypeDefinitionHandle`, `System.Reflection.Metadata.ParameterHandle`, `System.Reflection.Metadata.InterfaceImplementationHandle`, `System.Reflection.Metadata.MemberReferenceHandle`, `System.Reflection.Metadata.ModuleDefinitionHandle`, `System.Reflection.Metadata.DeclarativeSecurityAttributeHandle`, `System.Reflection.Metadata.PropertyDefinitionHandle`, `System.Reflection.Metadata.EventDefinitionHandle`, `System.Reflection.Metadata.StandaloneSignatureHandle`, `System.Reflection.Metadata.ModuleReferenceHandle`, `System.Reflection.Metadata.TypeSpecificationHandle`, `System.Reflection.Metadata.AssemblyDefinitionHandle`, `System.Reflection.Metadata.AssemblyReferenceHandle`, `System.Reflection.Metadata.AssemblyFileHandle`, `System.Reflection.Metadata.ExportedTypeHandle`, `System.Reflection.Metadata.ManifestResourceHandle`, `System.Reflection.Metadata.GenericParameterHandle`, `System.Reflection.Metadata.GenericParameterConstraintHandle`, `System.Reflection.Metadata.MethodSpecificationHandle`, `System.Reflection.Metadata.DocumentHandle`, `System.Reflection.Metadata.LocalScopeHandle`, `System.Reflection.Metadata.LocalVariableHandle`, `System.Reflection.Metadata.LocalConstantHandle` or `System.Reflection.Metadata.ImportScopeHandle`.</param>
  /// <exception cref="T:System.ArgumentException">The handle type is unexpected.</exception>
  public static int HasCustomDebugInformation(EntityHandle handle);

  /// <summary>Calculates a HasDeclSecurity coded index for the specified handle.</summary>
  /// <param name="handle">`System.Reflection.Metadata.TypeDefinitionHandle`, `System.Reflection.Metadata.MethodDefinitionHandle`, or `System.Reflection.Metadata.AssemblyDefinitionHandle`.</param>
  /// <exception cref="T:System.ArgumentException">The handle type is unexpected.</exception>
  public static int HasDeclSecurity(EntityHandle handle);

  /// <summary>Calculates a HasFieldMarshal coded index for the specified handle.</summary>
  /// <param name="handle">`System.Reflection.Metadata.ParameterHandle` or `System.Reflection.Metadata.FieldDefinitionHandle`.</param>
  /// <exception cref="T:System.ArgumentException">The handle type is unexpected.</exception>
  public static int HasFieldMarshal(EntityHandle handle);

  /// <summary>Calculates a HasSemantics coded index for the specified handle.</summary>
  /// <param name="handle">`System.Reflection.Metadata.EventDefinitionHandle` or `System.Reflection.Metadata.PropertyDefinitionHandle`.</param>
  /// <exception cref="T:System.ArgumentException">The handle type is unexpected.</exception>
  public static int HasSemantics(EntityHandle handle);

  /// <summary>Calculates an implementation coded index for the specified handle.</summary>
  /// <param name="handle">`System.Reflection.Metadata.AssemblyFileHandle`, `System.Reflection.Metadata.ExportedTypeHandle` or `System.Reflection.Metadata.AssemblyReferenceHandle`.</param>
  /// <exception cref="T:System.ArgumentException">The handle type is unexpected.</exception>
  public static int Implementation(EntityHandle handle);

  /// <summary>Calculates a MemberForwarded coded index for the specified handle.</summary>
  /// <param name="handle">`System.Reflection.Metadata.FieldDefinition`, `System.Reflection.Metadata.MethodDefinition`.</param>
  /// <exception cref="T:System.ArgumentException">The handle type is unexpected.</exception>
  public static int MemberForwarded(EntityHandle handle);

  /// <summary>Calculates a MemberRefParent coded index for the specified handle.</summary>
  /// <param name="handle">`System.Reflection.Metadata.TypeDefinitionHandle`, `System.Reflection.Metadata.TypeReferenceHandle`, `System.Reflection.Metadata.ModuleReferenceHandle`, `System.Reflection.Metadata.MethodDefinitionHandle`, or `System.Reflection.Metadata.TypeSpecificationHandle`.</param>
  /// <exception cref="T:System.ArgumentException">The handle type is unexpected.</exception>
  public static int MemberRefParent(EntityHandle handle);

  /// <summary>Calculates a MethodDefOrRef coded index for the specified handle.</summary>
  /// <param name="handle">`System.Reflection.Metadata.MethodDefinitionHandle` or `System.Reflection.Metadata.MemberReferenceHandle`.</param>
  /// <exception cref="T:System.ArgumentException">The handle type is unexpected.</exception>
  public static int MethodDefOrRef(EntityHandle handle);

  /// <summary>Calculates a ResolutionScope coded index for the specified handle.</summary>
  /// <param name="handle">`System.Reflection.Metadata.ModuleDefinitionHandle`, `System.Reflection.Metadata.ModuleReferenceHandle`, `System.Reflection.Metadata.AssemblyReferenceHandle` or `System.Reflection.Metadata.TypeReferenceHandle`.</param>
  /// <exception cref="T:System.ArgumentException">The handle type is unexpected.</exception>
  public static int ResolutionScope(EntityHandle handle);

  /// <summary>Calculates a TypeDefOrRef coded index for the specified handle.</summary>
  /// <param name="handle">`System.Reflection.Metadata.TypeDefinitionHandle` or `System.Reflection.Metadata.TypeReferenceHandle`.</param>
  /// <exception cref="T:System.ArgumentException">The handle type is unexpected.</exception>
  public static int TypeDefOrRef(EntityHandle handle);

  /// <summary>Calculates a TypeDefOrRefOrSpec coded index for the specified handle.</summary>
  /// <param name="handle">`System.Reflection.Metadata.TypeDefinitionHandle`, `System.Reflection.Metadata.TypeReferenceHandle` or `System.Reflection.Metadata.TypeSpecificationHandle`.</param>
  /// <exception cref="T:System.ArgumentException">The handle type is unexpected.</exception>
  public static int TypeDefOrRefOrSpec(EntityHandle handle);

  /// <summary>Calculates a TypeOrMethodDef coded index for the specified handle.</summary>
  /// <param name="handle">`System.Reflection.Metadata.TypeDefinitionHandle` or `System.Reflection.Metadata.MethodDefinitionHandle`.</param>
  /// <exception cref="T:System.ArgumentException">The handle type is unexpected.</exception>
  public static int TypeOrMethodDef(EntityHandle handle);
}
