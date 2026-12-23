import haxe.zip.Entry.ExtraField;

/** Import `haxe.zip.Entry.ExtraField` to access its members. */
enum ExtraField {

  /** Construct a `ExtraField` value with `FUnknown(tag:Int, bytes:Bytes)`. */
  FUnknown(tag:Int, bytes:Bytes);

  /** Construct a `ExtraField` value with `FInfoZipUnicodePath(name:String, crc:Int)`. */
  FInfoZipUnicodePath(name:String, crc:Int);

  /** Match the `FUtf8` case of `ExtraField` in a switch expression. */
  FUtf8;

}
