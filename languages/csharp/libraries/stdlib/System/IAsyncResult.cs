using System;

/// <summary>Represents the status of an asynchronous operation.</summary>
public interface IAsyncResult {

  /// <summary>Gets a user-defined object that qualifies or contains information about an asynchronous operation.</summary>
  /// <returns>A user-defined object that qualifies or contains information about an asynchronous operation.</returns>
  public object AsyncState { get; }

  /// <summary>Gets a `System.Threading.WaitHandle` that is used to wait for an asynchronous operation to complete.</summary>
  /// <returns>A `System.Threading.WaitHandle` that is used to wait for an asynchronous operation to complete.</returns>
  public WaitHandle AsyncWaitHandle { get; }

  /// <summary>Gets a value that indicates whether the asynchronous operation completed synchronously.</summary>
  /// <returns>`true` if the asynchronous operation completed synchronously; otherwise, `false`.</returns>
  public bool CompletedSynchronously { get; }

  /// <summary>Gets a value that indicates whether the asynchronous operation has completed.</summary>
  /// <returns>`true` if the operation is complete; otherwise, `false`.</returns>
  public bool IsCompleted { get; }
}
