using System.Reflection.PortableExecutable;

/// <summary>Use `SectionLocation` from `System.Reflection.PortableExecutable.SectionLocation`.</summary>
public struct SectionLocation {

  /// <summary>Access the `int` property `SectionLocation.PointerToRawData`.</summary>
  public int PointerToRawData { get; }

  /// <summary>Access the `int` property `SectionLocation.RelativeVirtualAddress`.</summary>
  public int RelativeVirtualAddress { get; }

  /// <summary>Call `new SectionLocation(relativeVirtualAddress, pointerToRawData)`.</summary>
  public SectionLocation(int relativeVirtualAddress, int pointerToRawData);
}
