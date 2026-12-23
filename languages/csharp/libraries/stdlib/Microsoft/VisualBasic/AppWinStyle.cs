using Microsoft.VisualBasic;

/// <summary>Indicates the window style to use for the invoked program when calling the `Shell` function.</summary>
public enum AppWinStyle {

  /// <summary>Window is hidden and focus is passed to the hidden window. This member is equivalent to the Visual Basic constant `vbHide`.</summary>
  Hide,

  /// <summary>Window has focus and is restored to its original size and position. This member is equivalent to the Visual Basic constant `vbNormalFocus`.</summary>
  NormalFocus,

  /// <summary>Window is displayed as an icon with focus. This member is equivalent to the Visual Basic constant `vbMinimizedFocus`.</summary>
  MinimizedFocus,

  /// <summary>Window is maximized with focus. This member is equivalent to the Visual Basic constant `vbMaximizedFocus`.</summary>
  MaximizedFocus,

  /// <summary>Window is restored to its most recent size and position. The currently active window remains active. This member is equivalent to the Visual Basic constant `vbNormalNoFocus`.</summary>
  NormalNoFocus,

  /// <summary>Window is displayed as an icon. The currently active window remains active. This member is equivalent to the Visual Basic constant `vbMinimizedNoFocus`.</summary>
  MinimizedNoFocus,
}
