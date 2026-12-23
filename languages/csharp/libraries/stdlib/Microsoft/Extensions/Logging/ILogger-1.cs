using Microsoft.Extensions.Logging;

/// <summary>A generic interface for logging where the category name is derived from the specified `TCategoryName` type name. Generally used to enable activation of a named `Microsoft.Extensions.Logging.ILogger` from dependency injection.</summary>
public interface ILogger<TCategoryName> {
}
