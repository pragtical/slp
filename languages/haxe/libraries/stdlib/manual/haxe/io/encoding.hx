import haxe.io.Encoding;

/** String binary encoding supported by Haxe I/O */
enum Encoding {

  /** Match the `UTF8` case of `Encoding` in a switch expression. */
  UTF8;

  /** Output the string the way the platform represent it in memory. This is the most efficient but is platform-specific */
  RawNative;

}
