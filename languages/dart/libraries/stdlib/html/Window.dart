import 'dart:html';

/// Top-level container for the current browser tab or window.
///
/// In a web browser, each window has a Window object, but within the context of a script, this object represents only the current window. Each other window, tab, and iframe has its own Window object.
class Window extends EventTarget implements GlobalEventHandlers, WindowBase64, WindowEventHandlers, WindowBase {

  /// Indicates that file system data cannot be cleared unless given user permission.
  static const int PERSISTENT;

  /// Indicates that file system data can be cleared at any time.
  static const int TEMPORARY;

  /// Displays a modal alert to the user.
  void alert([ String? message ]);

  /// Static factory designed to expose `animationend` events to event handlers that are not necessarily instances of Window.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<AnimationEvent> animationEndEvent;

  /// Returns a Future that completes just before the window is about to repaint so the user can draw an animation frame.
  ///
  /// If you need to later cancel this animation, use requestAnimationFrame instead.
  Future<num> animationFrame;

  /// Static factory designed to expose `animationiteration` events to event handlers that are not necessarily instances of Window.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<AnimationEvent> animationIterationEvent;

  /// Static factory designed to expose `animationstart` events to event handlers that are not necessarily instances of Window.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<AnimationEvent> animationStartEvent;

  /// Declared by `dart:html`. Use `_Worklet? animationWorklet;` on `Window`.
  _Worklet? animationWorklet;

  /// The application cache for this window.
  ApplicationCache? applicationCache;

  /// Declared by `dart:html`. Use `String atob(String atob);` on `Window`.
  String atob(String atob);

  /// Declared by `dart:html`. Use `_Worklet? audioWorklet;` on `Window`.
  _Worklet? audioWorklet;

  /// Static factory designed to expose `beforeunload` events to event handlers that are not necessarily instances of Window.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<BeforeUnloadEvent> beforeUnloadEvent;

  /// Declared by `dart:html`. Use `String btoa(String btoa);` on `Window`.
  String btoa(String btoa);

  /// Declared by `dart:html`. Use `CacheStorage? caches;` on `Window`.
  CacheStorage? caches;

  /// Cancels an animation frame request.
  void cancelAnimationFrame(int id);

  /// Declared by `dart:html`. Use `void cancelIdleCallback(int handle);` on `Window`.
  void cancelIdleCallback(int handle);

  /// Closes the window.
  ///
  /// This method should only succeed if the WindowBase object is script-closeable and the window calling close is allowed to navigate the window.
  void close();

  /// Indicates whether this window has been closed.
  ///
  /// MDN does not have compatibility info on this attribute, and therefore is marked nullable.
  bool? closed;

  /// Displays a modal OK/Cancel prompt to the user.
  bool confirm([ String? message ]);

  /// The debugging console for this window.
  Console console;

  /// Static factory designed to expose `contentloaded` events to event handlers that are not necessarily instances of Window.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> contentLoadedEvent;

  /// Declared by `dart:html`. Use `CookieStore? cookieStore;` on `Window`.
  CookieStore? cookieStore;

  /// Entrypoint for the browser's cryptographic functions.
  Crypto? crypto;

  /// Declared by `dart:html`. Use `CustomElementRegistry? customElements;` on `Window`.
  CustomElementRegistry? customElements;

  /// Deprecated.
  String? defaultStatus;

  /// Deprecated.
  String? defaultstatus;

  /// Static factory designed to expose `devicemotion` events to event handlers that are not necessarily instances of Window.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<DeviceMotionEvent> deviceMotionEvent;

  /// Static factory designed to expose `deviceorientation` events to event handlers that are not necessarily instances of Window.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<DeviceOrientationEvent> deviceOrientationEvent;

  /// The ratio between physical pixels and logical CSS pixels.
  num devicePixelRatio;

  /// The newest document in this window.
  Document document;

  /// Declared by `dart:html`. Use `External? external;` on `Window`.
  External? external;

  /// Declared by `dart:html`. Use `Future fetch(dynamic input, [ Map? init ]);` on `Window`.
  Future fetch(dynamic input, [ Map? init ]);

  /// Finds text in this window.
  bool find(String? string, bool? caseSensitive, bool? backwards, bool? wrap, bool? wholeWord, bool? searchInFrames, bool? showDialog,);

  /// Declared by `dart:html`. Use `StylePropertyMapReadonly getComputedStyleMap(Element element, String? pseudoElement);` on `Window`.
  StylePropertyMapReadonly getComputedStyleMap(Element element, String? pseudoElement);

  /// Returns all CSS rules that apply to the element's pseudo-element.
  List<CssRule> getMatchedCssRules(Element? element, String? pseudoElement);

  /// Returns the currently selected text.
  Selection? getSelection();

  /// Static factory designed to expose `hashchange` events to event handlers that are not necessarily instances of Window.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> hashChangeEvent;

  /// The current session history for this window's newest document.
  History history;

  /// Gets an instance of the Indexed DB factory to being using Indexed DB.
  ///
  /// Use dart:indexed_db.IdbFactory.supported to check if Indexed DB is supported on the current platform.
  IdbFactory? indexedDB;

  /// The height of the viewport including scrollbars.
  int? innerHeight;

  /// The width of the viewport including scrollbars.
  int? innerWidth;

  /// Declared by `dart:html`. Use `bool? isSecureContext;` on `Window`.
  bool? isSecureContext;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> loadStartEvent;` on `Window`.
  static const EventStreamProvider<Event> loadStartEvent;

  /// Storage for this window that persists across sessions.
  Storage localStorage;

  /// The current location of this window.
  Location location;

  /// This window's location bar, which displays the URL.
  BarProp? locationbar;

  /// Returns a list of media queries for the given query string.
  MediaQueryList matchMedia(String query);

  /// This window's menu bar, which displays menu commands.
  BarProp? menubar;

  /// Static factory designed to expose `message` events to event handlers that are not necessarily instances of Window.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<MessageEvent> messageEvent;

  /// Moves this window.
  ///
  /// x and y can be negative.
  void moveBy(int x, int y);

  /// Moves this window to a specific position.
  ///
  /// x and y can be negative.
  void moveTo(Point<num> p);

  /// The name of this window.
  String? name;

  /// The user agent accessing this window.
  Navigator navigator;

  /// Static factory designed to expose `offline` events to event handlers that are not necessarily instances of Window.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> offlineEvent;

  /// Whether objects are drawn offscreen before being displayed.
  bool? offscreenBuffering;

  /// Stream of `abort` events handled by this Window.
  Stream<Event> onAbort;

  /// Stream of `animationend` events handled by this Window.
  Stream<AnimationEvent> onAnimationEnd;

  /// Stream of `animationiteration` events handled by this Window.
  Stream<AnimationEvent> onAnimationIteration;

  /// Stream of `animationstart` events handled by this Window.
  Stream<AnimationEvent> onAnimationStart;

  /// Stream of `beforeunload` events handled by this Window.
  Stream<Event> onBeforeUnload;

  /// Stream of `blur` events handled by this Window.
  Stream<Event> onBlur;

  /// Declared by `dart:html`. Use `Stream<Event> onCanPlay;` on `Window`.
  Stream<Event> onCanPlay;

  /// Declared by `dart:html`. Use `Stream<Event> onCanPlayThrough;` on `Window`.
  Stream<Event> onCanPlayThrough;

  /// Stream of `change` events handled by this Window.
  Stream<Event> onChange;

  /// Stream of `click` events handled by this Window.
  Stream<MouseEvent> onClick;

  /// Stream of `contentloaded` events handled by this Window.
  Stream<Event> onContentLoaded;

  /// Stream of `contextmenu` events handled by this Window.
  Stream<MouseEvent> onContextMenu;

  /// Stream of `devicemotion` events handled by this Window.
  Stream<DeviceMotionEvent> onDeviceMotion;

  /// Stream of `deviceorientation` events handled by this Window.
  Stream<DeviceOrientationEvent> onDeviceOrientation;

  /// Stream of `doubleclick` events handled by this Window.
  Stream<Event> onDoubleClick;

  /// Stream of `drag` events handled by this Window.
  Stream<MouseEvent> onDrag;

  /// Stream of `dragend` events handled by this Window.
  Stream<MouseEvent> onDragEnd;

  /// Stream of `dragenter` events handled by this Window.
  Stream<MouseEvent> onDragEnter;

  /// Stream of `dragleave` events handled by this Window.
  Stream<MouseEvent> onDragLeave;

  /// Stream of `dragover` events handled by this Window.
  Stream<MouseEvent> onDragOver;

  /// Stream of `dragstart` events handled by this Window.
  Stream<MouseEvent> onDragStart;

  /// Stream of `drop` events handled by this Window.
  Stream<MouseEvent> onDrop;

  /// Declared by `dart:html`. Use `Stream<Event> onDurationChange;` on `Window`.
  Stream<Event> onDurationChange;

  /// Declared by `dart:html`. Use `Stream<Event> onEmptied;` on `Window`.
  Stream<Event> onEmptied;

  /// Declared by `dart:html`. Use `Stream<Event> onEnded;` on `Window`.
  Stream<Event> onEnded;

  /// Stream of `error` events handled by this Window.
  Stream<Event> onError;

  /// Stream of `focus` events handled by this Window.
  Stream<Event> onFocus;

  /// Stream of `hashchange` events handled by this Window.
  Stream<Event> onHashChange;

  /// Stream of `input` events handled by this Window.
  Stream<Event> onInput;

  /// Stream of `invalid` events handled by this Window.
  Stream<Event> onInvalid;

  /// Stream of `keydown` events handled by this Window.
  Stream<KeyboardEvent> onKeyDown;

  /// Stream of `keypress` events handled by this Window.
  Stream<KeyboardEvent> onKeyPress;

  /// Stream of `keyup` events handled by this Window.
  Stream<KeyboardEvent> onKeyUp;

  /// Stream of `load` events handled by this Window.
  Stream<Event> onLoad;

  /// Declared by `dart:html`. Use `Stream<Event> onLoadStart;` on `Window`.
  Stream<Event> onLoadStart;

  /// Declared by `dart:html`. Use `Stream<Event> onLoadedData;` on `Window`.
  Stream<Event> onLoadedData;

  /// Declared by `dart:html`. Use `Stream<Event> onLoadedMetadata;` on `Window`.
  Stream<Event> onLoadedMetadata;

  /// Stream of `message` events handled by this Window.
  Stream<MessageEvent> onMessage;

  /// Stream of `mousedown` events handled by this Window.
  Stream<MouseEvent> onMouseDown;

  /// Stream of `mouseenter` events handled by this Window.
  Stream<MouseEvent> onMouseEnter;

  /// Stream of `mouseleave` events handled by this Window.
  Stream<MouseEvent> onMouseLeave;

  /// Stream of `mousemove` events handled by this Window.
  Stream<MouseEvent> onMouseMove;

  /// Stream of `mouseout` events handled by this Window.
  Stream<MouseEvent> onMouseOut;

  /// Stream of `mouseover` events handled by this Window.
  Stream<MouseEvent> onMouseOver;

  /// Stream of `mouseup` events handled by this Window.
  Stream<MouseEvent> onMouseUp;

  /// Stream of `mousewheel` events handled by this Window.
  Stream<WheelEvent> onMouseWheel;

  /// Stream of `offline` events handled by this Window.
  Stream<Event> onOffline;

  /// Stream of `online` events handled by this Window.
  Stream<Event> onOnline;

  /// Stream of `pagehide` events handled by this Window.
  Stream<Event> onPageHide;

  /// Stream of `pageshow` events handled by this Window.
  Stream<Event> onPageShow;

  /// Declared by `dart:html`. Use `Stream<Event> onPause;` on `Window`.
  Stream<Event> onPause;

  /// Declared by `dart:html`. Use `Stream<Event> onPlay;` on `Window`.
  Stream<Event> onPlay;

  /// Declared by `dart:html`. Use `Stream<Event> onPlaying;` on `Window`.
  Stream<Event> onPlaying;

  /// Stream of `popstate` events handled by this Window.
  Stream<PopStateEvent> onPopState;

  /// Declared by `dart:html`. Use `Stream<Event> onProgress;` on `Window`.
  Stream<Event> onProgress;

  /// Declared by `dart:html`. Use `Stream<Event> onRateChange;` on `Window`.
  Stream<Event> onRateChange;

  /// Stream of `reset` events handled by this Window.
  Stream<Event> onReset;

  /// Stream of `resize` events handled by this Window.
  Stream<Event> onResize;

  /// Stream of `scroll` events handled by this Window.
  Stream<Event> onScroll;

  /// Stream of `search` events handled by this Window.
  Stream<Event> onSearch;

  /// Declared by `dart:html`. Use `Stream<Event> onSeeked;` on `Window`.
  Stream<Event> onSeeked;

  /// Declared by `dart:html`. Use `Stream<Event> onSeeking;` on `Window`.
  Stream<Event> onSeeking;

  /// Stream of `select` events handled by this Window.
  Stream<Event> onSelect;

  /// Declared by `dart:html`. Use `Stream<Event> onStalled;` on `Window`.
  Stream<Event> onStalled;

  /// Stream of `storage` events handled by this Window.
  Stream<StorageEvent> onStorage;

  /// Stream of `submit` events handled by this Window.
  Stream<Event> onSubmit;

  /// Declared by `dart:html`. Use `Stream<Event> onSuspend;` on `Window`.
  Stream<Event> onSuspend;

  /// Declared by `dart:html`. Use `Stream<Event> onTimeUpdate;` on `Window`.
  Stream<Event> onTimeUpdate;

  /// Stream of `touchcancel` events handled by this Window.
  Stream<TouchEvent> onTouchCancel;

  /// Stream of `touchend` events handled by this Window.
  Stream<TouchEvent> onTouchEnd;

  /// Stream of `touchmove` events handled by this Window.
  Stream<TouchEvent> onTouchMove;

  /// Stream of `touchstart` events handled by this Window.
  Stream<TouchEvent> onTouchStart;

  /// Stream of `transitionend` events handled by this Window.
  Stream<TransitionEvent> onTransitionEnd;

  /// Stream of `unload` events handled by this Window.
  Stream<Event> onUnload;

  /// Declared by `dart:html`. Use `Stream<Event> onVolumeChange;` on `Window`.
  Stream<Event> onVolumeChange;

  /// Declared by `dart:html`. Use `Stream<Event> onWaiting;` on `Window`.
  Stream<Event> onWaiting;

  /// Stream of `wheel` events handled by this Window.
  Stream<WheelEvent> onWheel;

  /// Static factory designed to expose `online` events to event handlers that are not necessarily instances of Window.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> onlineEvent;

  /// Opens a new window.
  WindowBase open(String url, String name, [ String? options ]);

  /// A reference to the window that opened this one.
  WindowBase? opener;

  /// Declared by `dart:html`. Use `int? orientation;` on `Window`.
  int? orientation;

  /// Declared by `dart:html`. Use `String? origin;` on `Window`.
  String? origin;

  /// The height of this window including all user interface elements.
  int outerHeight;

  /// The width of the window including all user interface elements.
  int outerWidth;

  /// Static factory designed to expose `pagehide` events to event handlers that are not necessarily instances of Window.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> pageHideEvent;

  /// Static factory designed to expose `pageshow` events to event handlers that are not necessarily instances of Window.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> pageShowEvent;

  /// Declared by `dart:html`. Use `int pageXOffset;` on `Window`.
  int pageXOffset;

  /// Declared by `dart:html`. Use `int pageYOffset;` on `Window`.
  int pageYOffset;

  /// A reference to the parent of this window.
  ///
  /// If this WindowBase has no parent, parent will return a reference to the WindowBase itself.
  WindowBase? parent;

  /// Timing and navigation data for this window.
  Performance performance;

  /// Static factory designed to expose `popstate` events to event handlers that are not necessarily instances of Window.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<PopStateEvent> popStateEvent;

  /// Sends a cross-origin message.
  void postMessage(dynamic message, String targetOrigin, [ List<Object>? transfer ]);

  /// Opens the print dialog for this window.
  void print();

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> progressEvent;` on `Window`.
  static const EventStreamProvider<Event> progressEvent;

  /// Called to draw an animation frame and then request the window to repaint after `callback` has finished (creating the animation).
  ///
  /// Use this method only if you need to later call cancelAnimationFrame. If not, the preferred Dart idiom is to set animation frames by calling animationFrame, which returns a Future.
  int requestAnimationFrame(FrameRequestCallback callback);

  /// Access a sandboxed file system of `size` bytes.
  ///
  /// If `persistent` is true, the application will request permission from the user to create lasting storage. This storage cannot be freed without the user's permission. Returns a Future whose value stores a reference to the sandboxed file system for use. Because the file system is sandboxed, applications cannot access file systems created in other web pages.
  Future<FileSystem> requestFileSystem(int size, { bool persistent = false, });

  /// Declared by `dart:html`. Use `int requestIdleCallback(IdleRequestCallback callback, [ Map? options ]);` on `Window`.
  int requestIdleCallback(IdleRequestCallback callback, [ Map? options ]);

  /// Resizes this window by an offset.
  void resizeBy(int x, int y);

  /// Resizes this window to a specific width and height.
  void resizeTo(int x, int y);

  /// Asynchronously retrieves a local filesystem entry.
  Future<Entry> resolveLocalFileSystemUrl(String url);

  /// Information about the screen displaying this window.
  Screen? screen;

  /// The distance from the left side of the screen to the left side of this window.
  int? screenLeft;

  /// The distance from the top of the screen to the top of this window.
  int? screenTop;

  /// The distance from the left side of the screen to the mouse pointer.
  int? screenX;

  /// The distance from the top of the screen to the mouse pointer.
  int? screenY;

  /// Scrolls the page horizontally and vertically to a specific point.
  ///
  /// This method is identical to scrollTo.
  void scroll([ dynamic options_OR_x, dynamic y, Map? scrollOptions ]);

  /// Scrolls the page horizontally and vertically by an offset.
  void scrollBy([ dynamic options_OR_x, dynamic y, Map? scrollOptions ]);

  /// Scrolls the page horizontally and vertically to a specific point.
  ///
  /// This method is identical to scroll.
  void scrollTo([ dynamic options_OR_x, dynamic y, Map? scrollOptions ]);

  /// The distance this window has been scrolled horizontally.
  int scrollX;

  /// The distance this window has been scrolled vertically.
  int scrollY;

  /// This window's scroll bars.
  BarProp? scrollbars;

  /// The current window.
  WindowBase? self;

  /// Storage for this window that is cleared when this session ends.
  Storage sessionStorage;

  /// Access to speech synthesis in the browser.
  SpeechSynthesis? speechSynthesis;

  /// Deprecated.
  String? status;

  /// This window's status bar.
  BarProp? statusbar;

  /// Stops the window from loading.
  void stop();

  /// Static factory designed to expose `storage` events to event handlers that are not necessarily instances of Window.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<StorageEvent> storageEvent;

  /// Access to CSS media queries.
  StyleMedia? styleMedia;

  /// convertPointFromNodeToPage and convertPointFromPageToNode are removed. see http://dev.w3.org/csswg/cssom-view/#geometry
  bool supportsPointConversions;

  /// This window's tool bar.
  BarProp? toolbar;

  /// A reference to the topmost window in the window hierarchy.
  ///
  /// If this WindowBase is the topmost WindowBase, top will return a reference to the WindowBase itself.
  WindowBase? top;

  /// Static factory designed to expose `unload` events to event handlers that are not necessarily instances of Window.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> unloadEvent;

  /// Declared by `dart:html`. Use `VisualViewport? visualViewport;` on `Window`.
  VisualViewport? visualViewport;

  /// The current window.
  WindowBase? window;

}
