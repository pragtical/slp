using System.IO.Pipes;

/// <summary>Specifies the direction of the pipe.</summary>
public enum PipeDirection {

  /// <summary>Specifies that the pipe direction is in.</summary>
  In,

  /// <summary>Specifies that the pipe direction is out.</summary>
  Out,

  /// <summary>Specifies that the pipe direction is two-way.</summary>
  InOut,
}
