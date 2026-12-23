using Microsoft.VisualBasic;

/// <summary>Indicates which button was pressed on a message box, returned by the `MsgBox` function.</summary>
public enum MsgBoxResult {

  /// <summary>OK button was pressed. This member is equivalent to the Visual Basic constant `vbOK`.</summary>
  Ok,

  /// <summary>Cancel button was pressed. This member is equivalent to the Visual Basic constant `vbCancel`.</summary>
  Cancel,

  /// <summary>Abort button was pressed. This member is equivalent to the Visual Basic constant `vbAbort`.</summary>
  Abort,

  /// <summary>Retry button was pressed. This member is equivalent to the Visual Basic constant `vbRetry`.</summary>
  Retry,

  /// <summary>Ignore button was pressed. This member is equivalent to the Visual Basic constant `vbIgnore`.</summary>
  Ignore,

  /// <summary>Yes button was pressed. This member is equivalent to the Visual Basic constant `vbYes`.</summary>
  Yes,

  /// <summary>No button was pressed. This member is equivalent to the Visual Basic constant `vbNo`.</summary>
  No,
}
