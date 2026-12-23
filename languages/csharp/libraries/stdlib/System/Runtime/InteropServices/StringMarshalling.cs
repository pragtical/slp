using System.Runtime.InteropServices;

/// <summary>Specifies how strings should be marshalled for generated p/invokes</summary>
public enum StringMarshalling {

  /// <summary>Indicates a specific marshaller is supplied in `System.Runtime.InteropServices.LibraryImportAttribute.StringMarshallingCustomType`.</summary>
  Custom,

  /// <summary>Use the platform-provided UTF-8 marshaller.</summary>
  Utf8,

  /// <summary>Use the platform-provided UTF-16 marshaller.</summary>
  Utf16,
}
