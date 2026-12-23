/**
 * Opus encoder config interface. Members include `complexity`, `format`, `frameDuration` and `packetlossperc`.
 */
declare class OpusEncoderConfig {

  /**
   * A number that defines the encoder's computational complexity, based on the aspects described in section RFC6716, 2.1.5. — Complexity. The valid range is 0 to 10, with 10 representing the highest complexity. If no value is specified, the default value is platform-specific, with the specification recommending 5 for mobile platforms, and 9 for all other platforms.
   */
  complexity: number;

  /**
   * Optional format for `OpusEncoderConfig`. Supply the field as `format: OpusBitstreamFormat`.
   */
  format: OpusBitstreamFormat;

  /**
   * A number that defines the frame duration, in microseconds, of `EncodedAudioChunk`s outputted by the encoder. If not specified, `frameDuration` defaults to `20000`.
   */
  frameDuration: number;

  /**
   * A number that defines the encoder's expected packet loss percentage. The valid range is 0 to 100. If not specified, `packetlossperc` defaults to `0`.
   */
  packetlossperc: number;

  /**
   * Optional usedtx for `OpusEncoderConfig`. Supply the field as `usedtx: boolean`.
   */
  usedtx: boolean;

  /**
   * A boolean value that specifies whether the encoder provides Opus in-band Forward Error Correction (FEC). This results in packets that are determined to contain perceptually important speech information — such as onsets or transients — to be re-encoded at a lower bitrate and added to a subsequent packet. If not specified, `useinbandfec` defaults to `false`.
   */
  useinbandfec: boolean;
}
