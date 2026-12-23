using System.Net.Http.Headers;

/// <summary>Represents the value of a Via header.</summary>
public class ViaHeaderValue {

  /// <summary>Gets the comment field used to identify the software of the recipient proxy or gateway.</summary>
  /// <returns>The comment field used to identify the software of the recipient proxy or gateway.</returns>
  public string Comment { get; }

  /// <summary>Gets the protocol name of the received protocol.</summary>
  /// <returns>The protocol name.</returns>
  public string ProtocolName { get; }

  /// <summary>Gets the protocol version of the received protocol.</summary>
  /// <returns>The protocol version.</returns>
  public string ProtocolVersion { get; }

  /// <summary>Gets the host and port that the request or response was received by.</summary>
  /// <returns>The host and port that the request or response was received by.</returns>
  public string ReceivedBy { get; }

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.ViaHeaderValue` class.</summary>
  /// <param name="protocolVersion">The protocol version of the received protocol.</param>
  /// <param name="receivedBy">The host and port that the request or response was received by.</param>
  public ViaHeaderValue(string protocolVersion, string receivedBy);

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.ViaHeaderValue` class.</summary>
  /// <param name="protocolVersion">The protocol version of the received protocol.</param>
  /// <param name="receivedBy">The host and port that the request or response was received by.</param>
  /// <param name="protocolName">The protocol name of the received protocol.</param>
  public ViaHeaderValue(string protocolVersion, string receivedBy, string protocolName);

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.ViaHeaderValue` class.</summary>
  /// <param name="protocolVersion">The protocol version of the received protocol.</param>
  /// <param name="receivedBy">The host and port that the request or response was received by.</param>
  /// <param name="protocolName">The protocol name of the received protocol.</param>
  /// <param name="comment">The comment field used to identify the software of the recipient proxy or gateway.</param>
  public ViaHeaderValue(string protocolVersion, string receivedBy, string protocolName, string comment);

  /// <summary>Determines whether the specified `System.Object` is equal to the current `System.Net.Http.Headers.ViaHeaderValue` object.</summary>
  /// <param name="obj">The object to compare with the current object.</param>
  /// <returns>`true` if the specified `System.Object` is equal to the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Serves as a hash function for an `System.Net.Http.Headers.ViaHeaderValue` object.</summary>
  /// <returns>A hash code for the current object.</returns>
  public int GetHashCode();

  /// <summary>Converts a string to an `System.Net.Http.Headers.ViaHeaderValue` instance.</summary>
  /// <param name="input">A string that represents via header value information.</param>
  /// <exception cref="T:System.ArgumentNullException">`input` is a `null` reference.</exception>
  /// <exception cref="T:System.FormatException">`input` is not valid via header value information.</exception>
  /// <returns>A `System.Net.Http.Headers.ViaHeaderValue` instance.</returns>
  public static ViaHeaderValue Parse(string input);

  /// <summary>Returns a string that represents the current `System.Net.Http.Headers.ViaHeaderValue` object.</summary>
  /// <returns>A string that represents the current object.</returns>
  public string ToString();

  /// <summary>Determines whether a string is valid `System.Net.Http.Headers.ViaHeaderValue` information.</summary>
  /// <param name="input">The string to validate.</param>
  /// <param name="parsedValue">The `System.Net.Http.Headers.ViaHeaderValue` version of the string.</param>
  /// <returns>`true` if `input` is valid `System.Net.Http.Headers.ViaHeaderValue` information; otherwise, `false`.</returns>
  public static bool TryParse(string input, out ViaHeaderValue parsedValue);
}
