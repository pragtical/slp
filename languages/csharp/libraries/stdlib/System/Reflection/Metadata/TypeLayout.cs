using System.Reflection.Metadata;

/// <summary>Use `TypeLayout` from `System.Reflection.Metadata.TypeLayout`.</summary>
public struct TypeLayout {

  /// <summary>Access the `bool` property `TypeLayout.IsDefault`.</summary>
  public bool IsDefault { get; }

  /// <summary>Access the `int` property `TypeLayout.PackingSize`.</summary>
  public int PackingSize { get; }

  /// <summary>Access the `int` property `TypeLayout.Size`.</summary>
  public int Size { get; }

  /// <summary>Call `new TypeLayout(size, packingSize)`.</summary>
  public TypeLayout(int size, int packingSize);
}
