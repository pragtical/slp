using Microsoft.VisualBasic;

/// <summary>Indicates which buttons to display when calling the `MsgBox` function.</summary>
public enum MsgBoxStyle {

  /// <summary>Application modal message box. This member is equivalent to the Visual Basic constant `vbApplicationModal`.</summary>
  ApplicationModal,

  /// <summary>First button is default. This member is equivalent to the Visual Basic constant `vbDefaultButton1`.</summary>
  DefaultButton1,

  /// <summary>OK button only (default). This member is equivalent to the Visual Basic constant `vbOKOnly`.</summary>
  OkOnly,

  /// <summary>OK and Cancel buttons. This member is equivalent to the Visual Basic constant `vbOKCancel`.</summary>
  OkCancel,

  /// <summary>Abort, Retry, and Ignore buttons. This member is equivalent to the Visual Basic constant `vbAbortRetryIgnore`.</summary>
  AbortRetryIgnore,

  /// <summary>Yes, No, and Cancel buttons. This member is equivalent to the Visual Basic constant `vbYesNoCancel`.</summary>
  YesNoCancel,

  /// <summary>Yes and No buttons. This member is equivalent to the Visual Basic constant `vbYesNo`.</summary>
  YesNo,

  /// <summary>Retry and Cancel buttons. This member is equivalent to the Visual Basic constant `vbRetryCancel`.</summary>
  RetryCancel,

  /// <summary>Critical message. This member is equivalent to the Visual Basic constant `vbCritical`.</summary>
  Critical,

  /// <summary>Warning query. This member is equivalent to the Visual Basic constant `vbQuestion`.</summary>
  Question,

  /// <summary>Warning message. This member is equivalent to the Visual Basic constant `vbExclamation`.</summary>
  Exclamation,

  /// <summary>Information message. This member is equivalent to the Visual Basic constant `vbInformation`.</summary>
  Information,

  /// <summary>Second button is default. This member is equivalent to the Visual Basic constant `vbDefaultButton2`.</summary>
  DefaultButton2,

  /// <summary>Third button is default. This member is equivalent to the Visual Basic constant `vbDefaultButton3`.</summary>
  DefaultButton3,

  /// <summary>System modal message box. This member is equivalent to the Visual Basic constant `vbSystemModal`.</summary>
  SystemModal,

  /// <summary>Help text. This member is equivalent to the Visual Basic constant `vbMsgBoxHelp`.</summary>
  MsgBoxHelp,

  /// <summary>Foreground message box window. This member is equivalent to the Visual Basic constant `vbMsgBoxSetForeground`.</summary>
  MsgBoxSetForeground,

  /// <summary>Right-aligned text. This member is equivalent to the Visual Basic constant `vbMsgBoxRight`.</summary>
  MsgBoxRight,

  /// <summary>Right-to-left reading text (Hebrew and Arabic systems). This member is equivalent to the Visual Basic constant `vbMsgBoxRtlReading`.</summary>
  MsgBoxRtlReading,
}
