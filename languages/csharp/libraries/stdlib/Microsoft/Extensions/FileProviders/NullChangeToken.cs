using Microsoft.Extensions.FileProviders;

/// <summary>An empty change token that doesn't raise any change callbacks.</summary>
public class NullChangeToken {

  /// <summary>Gets a value that's always `false`.</summary>
  public bool ActiveChangeCallbacks { get; }

  /// <summary>Gets a value that's always `false`.</summary>
  public bool HasChanged { get; }

  /// <summary>Gets a singleton instance of `Microsoft.Extensions.FileProviders.NullChangeToken`.</summary>
  public static NullChangeToken Singleton { get; }

  /// <summary>Always returns an empty disposable object. Callbacks will never be called.</summary>
  /// <param name="callback">This parameter is ignored.</param>
  /// <param name="state">This parameter is ignored.</param>
  /// <returns>A disposable object that no-ops on dispose.</returns>
  public IDisposable RegisterChangeCallback(Action<object> callback, object state);
}
