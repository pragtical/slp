using System.Threading.Channels;

/// <summary>Provides options that control the behavior of channel instances.</summary>
public class ChannelOptions {

  /// <summary>`true` if operations performed on a channel may synchronously invoke continuations subscribed to notifications of pending async operations; `false` if all continuations should be invoked asynchronously.</summary>
  public bool AllowSynchronousContinuations { get; set; }

  /// <summary>`true` readers from the channel guarantee that there will only ever be at most one read operation at a time; `false` if no such constraint is guaranteed.</summary>
  public bool SingleReader { get; set; }

  /// <summary>`true` if writers to the channel guarantee that there will only ever be at most one write operation at a time; `false` if no such constraint is guaranteed.</summary>
  public bool SingleWriter { get; set; }
}
