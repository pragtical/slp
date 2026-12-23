using System.Threading.Channels;

/// <summary>Exception thrown when a channel is used after it's been closed.</summary>
public class ChannelClosedException : InvalidOperationException {

  /// <summary>Initializes a new instance of the `System.Threading.Channels.ChannelClosedException` class.</summary>
  public ChannelClosedException();

  /// <summary>Initializes a new instance of the `System.Threading.Channels.ChannelClosedException` class.</summary>
  /// <param name="innerException">The exception that is the cause of this exception.</param>
  public ChannelClosedException(Exception innerException);

  /// <summary>Initializes a new instance of the `System.Threading.Channels.ChannelClosedException` class.</summary>
  /// <param name="message">The message that describes the error.</param>
  public ChannelClosedException(string message);

  /// <summary>Initializes a new instance of the `System.Threading.Channels.ChannelClosedException` class.</summary>
  /// <param name="message">The message that describes the error.</param>
  /// <param name="innerException">The exception that is the cause of this exception.</param>
  public ChannelClosedException(string message, Exception innerException);
}
