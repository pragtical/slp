using System.Net.ServerSentEvents;

/// <summary>Provides a parser for parsing server-sent events.</summary>
public class SseParser {

  /// <summary>The default `System.Net.ServerSentEvents.SseItem.EventType` ("message") for an event that did not explicitly specify a type.</summary>
  public const string EventTypeDefault;

  /// <summary>Creates a parser for parsing a `sseStream` of server-sent events into a sequence of `System.Net.ServerSentEvents.SseItem` values.</summary>
  /// <param name="sseStream">The stream containing the data to parse.</param>
  /// <returns>The enumerable of strings, which can be enumerated synchronously or asynchronously. The strings are decoded from the UTF8-encoded bytes of the payload of each event.</returns>
  /// <exception cref="T:System.ArgumentNullException">`sseStream` is null.</exception>
  public static SseParser<string> Create(Stream sseStream);

  /// <summary>Creates a parser for parsing a `sseStream` of server-sent events into a sequence of `System.Net.ServerSentEvents.SseItem` values.</summary>
  /// <param name="sseStream">The stream containing the data to parse.</param>
  /// <param name="itemParser">The parser to use to transform each payload of bytes into a data element.</param>
  /// <returns>The enumerable, which can be enumerated synchronously or asynchronously.</returns>
  /// <exception cref="T:System.ArgumentNullException">`sseStream` or `itemParser` is null.</exception>
  public static SseParser<T> Create<T>(Stream sseStream, SseItemParser<T> itemParser);
}
