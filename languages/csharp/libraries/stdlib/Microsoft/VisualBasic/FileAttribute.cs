using Microsoft.VisualBasic;

/// <summary>Indicates the file attributes to use when calling file-access functions.</summary>
public enum FileAttribute {

  /// <summary>Normal (default for `Dir` and `SetAttr`). No special characteristics apply to this file. This member is equivalent to the Visual Basic constant `vbNormal`.</summary>
  Normal,

  /// <summary>Read only. This member is equivalent to the Visual Basic constant `vbReadOnly`.</summary>
  ReadOnly,

  /// <summary>Hidden. This member is equivalent to the Visual Basic constant `vbHidden`.</summary>
  Hidden,

  /// <summary>System file. This member is equivalent to the Visual Basic constant `vbSystem`.</summary>
  System,

  /// <summary>Volume label. This attribute is not valid when used with `SetAttr`. This member is equivalent to the Visual Basic constant `vbVolume`.</summary>
  Volume,

  /// <summary>Directory or folder. This member is equivalent to the Visual Basic constant `vbDirectory`.</summary>
  Directory,

  /// <summary>File has changed since last backup. This member is equivalent to the Visual Basic constant `vbArchive`.</summary>
  Archive,
}
