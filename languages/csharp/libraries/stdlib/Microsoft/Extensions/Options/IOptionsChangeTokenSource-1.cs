using Microsoft.Extensions.Options;

/// <summary>Fetches a `Microsoft.Extensions.Primitives.IChangeToken` that's used for tracking options changes.</summary>
public interface IOptionsChangeTokenSource<TOptions> {

  /// <summary>Gets the name of the option instance being changed.</summary>
  public string Name { get; }

  /// <summary>Returns a `Microsoft.Extensions.Primitives.IChangeToken` that can be used to register a change notification callback.</summary>
  /// <returns>A change token.</returns>
  public IChangeToken GetChangeToken();
}
