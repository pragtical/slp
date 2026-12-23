/// HTML elements and other resources for web-based applications that need to interact with the browser and the DOM (Document Object Model).
///
/// This core library is deprecated, and scheduled for removal in late 2025. It has been replaced by package:web. The migration guide has more details.
library html;

import 'dart:html';

/// Declared by `dart:html`. Use `typedef BlobCallback = void Function(Blob? blob);`.
typedef BlobCallback = void Function(Blob? blob);

/// Declared by `dart:html`. Use `typedef CustomElementConstructor = void Function();`.
typedef CustomElementConstructor = void Function();

/// Declared by `dart:html`. Use `typedef DecodeErrorCallback = void Function(DomException error);`.
typedef DecodeErrorCallback = void Function(DomException error);

/// Declared by `dart:html`. Use `typedef DecodeSuccessCallback = void Function(AudioBuffer decodedData);`.
typedef DecodeSuccessCallback = void Function(AudioBuffer decodedData);

/// Declared by `dart:html`. Use `typedef EventListener = dynamic Function(Event event);`.
typedef EventListener = dynamic Function(Event event);

/// Emitted for any setlike IDL entry needs a callback signature. Today there is only one.
typedef FontFaceSetForEachCallback = void Function(FontFace fontFace, FontFace fontFaceAgain, FontFaceSet set);

/// Declared by `dart:html`. Use `typedef FrameRequestCallback = void Function(num highResTime);`.
typedef FrameRequestCallback = void Function(num highResTime);

/// Declared by `dart:html`. Use `typedef FunctionStringCallback = void Function(String data);`.
typedef FunctionStringCallback = void Function(String data);

/// Declared by `dart:html`. Use `typedef IdleRequestCallback = void Function(IdleDeadline deadline);`.
typedef IdleRequestCallback = void Function(IdleDeadline deadline);

/// Declared by `dart:html`. Use `typedef IntersectionObserverCallback = void Function(List entries, IntersectionObserver observer);`.
typedef IntersectionObserverCallback = void Function(List entries, IntersectionObserver observer);

/// Declared by `dart:html`. Use `typedef MediaSessionActionHandler = void Function();`.
typedef MediaSessionActionHandler = void Function();

/// Declared by `dart:html`. Use `typedef MessageCallback = void Function(Map message);`.
typedef MessageCallback = void Function(Map message);

/// Declared by `dart:html`. Use `typedef MetadataCallback = void Function(Metadata metadata);`.
typedef MetadataCallback = void Function(Metadata metadata);

/// Declared by `dart:html`. Use `typedef MojoWatchCallback = void Function(int result);`.
typedef MojoWatchCallback = void Function(int result);

/// Declared by `dart:html`. Use `typedef MutationCallback = void Function(List mutations, MutationObserver observer);`.
typedef MutationCallback = void Function(List mutations, MutationObserver observer);

/// Declared by `dart:html`. Use `typedef PerformanceObserverCallback = void Function(PerformanceObserverEntryList entries, PerformanceObserver observer);`.
typedef PerformanceObserverCallback = void Function(PerformanceObserverEntryList entries, PerformanceObserver observer);

/// Declared by `dart:html`. Use `typedef RemotePlaybackAvailabilityCallback = void Function(bool available);`.
typedef RemotePlaybackAvailabilityCallback = void Function(bool available);

/// Declared by `dart:html`. Use `typedef ReportingObserverCallback = void Function(List reports, ReportingObserver observer);`.
typedef ReportingObserverCallback = void Function(List reports, ReportingObserver observer);

/// Declared by `dart:html`. Use `typedef RequestAnimationFrameCallback = void Function(num highResTime);`.
typedef RequestAnimationFrameCallback = void Function(num highResTime);

/// Declared by `dart:html`. Use `typedef ResizeObserverCallback = void Function(List entries, ResizeObserver observer);`.
typedef ResizeObserverCallback = void Function(List entries, ResizeObserver observer);

/// Declared by `dart:html`. Use `typedef RtcPeerConnectionErrorCallback = void Function(DomException error);`.
typedef RtcPeerConnectionErrorCallback = void Function(DomException error);

/// Declared by `dart:html`. Use `typedef RtcStatsCallback = void Function(RtcStatsResponse response);`.
typedef RtcStatsCallback = void Function(RtcStatsResponse response);

/// Declared by `dart:html`. Use `typedef ScrollStateCallback = void Function(ScrollState scrollState);`.
typedef ScrollStateCallback = void Function(ScrollState scrollState);

/// Declared by `dart:html`. Use `typedef StorageErrorCallback = void Function(DomError error);`.
typedef StorageErrorCallback = void Function(DomError error);

/// Declared by `dart:html`. Use `typedef StorageQuotaCallback = void Function(int result);`.
typedef StorageQuotaCallback = void Function(int result);

/// Declared by `dart:html`. Use `typedef StorageUsageCallback = void Function(int currentUsageInBytes, int currentQuotaInBytes);`.
typedef StorageUsageCallback = void Function(int currentUsageInBytes, int currentQuotaInBytes);

/// Declared by `dart:html`. Use `typedef TimeoutHandler = void Function();`.
typedef TimeoutHandler = void Function();

/// Declared by `dart:html`. Use `typedef VoidCallback = void Function();`.
typedef VoidCallback = void Function();

/// Root node for all content in a web page.
HtmlDocument document;

/// Convert a JS Promise to a Future<Map<String, dynamic>>.
///
/// On a successful result the native JS result will be converted to a Dart Map. See `convertNativeToDart_Dictionary`. On a rejected promise the error is forwarded without change.
Future<Map<String, dynamic>?> promiseToFutureAsMap(dynamic jsPromise);

/// Finds the first descendant element of this document that matches the specified group of selectors.
///
/// Unless your webpage contains multiple documents, the top-level querySelector method behaves the same as this method, so you should use it instead to save typing a few characters.
Element? querySelector(String selectors);

/// Finds all descendant elements of this document that match the specified group of selectors.
///
/// Unless your webpage contains multiple documents, the top-level querySelectorAll method behaves the same as this method, so you should use it instead to save typing a few characters.
ElementList<T> querySelectorAll<T extends Element>(String selectors);

/// Top-level container for a web page, which is usually a browser tab or window.
///
/// Each web page loaded in the browser has its own Window, which is a container for the web page.
Window window;
