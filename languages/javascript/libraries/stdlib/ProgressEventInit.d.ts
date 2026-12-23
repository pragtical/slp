/**
 * Pass an options object to `new ProgressEvent()`. Supported fields include `lengthComputable`, `loaded` and `total`.
 */
declare class ProgressEventInit extends EventInit {

  /**
   * A boolean value indicating if the total work to be done, and the amount of work already done, by the underlying process is calculable.
   */
  lengthComputable: boolean;

  /**
   * A number representing the amount of work already performed by the underlying process.
   */
  loaded: number;

  /**
   * A number indicating the total size of the data being transmitted or processed.
   */
  total: number;
}
