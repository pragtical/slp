using Microsoft.VisualBasic;

/// <summary>Indicates the type of procedure being invoked when calling the `CallByName` function.</summary>
public enum CallType {

  /// <summary>A method is being invoked. This member is equivalent to the Visual Basic constant `vbMethod`.</summary>
  Method,

  /// <summary>A property value is being retrieved. This member is equivalent to the Visual Basic constant `vbGet`.</summary>
  Get,

  /// <summary>An Object property value is being determined. This member is equivalent to the Visual Basic constant `vbLet`.</summary>
  Let,

  /// <summary>A property value is being determined. This member is equivalent to the Visual Basic constant `vbSet`.</summary>
  Set,
}
