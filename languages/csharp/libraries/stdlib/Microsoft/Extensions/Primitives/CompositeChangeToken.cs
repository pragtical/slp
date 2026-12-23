using Microsoft.Extensions.Primitives;

/// <summary>An `Microsoft.Extensions.Primitives.IChangeToken` that represents one or more `Microsoft.Extensions.Primitives.IChangeToken` instances.</summary>
public class CompositeChangeToken {

  /// <summary>Gets a value that indicates whether any of the inner `Microsoft.Extensions.Primitives.IChangeToken` instances will proactively raise callbacks.</summary>
  public bool ActiveChangeCallbacks { get; }

  /// <summary>Returns the list of `Microsoft.Extensions.Primitives.IChangeToken` that compose the current `Microsoft.Extensions.Primitives.CompositeChangeToken`.</summary>
  public IReadOnlyList<IChangeToken> ChangeTokens { get; }

  /// <summary>Access the `bool` property `CompositeChangeToken.HasChanged`.</summary>
  public bool HasChanged { get; }

  /// <summary>Creates a new instance of `Microsoft.Extensions.Primitives.CompositeChangeToken`.</summary>
  /// <param name="changeTokens">The list of `Microsoft.Extensions.Primitives.IChangeToken` to compose.</param>
  public CompositeChangeToken(IReadOnlyList<IChangeToken> changeTokens);

  /// <summary>Call `RegisterChangeCallback(callback, state)` to obtain a `IDisposable` value.</summary>
  public IDisposable RegisterChangeCallback(Action<object> callback, object state);
}
