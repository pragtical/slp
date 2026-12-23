using Microsoft.VisualBasic.FileIO;

/// <summary>Specifies whether a file should be deleted permanently or placed in the Recycle Bin.</summary>
public enum RecycleOption {

  /// <summary>Delete the file or directory permanently. Default.</summary>
  DeletePermanently,

  /// <summary>Send the file or directory to the Recycle Bin.</summary>
  SendToRecycleBin,
}
