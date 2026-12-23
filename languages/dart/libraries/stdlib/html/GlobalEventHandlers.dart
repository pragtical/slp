import 'dart:html';

/// Use `GlobalEventHandlers` from `dart:html` as a class type.
class GlobalEventHandlers implements EventTarget {

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> abortEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> abortEvent;

  /// Declared by `dart:html`. Use `void addEventListener(String type, dynamic listener( Event event )?, [ bool? useCapture ]);` on `GlobalEventHandlers`.
  void addEventListener(String type, dynamic listener( Event event )?, [ bool? useCapture ]);

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> blurEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> blurEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> canPlayEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> canPlayEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> canPlayThroughEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> canPlayThroughEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> changeEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> changeEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<MouseEvent> clickEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<MouseEvent> clickEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<MouseEvent> contextMenuEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<MouseEvent> contextMenuEvent;

  /// Declared by `dart:html`. Use `bool dispatchEvent(Event event);` on `GlobalEventHandlers`.
  bool dispatchEvent(Event event);

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> doubleClickEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> doubleClickEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<MouseEvent> dragEndEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<MouseEvent> dragEndEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<MouseEvent> dragEnterEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<MouseEvent> dragEnterEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<MouseEvent> dragEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<MouseEvent> dragEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<MouseEvent> dragLeaveEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<MouseEvent> dragLeaveEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<MouseEvent> dragOverEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<MouseEvent> dragOverEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<MouseEvent> dragStartEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<MouseEvent> dragStartEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<MouseEvent> dropEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<MouseEvent> dropEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> durationChangeEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> durationChangeEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> emptiedEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> emptiedEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> endedEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> endedEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> errorEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> errorEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> focusEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> focusEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> inputEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> inputEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> invalidEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> invalidEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<KeyboardEvent> keyDownEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<KeyboardEvent> keyDownEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<KeyboardEvent> keyPressEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<KeyboardEvent> keyPressEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<KeyboardEvent> keyUpEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<KeyboardEvent> keyUpEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> loadEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> loadEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> loadedDataEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> loadedDataEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> loadedMetadataEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> loadedMetadataEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<MouseEvent> mouseDownEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<MouseEvent> mouseDownEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<MouseEvent> mouseEnterEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<MouseEvent> mouseEnterEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<MouseEvent> mouseLeaveEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<MouseEvent> mouseLeaveEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<MouseEvent> mouseMoveEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<MouseEvent> mouseMoveEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<MouseEvent> mouseOutEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<MouseEvent> mouseOutEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<MouseEvent> mouseOverEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<MouseEvent> mouseOverEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<MouseEvent> mouseUpEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<MouseEvent> mouseUpEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<WheelEvent> mouseWheelEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<WheelEvent> mouseWheelEvent;

  /// This is an ease-of-use accessor for event streams which should only be used when an explicit accessor is not available.
  Events on;

  /// Declared by `dart:html`. Use `Stream<Event> onAbort;` on `GlobalEventHandlers`.
  Stream<Event> onAbort;

  /// Declared by `dart:html`. Use `Stream<Event> onBlur;` on `GlobalEventHandlers`.
  Stream<Event> onBlur;

  /// Declared by `dart:html`. Use `Stream<Event> onCanPlay;` on `GlobalEventHandlers`.
  Stream<Event> onCanPlay;

  /// Declared by `dart:html`. Use `Stream<Event> onCanPlayThrough;` on `GlobalEventHandlers`.
  Stream<Event> onCanPlayThrough;

  /// Declared by `dart:html`. Use `Stream<Event> onChange;` on `GlobalEventHandlers`.
  Stream<Event> onChange;

  /// Declared by `dart:html`. Use `Stream<MouseEvent> onClick;` on `GlobalEventHandlers`.
  Stream<MouseEvent> onClick;

  /// Declared by `dart:html`. Use `Stream<MouseEvent> onContextMenu;` on `GlobalEventHandlers`.
  Stream<MouseEvent> onContextMenu;

  /// Declared by `dart:html`. Use `Stream<Event> onDoubleClick;` on `GlobalEventHandlers`.
  Stream<Event> onDoubleClick;

  /// Declared by `dart:html`. Use `Stream<MouseEvent> onDrag;` on `GlobalEventHandlers`.
  Stream<MouseEvent> onDrag;

  /// Declared by `dart:html`. Use `Stream<MouseEvent> onDragEnd;` on `GlobalEventHandlers`.
  Stream<MouseEvent> onDragEnd;

  /// Declared by `dart:html`. Use `Stream<MouseEvent> onDragEnter;` on `GlobalEventHandlers`.
  Stream<MouseEvent> onDragEnter;

  /// Declared by `dart:html`. Use `Stream<MouseEvent> onDragLeave;` on `GlobalEventHandlers`.
  Stream<MouseEvent> onDragLeave;

  /// Declared by `dart:html`. Use `Stream<MouseEvent> onDragOver;` on `GlobalEventHandlers`.
  Stream<MouseEvent> onDragOver;

  /// Declared by `dart:html`. Use `Stream<MouseEvent> onDragStart;` on `GlobalEventHandlers`.
  Stream<MouseEvent> onDragStart;

  /// Declared by `dart:html`. Use `Stream<MouseEvent> onDrop;` on `GlobalEventHandlers`.
  Stream<MouseEvent> onDrop;

  /// Declared by `dart:html`. Use `Stream<Event> onDurationChange;` on `GlobalEventHandlers`.
  Stream<Event> onDurationChange;

  /// Declared by `dart:html`. Use `Stream<Event> onEmptied;` on `GlobalEventHandlers`.
  Stream<Event> onEmptied;

  /// Declared by `dart:html`. Use `Stream<Event> onEnded;` on `GlobalEventHandlers`.
  Stream<Event> onEnded;

  /// Declared by `dart:html`. Use `Stream<Event> onError;` on `GlobalEventHandlers`.
  Stream<Event> onError;

  /// Declared by `dart:html`. Use `Stream<Event> onFocus;` on `GlobalEventHandlers`.
  Stream<Event> onFocus;

  /// Declared by `dart:html`. Use `Stream<Event> onInput;` on `GlobalEventHandlers`.
  Stream<Event> onInput;

  /// Declared by `dart:html`. Use `Stream<Event> onInvalid;` on `GlobalEventHandlers`.
  Stream<Event> onInvalid;

  /// Declared by `dart:html`. Use `Stream<KeyboardEvent> onKeyDown;` on `GlobalEventHandlers`.
  Stream<KeyboardEvent> onKeyDown;

  /// Declared by `dart:html`. Use `Stream<KeyboardEvent> onKeyPress;` on `GlobalEventHandlers`.
  Stream<KeyboardEvent> onKeyPress;

  /// Declared by `dart:html`. Use `Stream<KeyboardEvent> onKeyUp;` on `GlobalEventHandlers`.
  Stream<KeyboardEvent> onKeyUp;

  /// Declared by `dart:html`. Use `Stream<Event> onLoad;` on `GlobalEventHandlers`.
  Stream<Event> onLoad;

  /// Declared by `dart:html`. Use `Stream<Event> onLoadedData;` on `GlobalEventHandlers`.
  Stream<Event> onLoadedData;

  /// Declared by `dart:html`. Use `Stream<Event> onLoadedMetadata;` on `GlobalEventHandlers`.
  Stream<Event> onLoadedMetadata;

  /// Declared by `dart:html`. Use `Stream<MouseEvent> onMouseDown;` on `GlobalEventHandlers`.
  Stream<MouseEvent> onMouseDown;

  /// Declared by `dart:html`. Use `Stream<MouseEvent> onMouseEnter;` on `GlobalEventHandlers`.
  Stream<MouseEvent> onMouseEnter;

  /// Declared by `dart:html`. Use `Stream<MouseEvent> onMouseLeave;` on `GlobalEventHandlers`.
  Stream<MouseEvent> onMouseLeave;

  /// Declared by `dart:html`. Use `Stream<MouseEvent> onMouseMove;` on `GlobalEventHandlers`.
  Stream<MouseEvent> onMouseMove;

  /// Declared by `dart:html`. Use `Stream<MouseEvent> onMouseOut;` on `GlobalEventHandlers`.
  Stream<MouseEvent> onMouseOut;

  /// Declared by `dart:html`. Use `Stream<MouseEvent> onMouseOver;` on `GlobalEventHandlers`.
  Stream<MouseEvent> onMouseOver;

  /// Declared by `dart:html`. Use `Stream<MouseEvent> onMouseUp;` on `GlobalEventHandlers`.
  Stream<MouseEvent> onMouseUp;

  /// Declared by `dart:html`. Use `Stream<WheelEvent> onMouseWheel;` on `GlobalEventHandlers`.
  Stream<WheelEvent> onMouseWheel;

  /// Declared by `dart:html`. Use `Stream<Event> onPause;` on `GlobalEventHandlers`.
  Stream<Event> onPause;

  /// Declared by `dart:html`. Use `Stream<Event> onPlay;` on `GlobalEventHandlers`.
  Stream<Event> onPlay;

  /// Declared by `dart:html`. Use `Stream<Event> onPlaying;` on `GlobalEventHandlers`.
  Stream<Event> onPlaying;

  /// Declared by `dart:html`. Use `Stream<Event> onRateChange;` on `GlobalEventHandlers`.
  Stream<Event> onRateChange;

  /// Declared by `dart:html`. Use `Stream<Event> onReset;` on `GlobalEventHandlers`.
  Stream<Event> onReset;

  /// Declared by `dart:html`. Use `Stream<Event> onResize;` on `GlobalEventHandlers`.
  Stream<Event> onResize;

  /// Declared by `dart:html`. Use `Stream<Event> onScroll;` on `GlobalEventHandlers`.
  Stream<Event> onScroll;

  /// Declared by `dart:html`. Use `Stream<Event> onSeeked;` on `GlobalEventHandlers`.
  Stream<Event> onSeeked;

  /// Declared by `dart:html`. Use `Stream<Event> onSeeking;` on `GlobalEventHandlers`.
  Stream<Event> onSeeking;

  /// Declared by `dart:html`. Use `Stream<Event> onSelect;` on `GlobalEventHandlers`.
  Stream<Event> onSelect;

  /// Declared by `dart:html`. Use `Stream<Event> onStalled;` on `GlobalEventHandlers`.
  Stream<Event> onStalled;

  /// Declared by `dart:html`. Use `Stream<Event> onSubmit;` on `GlobalEventHandlers`.
  Stream<Event> onSubmit;

  /// Declared by `dart:html`. Use `Stream<Event> onSuspend;` on `GlobalEventHandlers`.
  Stream<Event> onSuspend;

  /// Declared by `dart:html`. Use `Stream<Event> onTimeUpdate;` on `GlobalEventHandlers`.
  Stream<Event> onTimeUpdate;

  /// Declared by `dart:html`. Use `Stream<TouchEvent> onTouchCancel;` on `GlobalEventHandlers`.
  Stream<TouchEvent> onTouchCancel;

  /// Declared by `dart:html`. Use `Stream<TouchEvent> onTouchEnd;` on `GlobalEventHandlers`.
  Stream<TouchEvent> onTouchEnd;

  /// Declared by `dart:html`. Use `Stream<TouchEvent> onTouchMove;` on `GlobalEventHandlers`.
  Stream<TouchEvent> onTouchMove;

  /// Declared by `dart:html`. Use `Stream<TouchEvent> onTouchStart;` on `GlobalEventHandlers`.
  Stream<TouchEvent> onTouchStart;

  /// Declared by `dart:html`. Use `Stream<Event> onVolumeChange;` on `GlobalEventHandlers`.
  Stream<Event> onVolumeChange;

  /// Declared by `dart:html`. Use `Stream<Event> onWaiting;` on `GlobalEventHandlers`.
  Stream<Event> onWaiting;

  /// Declared by `dart:html`. Use `Stream<WheelEvent> onWheel;` on `GlobalEventHandlers`.
  Stream<WheelEvent> onWheel;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> pauseEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> pauseEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> playEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> playEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> playingEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> playingEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> rateChangeEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> rateChangeEvent;

  /// Declared by `dart:html`. Use `void removeEventListener(String type, dynamic listener( Event event )?, [ bool? useCapture ]);` on `GlobalEventHandlers`.
  void removeEventListener(String type, dynamic listener( Event event )?, [ bool? useCapture ]);

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> resetEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> resetEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> resizeEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> resizeEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> scrollEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> scrollEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> seekedEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> seekedEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> seekingEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> seekingEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> selectEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> selectEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> stalledEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> stalledEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> submitEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> submitEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> suspendEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> suspendEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> timeUpdateEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> timeUpdateEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<TouchEvent> touchCancelEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<TouchEvent> touchCancelEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<TouchEvent> touchEndEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<TouchEvent> touchEndEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<TouchEvent> touchMoveEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<TouchEvent> touchMoveEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<TouchEvent> touchStartEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<TouchEvent> touchStartEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> volumeChangeEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> volumeChangeEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> waitingEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<Event> waitingEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<WheelEvent> wheelEvent;` on `GlobalEventHandlers`.
  static const EventStreamProvider<WheelEvent> wheelEvent;

}
