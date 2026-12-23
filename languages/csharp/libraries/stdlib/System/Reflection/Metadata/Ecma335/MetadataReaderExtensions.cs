using System.Reflection.Metadata.Ecma335;

/// <summary>Provides extension methods for working with certain raw elements of the ECMA-335 metadata tables and heaps.</summary>
public class MetadataReaderExtensions {

  /// <summary>Enumerates entries of EnC log.</summary>
  /// <exception cref="T:System.ArgumentNullException">`reader` is `null`.</exception>
  public static IEnumerable<EditAndContinueLogEntry> GetEditAndContinueLogEntries(MetadataReader reader);

  /// <summary>Enumerates entries of EnC map.</summary>
  /// <exception cref="T:System.ArgumentNullException">`reader` is `null`.</exception>
  public static IEnumerable<EntityHandle> GetEditAndContinueMapEntries(MetadataReader reader);

  /// <summary>Returns the offset from the start of metadata to the specified heap.</summary>
  /// <exception cref="T:System.ArgumentNullException">`reader` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`heapIndex` is not a valid heap index.</exception>
  public static int GetHeapMetadataOffset(MetadataReader reader, HeapIndex heapIndex);

  /// <summary>Returns the size of the specified heap.</summary>
  /// <exception cref="T:System.ArgumentNullException">`reader` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`heapIndex` is not a valid heap index.</exception>
  public static int GetHeapSize(MetadataReader reader, HeapIndex heapIndex);

  /// <summary>Returns the handle to the `System.Reflection.Metadata.Blob` that follows the given one in the `System.Reflection.Metadata.Blob` heap or a nil handle if it is the last one.</summary>
  /// <exception cref="T:System.ArgumentNullException">`reader` is `null`.</exception>
  public static BlobHandle GetNextHandle(MetadataReader reader, BlobHandle handle);

  /// <summary>Returns the a handle to the string that follows the given one in the string heap, or a nil handle if it is the last one.</summary>
  /// <exception cref="T:System.ArgumentNullException">`reader` is `null`.</exception>
  public static StringHandle GetNextHandle(MetadataReader reader, StringHandle handle);

  /// <summary>Returns the a handle to the UserString that follows the given one in the UserString heap or a nil handle if it is the last one.</summary>
  /// <exception cref="T:System.ArgumentNullException">`reader` is `null`.</exception>
  public static UserStringHandle GetNextHandle(MetadataReader reader, UserStringHandle handle);

  /// <summary>Returns the offset from the start of metadata to the specified table.</summary>
  /// <exception cref="T:System.ArgumentNullException">`reader` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`tableIndex` is not a valid table index.</exception>
  public static int GetTableMetadataOffset(MetadataReader reader, TableIndex tableIndex);

  /// <summary>Returns the number of rows in the specified table.</summary>
  /// <exception cref="T:System.ArgumentNullException">`reader` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`tableIndex` is not a valid table index.</exception>
  public static int GetTableRowCount(MetadataReader reader, TableIndex tableIndex);

  /// <summary>Returns the size of a row in the specified table.</summary>
  /// <exception cref="T:System.ArgumentNullException">`reader` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`tableIndex` is not a valid table index.</exception>
  public static int GetTableRowSize(MetadataReader reader, TableIndex tableIndex);

  /// <summary>Enumerate types that define one or more events.</summary>
  /// <returns>The resulting sequence corresponds exactly to entries in EventMap table, i.e. n-th returned `System.Reflection.Metadata.TypeDefinitionHandle` is stored in n-th row of EventMap.</returns>
  public static IEnumerable<TypeDefinitionHandle> GetTypesWithEvents(MetadataReader reader);

  /// <summary>Enumerate types that define one or more properties.</summary>
  /// <returns>The resulting sequence corresponds exactly to entries in the property map table, that is, the n-th returned `System.Reflection.Metadata.TypeDefinitionHandle` is stored in n-th row of the property map.</returns>
  public static IEnumerable<TypeDefinitionHandle> GetTypesWithProperties(MetadataReader reader);

  /// <summary>Given a type handle and a raw type kind found in a signature blob determines whether the target type is a value type or a reference type.</summary>
  public static SignatureTypeKind ResolveSignatureTypeKind(MetadataReader reader, EntityHandle typeHandle, byte rawTypeKind);
}
