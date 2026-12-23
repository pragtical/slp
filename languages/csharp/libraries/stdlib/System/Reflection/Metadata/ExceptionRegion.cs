using System.Reflection.Metadata;

/// <summary>Use `ExceptionRegion` from `System.Reflection.Metadata.ExceptionRegion`.</summary>
public struct ExceptionRegion {

  /// <summary>Gets a TypeRef, TypeDef, or TypeSpec handle if the region represents a catch, or a nil token otherwise (`default`(`System.Reflection.Metadata.EntityHandle`)).</summary>
  public EntityHandle CatchType { get; }

  /// <summary>Gets the IL offset of the start of the filter block, or -1 if the region is not a filter.</summary>
  public int FilterOffset { get; }

  /// <summary>Gets the length in bytes of the exception handler.</summary>
  public int HandlerLength { get; }

  /// <summary>Gets the starting IL offset of the exception handler.</summary>
  public int HandlerOffset { get; }

  /// <summary>Access the `ExceptionRegionKind` property `ExceptionRegion.Kind`.</summary>
  public ExceptionRegionKind Kind { get; }

  /// <summary>Gets the length in bytes of the try block.</summary>
  public int TryLength { get; }

  /// <summary>Gets the starting IL offset of the try block.</summary>
  public int TryOffset { get; }
}
