using System.Threading;

/// <summary>Represents a work item that can be executed by the `System.Threading.ThreadPool`.</summary>
public interface IThreadPoolWorkItem {

  /// <summary>Executes the work item on the thread pool.</summary>
  public void Execute();
}
