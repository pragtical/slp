using System.Net.Quic;

/// <summary>Specifies the direction of the `System.Net.Quic.QuicStream` which is to be `System.Net.Quic.QuicStream.Abort(System.Net.Quic.QuicAbortDirection,System.Int64)`.</summary>
public enum QuicAbortDirection {

  /// <summary>Abort the read side of the stream.</summary>
  Read,

  /// <summary>Abort the write side of the stream.</summary>
  Write,

  /// <summary>Abort both sides of the stream, that is, `System.Net.Quic.QuicAbortDirection.Read` and `System.Net.Quic.QuicAbortDirection.Write`, at the same time.</summary>
  Both,
}
