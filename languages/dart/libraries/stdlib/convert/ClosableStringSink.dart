import 'dart:convert';

/// A ClosableStringSink extends the StringSink interface by adding a `close` method.
class ClosableStringSink implements StringSink {

  /// Creates a new instance combining a StringSink `sink` and a callback `onClose` which is invoked when the returned instance is closed.
  ClosableStringSink.fromStringSink(StringSink sink, void onClose());

  /// Closes `this` and flushes any outstanding data.
  void close();

}
