using System.Text;

/// <summary>Defines the type of normalization to perform.</summary>
public enum NormalizationForm {

  /// <summary>Indicates that a Unicode string is normalized using full canonical decomposition, followed by the replacement of sequences with their primary composites, if possible.</summary>
  FormC,

  /// <summary>Indicates that a Unicode string is normalized using full canonical decomposition.</summary>
  FormD,

  /// <summary>Indicates that a Unicode string is normalized using full compatibility decomposition, followed by the replacement of sequences with their primary composites, if possible.</summary>
  FormKC,

  /// <summary>Indicates that a Unicode string is normalized using full compatibility decomposition.</summary>
  FormKD,
}
