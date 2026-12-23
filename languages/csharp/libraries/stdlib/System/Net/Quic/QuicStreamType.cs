using System.Net.Quic;

/// <summary>Represents the type of a stream as defined in RFC9000.</summary>
public enum QuicStreamType {

  /// <summary>Write-only for the peer that opened the stream. Read-only for the peer that accepted the stream.</summary>
  Unidirectional,

  /// <summary>Both peers are read and write capable.</summary>
  Bidirectional,
}
