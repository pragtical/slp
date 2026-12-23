using System;

/// <summary>Defines a provider for progress updates.</summary>
public interface IProgress<T> {

  /// <summary>Reports a progress update.</summary>
  /// <param name="value">The value of the updated progress.</param>
  public void Report(T value);
}
