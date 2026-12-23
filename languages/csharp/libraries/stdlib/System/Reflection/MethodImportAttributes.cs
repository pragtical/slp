using System.Reflection;

/// <summary>Specifies flags for the unmanaged method import attributes.</summary>
public enum MethodImportAttributes {

  /// <summary>Specifies default method import attributes.</summary>
  None,

  /// <summary>Specifies that the Common Language Runtime should not try an entry-point names with charset-specific suffixes when searching for the imported method.</summary>
  ExactSpelling,

  /// <summary>Specifies that strings are marshalled as multiple-byte character strings: the system default Windows (ANSI) code page on Windows, and UTF-8 on Unix.</summary>
  CharSetAnsi,

  /// <summary>Specifies that strings are marshalled as Unicode 2-byte character strings.</summary>
  CharSetUnicode,

  /// <summary>Specifies that the character set is chosen automatically. See Charsets and marshaling for details.</summary>
  CharSetAuto,

  /// <summary>Specifies the character set used for string marshalling.</summary>
  CharSetMask,

  /// <summary>Specifies that the best-fit mapping behavior when converting Unicode characters to ANSI characters is enabled.</summary>
  BestFitMappingEnable,

  /// <summary>Specifies that the best-fit mapping behavior when converting Unicode characters to ANSI characters is disabled.</summary>
  BestFitMappingDisable,

  /// <summary>Specifies whether the best-fit mapping behavior when converting Unicode characters to ANSI characters is enabled or disabled.</summary>
  BestFitMappingMask,

  /// <summary>Specifies that the imported method calls the SetLastError Windows API function before returning.</summary>
  SetLastError,

  /// <summary>Specifies that the default platform calling convention is used.</summary>
  CallingConventionWinApi,

  /// <summary>Specifies that the calling convention is CDecl.</summary>
  CallingConventionCDecl,

  /// <summary>Specifies that the calling convention is StdCall.</summary>
  CallingConventionStdCall,

  /// <summary>Specifies that the calling convention is ThisCall.</summary>
  CallingConventionThisCall,

  /// <summary>Specifies that the calling convention is FastCall.</summary>
  CallingConventionFastCall,

  /// <summary>Specifies the calling convention.</summary>
  CallingConventionMask,

  /// <summary>Specifies that an exception should be thrown when an unmappable Unicode character is converted to an ANSI character.</summary>
  ThrowOnUnmappableCharEnable,

  /// <summary>Specifies that an exception should not be thrown when an unmappable Unicode character is converted to an ANSI character.</summary>
  ThrowOnUnmappableCharDisable,

  /// <summary>Specifies whether an exception should be thrown when an unmappable Unicode character is converted to an ANSI character.</summary>
  ThrowOnUnmappableCharMask,
}
