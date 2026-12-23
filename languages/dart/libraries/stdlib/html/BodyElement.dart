import 'dart:html';

/// Use `BodyElement` from `dart:html` as a class type.
class BodyElement extends HtmlElement implements WindowEventHandlers {

  /// Declared by `dart:html`. Use `BodyElement();` on `BodyElement`.
  BodyElement();

  /// Static factory designed to expose `blur` events to event handlers that are not necessarily instances of BodyElement.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> blurEvent;

  /// Static factory designed to expose `error` events to event handlers that are not necessarily instances of BodyElement.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> errorEvent;

  /// Static factory designed to expose `focus` events to event handlers that are not necessarily instances of BodyElement.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> focusEvent;

  /// Static factory designed to expose `hashchange` events to event handlers that are not necessarily instances of BodyElement.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> hashChangeEvent;

  /// Static factory designed to expose `load` events to event handlers that are not necessarily instances of BodyElement.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> loadEvent;

  /// Static factory designed to expose `message` events to event handlers that are not necessarily instances of BodyElement.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<MessageEvent> messageEvent;

  /// Static factory designed to expose `offline` events to event handlers that are not necessarily instances of BodyElement.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> offlineEvent;

  /// Stream of `blur` events handled by this BodyElement.
  ElementStream<Event> onBlur;

  /// Stream of `error` events handled by this BodyElement.
  ElementStream<Event> onError;

  /// Stream of `focus` events handled by this BodyElement.
  ElementStream<Event> onFocus;

  /// Stream of `hashchange` events handled by this BodyElement.
  ElementStream<Event> onHashChange;

  /// Stream of `load` events handled by this BodyElement.
  ElementStream<Event> onLoad;

  /// Stream of `message` events handled by this BodyElement.
  ElementStream<MessageEvent> onMessage;

  /// Stream of `offline` events handled by this BodyElement.
  ElementStream<Event> onOffline;

  /// Stream of `online` events handled by this BodyElement.
  ElementStream<Event> onOnline;

  /// Stream of `popstate` events handled by this BodyElement.
  ElementStream<PopStateEvent> onPopState;

  /// Stream of `resize` events handled by this BodyElement.
  ElementStream<Event> onResize;

  /// Stream of `scroll` events handled by this Element.
  ElementStream<Event> onScroll;

  /// Stream of `storage` events handled by this BodyElement.
  ElementStream<StorageEvent> onStorage;

  /// Stream of `unload` events handled by this BodyElement.
  ElementStream<Event> onUnload;

  /// Static factory designed to expose `online` events to event handlers that are not necessarily instances of BodyElement.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> onlineEvent;

  /// Static factory designed to expose `popstate` events to event handlers that are not necessarily instances of BodyElement.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<PopStateEvent> popStateEvent;

  /// Static factory designed to expose `resize` events to event handlers that are not necessarily instances of BodyElement.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> resizeEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> scrollEvent;` on `BodyElement`.
  static const EventStreamProvider<Event> scrollEvent;

  /// Static factory designed to expose `storage` events to event handlers that are not necessarily instances of BodyElement.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<StorageEvent> storageEvent;

  /// Static factory designed to expose `unload` events to event handlers that are not necessarily instances of BodyElement.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> unloadEvent;

}
