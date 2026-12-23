/**
 * Text decoder common interface. Members include `encoding`, `fatal` and `ignoreBOM`.
 */
declare class TextDecoderCommon {

  /**
   * Returns encoding's name, lowercased.
   */
  encoding: string;

  /**
   * Returns true if error mode is "fatal", otherwise false.
   */
  fatal: boolean;

  /**
   * Returns the value of ignore BOM.
   */
  ignoreBOM: boolean;
}
