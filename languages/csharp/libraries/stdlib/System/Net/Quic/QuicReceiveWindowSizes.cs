using System.Net.Quic;

/// <summary>Represents a collection of receive window sizes for `System.Net.Quic.QuicConnection` as a whole and for individual `System.Net.Quic.QuicStream` types.</summary>
public class QuicReceiveWindowSizes {

  /// <summary>Gets or sets the initial flow-control window size for the connection.</summary>
  public int Connection { get; set; }

  /// <summary>Gets or sets the initial flow-control window size for locally initiated bidirectional streams.</summary>
  public int LocallyInitiatedBidirectionalStream { get; set; }

  /// <summary>Gets or sets the initial flow-control window size for remotely initiated bidirectional streams.</summary>
  public int RemotelyInitiatedBidirectionalStream { get; set; }

  /// <summary>Gets or sets the initial flow-control window size for (remotely initiated) unidirectional streams.</summary>
  public int UnidirectionalStream { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.Quic.QuicReceiveWindowSizes` class.</summary>
  public QuicReceiveWindowSizes();
}
