using System.Threading.Channels;

/// <summary>Provides options that control the behavior of instances created by `System.Threading.Channels.Channel.CreateUnboundedPrioritized`.</summary>
public class UnboundedPrioritizedChannelOptions<T> : ChannelOptions {

  /// <summary>Gets or sets the comparer used by the channel to prioritize elements.</summary>
  public IComparer<T> Comparer { get; set; }

  /// <summary>Call `new UnboundedPrioritizedChannelOptions()`.</summary>
  public UnboundedPrioritizedChannelOptions();
}
