using System.Runtime.CompilerServices;

/// <summary>Provides a type that can be used to configure how awaits on an `System.IAsyncDisposable` are performed.</summary>
public struct ConfiguredAsyncDisposable {

  /// <summary>Asynchronously releases the unmanaged resources used by the `System.Runtime.CompilerServices.ConfiguredAsyncDisposable`.</summary>
  /// <returns>A task that represents the asynchronous dispose operation.</returns>
  public ConfiguredValueTaskAwaitable DisposeAsync();
}
