using System.Threading.Channels;

/// <summary>Provides options that control the behavior of bounded `System.Threading.Channels.Channel` instances.</summary>
public class BoundedChannelOptions : ChannelOptions {

  /// <summary>Gets or sets the maximum number of items the bounded channel may store.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` is negative.</exception>
  public int Capacity { get; set; }

  /// <summary>Gets or sets the behavior incurred by write operations when the channel is full.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` is an invalid enum value.</exception>
  public BoundedChannelFullMode FullMode { get; set; }

  /// <summary>Initializes the options.</summary>
  /// <param name="capacity">The maximum number of items the bounded channel may store.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is negative.</exception>
  public BoundedChannelOptions(int capacity);
}
