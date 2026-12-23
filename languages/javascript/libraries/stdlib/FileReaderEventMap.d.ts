/**
 * File reader event map interface. Pass to `FileReader.addEventListener()` and `FileReader.removeEventListener()`.
 */
declare class FileReaderEventMap {

  /**
   * The `abort` event supplies a `ProgressEvent<FileReader>` to a listener registered for this name.
   */
  abort: ProgressEvent<FileReader>;

  /**
   * The `error` event supplies a `ProgressEvent<FileReader>` to a listener registered for this name.
   */
  error: ProgressEvent<FileReader>;

  /**
   * The `load` event supplies a `ProgressEvent<FileReader>` to a listener registered for this name.
   */
  load: ProgressEvent<FileReader>;

  /**
   * The `loadend` event supplies a `ProgressEvent<FileReader>` to a listener registered for this name.
   */
  loadend: ProgressEvent<FileReader>;

  /**
   * The `loadstart` event supplies a `ProgressEvent<FileReader>` to a listener registered for this name.
   */
  loadstart: ProgressEvent<FileReader>;

  /**
   * The `progress` event supplies a `ProgressEvent<FileReader>` to a listener registered for this name.
   */
  progress: ProgressEvent<FileReader>;
}
