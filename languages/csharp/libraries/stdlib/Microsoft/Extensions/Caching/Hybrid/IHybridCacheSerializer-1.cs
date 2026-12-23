using Microsoft.Extensions.Caching.Hybrid;

/// <summary>Provides per-type serialization and deserialization support for `Microsoft.Extensions.Caching.Hybrid.HybridCache`.</summary>
public interface IHybridCacheSerializer<T> {

  /// <summary>Deserializes a `T` value from the provided `source`.</summary>
  public T Deserialize(ReadOnlySequence<byte> source);

  /// <summary>Serializes `value` to the provided `target`.</summary>
  public void Serialize(T value, IBufferWriter<byte> target);
}
