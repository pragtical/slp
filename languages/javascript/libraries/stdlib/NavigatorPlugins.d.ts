/**
 * Navigator plugins interface. Members include `mimeTypes`, `pdfViewerEnabled`, `plugins` and `javaEnabled`.
 */
declare class NavigatorPlugins {

  /**
   * The `mimeTypes` read-only property of the `Navigator` interface returns a `MimeTypeArray` object, which contains a list of `MimeType` objects representing the MIME types recognized and supported by the browser. The array can be queried for information about the enabled plugin that is used to handle a file of the specified type. Named properties of the returned object are not enumerable (except in very old browser versions).
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Navigator/mimeTypes)
   */
  mimeTypes: MimeTypeArray;

  /**
   * The `pdfViewerEnabled` read-only property of the `Navigator` interface indicates whether the browser supports inline display of PDF files when navigating to them.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Navigator/pdfViewerEnabled)
   */
  pdfViewerEnabled: boolean;

  /**
   * The `plugins` read-only property of the `Navigator` interface returns a `PluginArray` object, listing the `Plugin` objects describing the plugins installed in the application. Named properties of the returned object are not enumerable (except in very old browser versions).
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Navigator/plugins)
   */
  plugins: PluginArray;

  /**
   * This method always returns false.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Navigator/javaEnabled)
   */
  javaEnabled(): boolean;
}
