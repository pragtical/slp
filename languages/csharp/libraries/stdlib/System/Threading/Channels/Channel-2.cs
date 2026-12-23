using System.Threading.Channels;

/// <summary>Provides a base class for channels that support reading elements of type `TRead` and writing elements of type `TWrite`.</summary>
public class Channel<TWrite,TRead> {

  /// <summary>Gets the readable half of this channel.</summary>
  public ChannelReader<TRead> Reader { get; }

  /// <summary>Gets the writable half of this channel.</summary>
  public ChannelWriter<TWrite> Writer { get; }
}
