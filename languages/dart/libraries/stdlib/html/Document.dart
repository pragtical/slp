import 'dart:html';

/// The base class for all documents.
///
/// Each web page loaded in the browser has its own Document object, which is typically an HtmlDocument.
class Document extends Node {

  /// Declared by `dart:html`. Use `Document();` on `Document`.
  Document();

  /// Declared by `dart:html`. Use `Element? activeElement;` on `Document`.
  Element? activeElement;

  /// Declared by `dart:html`. Use `String? addressSpace;` on `Document`.
  String? addressSpace;

  /// Declared by `dart:html`. Use `Node adoptNode(Node node);` on `Document`.
  Node adoptNode(Node node);

  /// Declared by `dart:html`. Use `String? contentType;` on `Document`.
  String? contentType;

  /// Declared by `dart:html`. Use `String? cookie;` on `Document`.
  String? cookie;

  /// Declared by `dart:html`. Use `DocumentFragment createDocumentFragment();` on `Document`.
  DocumentFragment createDocumentFragment();

  /// Declared by `dart:html`. Use `Element createElement(String tagName, [ String? typeExtension ]);` on `Document`.
  Element createElement(String tagName, [ String? typeExtension ]);

  /// Declared by `dart:html`. Use `Element createElementNS(String namespaceURI, String qualifiedName, [ String? typeExtension ]);` on `Document`.
  Element createElementNS(String namespaceURI, String qualifiedName, [ String? typeExtension ]);

  /// Declared by `dart:html`. Use `Range createRange();` on `Document`.
  Range createRange();

  /// Declared by `dart:html`. Use `ScriptElement? currentScript;` on `Document`.
  ScriptElement? currentScript;

  /// Declared by `dart:html`. Use `Element? documentElement;` on `Document`.
  Element? documentElement;

  /// Declared by `dart:html`. Use `String? domain;` on `Document`.
  String? domain;

  /// Declared by `dart:html`. Use `List<Element> elementsFromPoint(int x, int y);` on `Document`.
  List<Element> elementsFromPoint(int x, int y);

  /// Declared by `dart:html`. Use `bool execCommand(String commandId, [ bool? showUI, String? value ]);` on `Document`.
  bool execCommand(String commandId, [ bool? showUI, String? value ]);

  /// Declared by `dart:html`. Use `void exitFullscreen();` on `Document`.
  void exitFullscreen();

  /// Declared by `dart:html`. Use `void exitPointerLock();` on `Document`.
  void exitPointerLock();

  /// Declared by `dart:html`. Use `FontFaceSet? fonts;` on `Document`.
  FontFaceSet? fonts;

  /// Declared by `dart:html`. Use `Element? fullscreenElement;` on `Document`.
  Element? fullscreenElement;

  /// Declared by `dart:html`. Use `bool? fullscreenEnabled;` on `Document`.
  bool? fullscreenEnabled;

  /// Declared by `dart:html`. Use `List<Animation> getAnimations();` on `Document`.
  List<Animation> getAnimations();

  /// Declared by `dart:html`. Use `Element? getElementById(String elementId);` on `Document`.
  Element? getElementById(String elementId);

  /// Declared by `dart:html`. Use `List<Node> getElementsByClassName(String classNames);` on `Document`.
  List<Node> getElementsByClassName(String classNames);

  /// Declared by `dart:html`. Use `List<Node> getElementsByName(String elementName);` on `Document`.
  List<Node> getElementsByName(String elementName);

  /// Declared by `dart:html`. Use `List<Node> getElementsByTagName(String localName);` on `Document`.
  List<Node> getElementsByTagName(String localName);

  /// Declared by `dart:html`. Use `bool? hidden;` on `Document`.
  bool? hidden;

  /// Declared by `dart:html`. Use `DomImplementation? implementation;` on `Document`.
  DomImplementation? implementation;

  /// Declared by `dart:html`. Use `Node importNode(Node node, [ bool? deep ]);` on `Document`.
  Node importNode(Node node, [ bool? deep ]);

  /// Stream of `abort` events handled by this Document.
  Stream<Event> onAbort;

  /// Stream of `beforecopy` events handled by this Document.
  Stream<Event> onBeforeCopy;

  /// Stream of `beforecut` events handled by this Document.
  Stream<Event> onBeforeCut;

  /// Stream of `beforepaste` events handled by this Document.
  Stream<Event> onBeforePaste;

  /// Stream of `blur` events handled by this Document.
  Stream<Event> onBlur;

  /// Declared by `dart:html`. Use `Stream<Event> onCanPlay;` on `Document`.
  Stream<Event> onCanPlay;

  /// Declared by `dart:html`. Use `Stream<Event> onCanPlayThrough;` on `Document`.
  Stream<Event> onCanPlayThrough;

  /// Stream of `change` events handled by this Document.
  Stream<Event> onChange;

  /// Stream of `click` events handled by this Document.
  Stream<MouseEvent> onClick;

  /// Stream of `contextmenu` events handled by this Document.
  Stream<MouseEvent> onContextMenu;

  /// Stream of `copy` events handled by this Document.
  Stream<ClipboardEvent> onCopy;

  /// Stream of `cut` events handled by this Document.
  Stream<ClipboardEvent> onCut;

  /// Stream of `doubleclick` events handled by this Document.
  Stream<Event> onDoubleClick;

  /// Stream of `drag` events handled by this Document.
  Stream<MouseEvent> onDrag;

  /// Stream of `dragend` events handled by this Document.
  Stream<MouseEvent> onDragEnd;

  /// Stream of `dragenter` events handled by this Document.
  Stream<MouseEvent> onDragEnter;

  /// Stream of `dragleave` events handled by this Document.
  Stream<MouseEvent> onDragLeave;

  /// Stream of `dragover` events handled by this Document.
  Stream<MouseEvent> onDragOver;

  /// Stream of `dragstart` events handled by this Document.
  Stream<MouseEvent> onDragStart;

  /// Stream of `drop` events handled by this Document.
  Stream<MouseEvent> onDrop;

  /// Declared by `dart:html`. Use `Stream<Event> onDurationChange;` on `Document`.
  Stream<Event> onDurationChange;

  /// Declared by `dart:html`. Use `Stream<Event> onEmptied;` on `Document`.
  Stream<Event> onEmptied;

  /// Declared by `dart:html`. Use `Stream<Event> onEnded;` on `Document`.
  Stream<Event> onEnded;

  /// Stream of `error` events handled by this Document.
  Stream<Event> onError;

  /// Stream of `focus` events handled by this Document.
  Stream<Event> onFocus;

  /// Stream of `fullscreenchange` events handled by this Document.
  Stream<Event> onFullscreenChange;

  /// Stream of `fullscreenerror` events handled by this Document.
  Stream<Event> onFullscreenError;

  /// Stream of `input` events handled by this Document.
  Stream<Event> onInput;

  /// Stream of `invalid` events handled by this Document.
  Stream<Event> onInvalid;

  /// Stream of `keydown` events handled by this Document.
  Stream<KeyboardEvent> onKeyDown;

  /// Stream of `keypress` events handled by this Document.
  Stream<KeyboardEvent> onKeyPress;

  /// Stream of `keyup` events handled by this Document.
  Stream<KeyboardEvent> onKeyUp;

  /// Stream of `load` events handled by this Document.
  Stream<Event> onLoad;

  /// Declared by `dart:html`. Use `Stream<Event> onLoadedData;` on `Document`.
  Stream<Event> onLoadedData;

  /// Declared by `dart:html`. Use `Stream<Event> onLoadedMetadata;` on `Document`.
  Stream<Event> onLoadedMetadata;

  /// Stream of `mousedown` events handled by this Document.
  Stream<MouseEvent> onMouseDown;

  /// Stream of `mouseenter` events handled by this Document.
  Stream<MouseEvent> onMouseEnter;

  /// Stream of `mouseleave` events handled by this Document.
  Stream<MouseEvent> onMouseLeave;

  /// Stream of `mousemove` events handled by this Document.
  Stream<MouseEvent> onMouseMove;

  /// Stream of `mouseout` events handled by this Document.
  Stream<MouseEvent> onMouseOut;

  /// Stream of `mouseover` events handled by this Document.
  Stream<MouseEvent> onMouseOver;

  /// Stream of `mouseup` events handled by this Document.
  Stream<MouseEvent> onMouseUp;

  /// Stream of `mousewheel` events handled by this Document.
  Stream<WheelEvent> onMouseWheel;

  /// Stream of `paste` events handled by this Document.
  Stream<ClipboardEvent> onPaste;

  /// Declared by `dart:html`. Use `Stream<Event> onPause;` on `Document`.
  Stream<Event> onPause;

  /// Declared by `dart:html`. Use `Stream<Event> onPlay;` on `Document`.
  Stream<Event> onPlay;

  /// Declared by `dart:html`. Use `Stream<Event> onPlaying;` on `Document`.
  Stream<Event> onPlaying;

  /// Declared by `dart:html`. Use `Stream<Event> onPointerLockChange;` on `Document`.
  Stream<Event> onPointerLockChange;

  /// Declared by `dart:html`. Use `Stream<Event> onPointerLockError;` on `Document`.
  Stream<Event> onPointerLockError;

  /// Declared by `dart:html`. Use `Stream<Event> onRateChange;` on `Document`.
  Stream<Event> onRateChange;

  /// Stream of `readystatechange` events handled by this Document.
  Stream<Event> onReadyStateChange;

  /// Stream of `reset` events handled by this Document.
  Stream<Event> onReset;

  /// Declared by `dart:html`. Use `Stream<Event> onResize;` on `Document`.
  Stream<Event> onResize;

  /// Stream of `scroll` events handled by this Document.
  Stream<Event> onScroll;

  /// Stream of `search` events handled by this Document.
  Stream<Event> onSearch;

  /// Stream of `securitypolicyviolation` events handled by this Document.
  Stream<SecurityPolicyViolationEvent> onSecurityPolicyViolation;

  /// Declared by `dart:html`. Use `Stream<Event> onSeeked;` on `Document`.
  Stream<Event> onSeeked;

  /// Declared by `dart:html`. Use `Stream<Event> onSeeking;` on `Document`.
  Stream<Event> onSeeking;

  /// Stream of `select` events handled by this Document.
  Stream<Event> onSelect;

  /// Stream of `selectstart` events handled by this Document.
  Stream<Event> onSelectStart;

  /// Stream of `selectionchange` events handled by this Document.
  Stream<Event> onSelectionChange;

  /// Declared by `dart:html`. Use `Stream<Event> onStalled;` on `Document`.
  Stream<Event> onStalled;

  /// Stream of `submit` events handled by this Document.
  Stream<Event> onSubmit;

  /// Declared by `dart:html`. Use `Stream<Event> onSuspend;` on `Document`.
  Stream<Event> onSuspend;

  /// Declared by `dart:html`. Use `Stream<Event> onTimeUpdate;` on `Document`.
  Stream<Event> onTimeUpdate;

  /// Stream of `touchcancel` events handled by this Document.
  Stream<TouchEvent> onTouchCancel;

  /// Stream of `touchend` events handled by this Document.
  Stream<TouchEvent> onTouchEnd;

  /// Stream of `touchmove` events handled by this Document.
  Stream<TouchEvent> onTouchMove;

  /// Stream of `touchstart` events handled by this Document.
  Stream<TouchEvent> onTouchStart;

  /// Declared by `dart:html`. Use `Stream<Event> onVolumeChange;` on `Document`.
  Stream<Event> onVolumeChange;

  /// Declared by `dart:html`. Use `Stream<Event> onWaiting;` on `Document`.
  Stream<Event> onWaiting;

  /// Declared by `dart:html`. Use `String? origin;` on `Document`.
  String? origin;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> pointerLockChangeEvent;` on `Document`.
  static const EventStreamProvider<Event> pointerLockChangeEvent;

  /// Declared by `dart:html`. Use `Element? pointerLockElement;` on `Document`.
  Element? pointerLockElement;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> pointerLockErrorEvent;` on `Document`.
  static const EventStreamProvider<Event> pointerLockErrorEvent;

  /// Declared by `dart:html`. Use `bool queryCommandEnabled(String commandId);` on `Document`.
  bool queryCommandEnabled(String commandId);

  /// Declared by `dart:html`. Use `bool queryCommandIndeterm(String commandId);` on `Document`.
  bool queryCommandIndeterm(String commandId);

  /// Declared by `dart:html`. Use `bool queryCommandState(String commandId);` on `Document`.
  bool queryCommandState(String commandId);

  /// Declared by `dart:html`. Use `bool queryCommandSupported(String commandId);` on `Document`.
  bool queryCommandSupported(String commandId);

  /// Declared by `dart:html`. Use `String queryCommandValue(String commandId);` on `Document`.
  String queryCommandValue(String commandId);

  /// Finds the first descendant element of this document that matches the specified group of selectors.
  ///
  /// Unless your webpage contains multiple documents, the top-level querySelector method behaves the same as this method, so you should use it instead to save typing a few characters.
  Element? querySelector(String selectors);

  /// Finds all descendant elements of this document that match the specified group of selectors.
  ///
  /// Unless your webpage contains multiple documents, the top-level querySelectorAll method behaves the same as this method, so you should use it instead to save typing a few characters.
  ElementList<T> querySelectorAll<T extends Element>(String selectors);

  /// Declared by `dart:html`. Use `String? readyState;` on `Document`.
  String? readyState;

  /// Static factory designed to expose `readystatechange` events to event handlers that are not necessarily instances of Document.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> readyStateChangeEvent;

  /// Declared by `dart:html`. Use `SvgSvgElement? rootElement;` on `Document`.
  SvgSvgElement? rootElement;

  /// Declared by `dart:html`. Use `Element? rootScroller;` on `Document`.
  Element? rootScroller;

  /// Declared by `dart:html`. Use `Element? scrollingElement;` on `Document`.
  Element? scrollingElement;

  /// Static factory designed to expose `securitypolicyviolation` events to event handlers that are not necessarily instances of Document.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<SecurityPolicyViolationEvent> securityPolicyViolationEvent;

  /// Static factory designed to expose `selectionchange` events to event handlers that are not necessarily instances of Document.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> selectionChangeEvent;

  /// Declared by `dart:html`. Use `String? suborigin;` on `Document`.
  String? suborigin;

  /// Declared by `dart:html`. Use `DocumentTimeline? timeline;` on `Document`.
  DocumentTimeline? timeline;

  /// Declared by `dart:html`. Use `String visibilityState;` on `Document`.
  String visibilityState;

  /// Declared by `dart:html`. Use `WindowBase? window;` on `Document`.
  WindowBase? window;

}
