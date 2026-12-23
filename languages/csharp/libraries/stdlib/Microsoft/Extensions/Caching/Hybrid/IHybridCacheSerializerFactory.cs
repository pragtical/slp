using Microsoft.Extensions.Caching.Hybrid;

/// <summary>Factory provider for per-type `Microsoft.Extensions.Caching.Hybrid.IHybridCacheSerializer` instances.</summary>
public interface IHybridCacheSerializerFactory {

  /// <summary>Requests a serializer for the provided type, if possible.</summary>
  /// <param name="serializer">The serializer.</param>
  /// <returns>`true` if the factory supports this type, `false` otherwise.</returns>
  public bool TryCreateSerializer<T>(out IHybridCacheSerializer<T> serializer);
}
