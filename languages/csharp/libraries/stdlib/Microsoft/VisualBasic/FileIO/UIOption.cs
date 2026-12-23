using Microsoft.VisualBasic.FileIO;

/// <summary>Specifies which dialog boxes to show when copying, deleting, or moving files or directories.</summary>
public enum UIOption {

  /// <summary>Only show error dialog boxes and hide progress dialog boxes. Default.</summary>
  OnlyErrorDialogs,

  /// <summary>Show progress dialog box and any error dialog boxes.</summary>
  AllDialogs,
}
