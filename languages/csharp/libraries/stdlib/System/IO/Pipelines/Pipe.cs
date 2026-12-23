using System.IO.Pipelines;

/// <summary>The default `System.IO.Pipelines.PipeWriter` and `System.IO.Pipelines.PipeReader` implementation.</summary>
public class Pipe {

  /// <summary>Gets the `System.IO.Pipelines.PipeReader` for this pipe.</summary>
  /// <returns>A `System.IO.Pipelines.PipeReader` instance for this pipe.</returns>
  public PipeReader Reader { get; }

  /// <summary>Gets the `System.IO.Pipelines.PipeWriter` for this pipe.</summary>
  /// <returns>A `System.IO.Pipelines.PipeWriter` instance for this pipe.</returns>
  public PipeWriter Writer { get; }

  /// <summary>Initializes a new instance of the `System.IO.Pipelines.Pipe` class using `System.IO.Pipelines.PipeOptions.Default` as options.</summary>
  public Pipe();

  /// <summary>Initializes a new instance of the `System.IO.Pipelines.Pipe` class with the specified options.</summary>
  /// <param name="options">The set of options for this pipe.</param>
  public Pipe(PipeOptions options);

  /// <summary>Resets the pipe.</summary>
  public void Reset();
}
