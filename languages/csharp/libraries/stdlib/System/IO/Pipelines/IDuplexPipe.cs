using System.IO.Pipelines;

/// <summary>Defines a class that provides a duplex pipe from which data can be read from and written to.</summary>
public interface IDuplexPipe {

  /// <summary>Gets the `System.IO.Pipelines.PipeReader` half of the duplex pipe.</summary>
  public PipeReader Input { get; }

  /// <summary>Gets the `System.IO.Pipelines.PipeWriter` half of the duplex pipe.</summary>
  public PipeWriter Output { get; }
}
