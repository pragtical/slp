using System.Net.Quic;

/// <summary>Arguments for `System.Net.Quic.QuicConnectionOptions.StreamCapacityCallback`.</summary>
public struct QuicStreamCapacityChangedArgs {

  /// <summary>The increment saying how many additional bidirectional streams can be opened on the connection, increased via the latest MAX_STREAMS frame.</summary>
  public int BidirectionalIncrement { get; set; }

  /// <summary>The increment saying how many additional unidirectional streams can be opened on the connection, increased via the latest MAX_STREAMS frame.</summary>
  public int UnidirectionalIncrement { get; set; }
}
