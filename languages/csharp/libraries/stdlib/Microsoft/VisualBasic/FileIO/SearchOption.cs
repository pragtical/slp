using Microsoft.VisualBasic.FileIO;

/// <summary>Specifies whether to search all or only top-level directories.</summary>
public enum SearchOption {

  /// <summary>Search only the specified directory and exclude subdirectories.</summary>
  SearchTopLevelOnly,

  /// <summary>Search the specified directory and all subdirectories within it. Default.</summary>
  SearchAllSubDirectories,
}
