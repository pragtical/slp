using Microsoft.Extensions.DependencyInjection;

/// <summary>Provides static APIs for use with `Microsoft.Extensions.DependencyInjection.IKeyedServiceProvider`.</summary>
public class KeyedService {

  /// <summary>Gets a key that matches any key.</summary>
  public static object AnyKey { get; }
}
