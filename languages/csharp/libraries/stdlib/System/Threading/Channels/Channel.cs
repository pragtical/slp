using System.Threading.Channels;

/// <summary>Provides static methods for creating channels.</summary>
public class Channel {

  /// <summary>Creates a channel with the specified maximum capacity.</summary>
  /// <param name="capacity">The maximum number of items the channel may store.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is negative.</exception>
  /// <returns>The created channel.</returns>
  public static Channel<T> CreateBounded<T>(int capacity);

  /// <summary>Creates a channel with the specified maximum capacity.</summary>
  /// <param name="options">Options that guide the behavior of the channel.</param>
  /// <exception cref="T:System.ArgumentNullException">`options` is `null`.</exception>
  /// <returns>The created channel.</returns>
  public static Channel<T> CreateBounded<T>(BoundedChannelOptions options);

  /// <summary>Creates a channel subject to the provided options.</summary>
  /// <param name="options">Options that guide the behavior of the channel.</param>
  /// <param name="itemDropped">Delegate that will be called when item is being dropped from channel. See `System.Threading.Channels.BoundedChannelFullMode`.</param>
  /// <exception cref="T:System.ArgumentNullException">`options` is `null`.</exception>
  /// <returns>The created channel.</returns>
  public static Channel<T> CreateBounded<T>(BoundedChannelOptions options, Action<T> itemDropped);

  /// <summary>Creates an unbounded channel usable by any number of readers and writers concurrently.</summary>
  /// <returns>The created channel.</returns>
  public static Channel<T> CreateUnbounded<T>();

  /// <summary>Creates an unbounded channel subject to the provided options.</summary>
  /// <param name="options">Options that guide the behavior of the channel.</param>
  /// <exception cref="T:System.ArgumentNullException">`options` is `null`.</exception>
  /// <returns>The created channel.</returns>
  public static Channel<T> CreateUnbounded<T>(UnboundedChannelOptions options);

  /// <summary>Creates an unbounded prioritized channel usable by any number of readers and writers concurrently.</summary>
  /// <returns>The created channel.</returns>
  public static Channel<T> CreateUnboundedPrioritized<T>();

  /// <summary>Creates an unbounded prioritized channel subject to the provided options.</summary>
  /// <param name="options">Options that guide the behavior of the channel.</param>
  /// <returns>The created channel.</returns>
  public static Channel<T> CreateUnboundedPrioritized<T>(UnboundedPrioritizedChannelOptions<T> options);
}
