using System.Reflection.Metadata.Ecma335;

/// <summary>Use `ExceptionRegionEncoder` from `System.Reflection.Metadata.Ecma335.ExceptionRegionEncoder`.</summary>
public struct ExceptionRegionEncoder {

  /// <summary>The underlying builder.</summary>
  public BlobBuilder Builder { get; }

  /// <summary>`true` if the encoder uses small format.</summary>
  public bool HasSmallFormat { get; }

  /// <summary>Adds an exception clause.</summary>
  /// <param name="kind">Clause kind.</param>
  /// <param name="tryOffset">Try block start offset.</param>
  /// <param name="tryLength">Try block length.</param>
  /// <param name="handlerOffset">Handler start offset.</param>
  /// <param name="handlerLength">Handler length.</param>
  /// <param name="catchType">`System.Reflection.Metadata.TypeDefinitionHandle`, `System.Reflection.Metadata.TypeReferenceHandle` or `System.Reflection.Metadata.TypeSpecificationHandle`, or nil if `kind` is not `System.Reflection.Metadata.ExceptionRegionKind.Catch`.</param>
  /// <param name="filterOffset">Offset of the filter block, or 0 if the `kind` is not `System.Reflection.Metadata.ExceptionRegionKind.Filter`.</param>
  /// <exception cref="T:System.ArgumentException">`catchType` is invalid.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`kind` has an invalid value. -or- `tryOffset`, `tryLength`, `handlerOffset`, or `handlerLength` is out of range.</exception>
  /// <exception cref="T:System.InvalidOperationException">Method body was not declared to have exception regions.</exception>
  /// <returns>Encoder for the next clause.</returns>
  public ExceptionRegionEncoder Add(ExceptionRegionKind kind, int tryOffset, int tryLength, int handlerOffset, int handlerLength, EntityHandle catchType = default, int filterOffset = 0);

  /// <summary>Adds a fault clause.</summary>
  /// <param name="tryOffset">Try block start offset.</param>
  /// <param name="tryLength">Try block length.</param>
  /// <param name="handlerOffset">Handler start offset.</param>
  /// <param name="handlerLength">Handler length.</param>
  /// <param name="catchType">`System.Reflection.Metadata.TypeDefinitionHandle`, `System.Reflection.Metadata.TypeReferenceHandle` or `System.Reflection.Metadata.TypeSpecificationHandle`.</param>
  /// <exception cref="T:System.ArgumentException">`catchType` is invalid.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`tryOffset`, `tryLength`, `handlerOffset` or `handlerLength` is out of range.</exception>
  /// <exception cref="T:System.InvalidOperationException">Method body was not declared to have exception regions.</exception>
  /// <returns>Encoder for the next clause.</returns>
  public ExceptionRegionEncoder AddCatch(int tryOffset, int tryLength, int handlerOffset, int handlerLength, EntityHandle catchType);

  /// <summary>Adds a fault clause.</summary>
  /// <param name="tryOffset">Try block start offset.</param>
  /// <param name="tryLength">Try block length.</param>
  /// <param name="handlerOffset">Handler start offset.</param>
  /// <param name="handlerLength">Handler length.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`tryOffset`, `tryLength`, `handlerOffset` or `handlerLength` is out of range.</exception>
  /// <exception cref="T:System.InvalidOperationException">Method body was not declared to have exception regions.</exception>
  /// <returns>Encoder for the next clause.</returns>
  public ExceptionRegionEncoder AddFault(int tryOffset, int tryLength, int handlerOffset, int handlerLength);

  /// <summary>Adds a fault clause.</summary>
  /// <param name="tryOffset">Try block start offset.</param>
  /// <param name="tryLength">Try block length.</param>
  /// <param name="handlerOffset">Handler start offset.</param>
  /// <param name="handlerLength">Handler length.</param>
  /// <param name="filterOffset">Offset of the filter block.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`tryOffset`, `tryLength`, `handlerOffset` or `handlerLength` is out of range.</exception>
  /// <exception cref="T:System.InvalidOperationException">Method body was not declared to have exception regions.</exception>
  /// <returns>Encoder for the next clause.</returns>
  public ExceptionRegionEncoder AddFilter(int tryOffset, int tryLength, int handlerOffset, int handlerLength, int filterOffset);

  /// <summary>Adds a finally clause.</summary>
  /// <param name="tryOffset">Try block start offset.</param>
  /// <param name="tryLength">Try block length.</param>
  /// <param name="handlerOffset">Handler start offset.</param>
  /// <param name="handlerLength">Handler length.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`tryOffset`, `tryLength`, `handlerOffset` or `handlerLength` is out of range.</exception>
  /// <exception cref="T:System.InvalidOperationException">Method body was not declared to have exception regions.</exception>
  /// <returns>Encoder for the next clause.</returns>
  public ExceptionRegionEncoder AddFinally(int tryOffset, int tryLength, int handlerOffset, int handlerLength);

  /// <summary>Returns `true` if the region fits small format.</summary>
  /// <param name="startOffset">Start offset of the region.</param>
  /// <param name="length">Length of the region.</param>
  public static bool IsSmallExceptionRegion(int startOffset, int length);

  /// <summary>Returns `true` if the number of exception regions first small format.</summary>
  /// <param name="exceptionRegionCount">Number of exception regions.</param>
  public static bool IsSmallRegionCount(int exceptionRegionCount);
}
