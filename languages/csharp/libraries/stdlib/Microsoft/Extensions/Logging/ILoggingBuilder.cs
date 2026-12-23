using Microsoft.Extensions.Logging;

/// <summary>An interface for configuring logging providers.</summary>
public interface ILoggingBuilder {

  /// <summary>Gets the `Microsoft.Extensions.DependencyInjection.IServiceCollection` where Logging services are configured.</summary>
  public IServiceCollection Services { get; }
}
