using System.IO.Pipes;

/// <summary>Provides options for creating a `System.IO.Pipes.PipeStream` object. This enumeration has a `System.FlagsAttribute` attribute that allows a bitwise combination of its member values.</summary>
public enum PipeOptions {

  /// <summary>Indicates that the system should write through any intermediate cache and go directly to the pipe.</summary>
  WriteThrough,

  /// <summary>Indicates that there are no additional parameters.</summary>
  None,

  /// <summary>When used to create a `System.IO.Pipes.NamedPipeServerStream` instance, indicates that the pipe can only be connected to a client created by the same user. When used to create a `System.IO.Pipes.NamedPipeClientStream` instance, indicates that the pipe can only connect to a server created by the same user. On Windows, it verifies both the user account and elevation level.</summary>
  CurrentUserOnly,

  /// <summary>Indicates that the pipe can be used for asynchronous reading and writing.</summary>
  Asynchronous,

  /// <summary>Read `PipeOptions.FirstPipeInstance` as a `PipeOptions` value.</summary>
  FirstPipeInstance,
}
