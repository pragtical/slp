import 'dart:svg';

/// Use `SvgElement` from `dart:svg` as a class type.
class SvgElement extends Element implements GlobalEventHandlers, NoncedElement {

  /// Declared by `dart:svg`. Use `SvgElement.svg(String svg, { NodeValidator? validator, NodeTreeSanitizer? treeSanitizer, });` on `SvgElement`.
  SvgElement.svg(String svg, { NodeValidator? validator, NodeTreeSanitizer? treeSanitizer, });

  /// Declared by `dart:svg`. Use `SvgElement.tag(String tag);` on `SvgElement`.
  SvgElement.tag(String tag);

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> abortEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> abortEvent;

  /// Declared by `dart:svg`. Use `void blur();` on `SvgElement`.
  void blur();

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> blurEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> blurEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> canPlayEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> canPlayEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> canPlayThroughEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> canPlayThroughEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> changeEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> changeEvent;

  /// List of the direct children of this element.
  ///
  /// This collection can be used to add and remove elements from the document.
  List<Element> children;

  /// The set of CSS classes applied to this element.
  ///
  /// This set makes it easy to add, remove or toggle the classes applied to this element.
  CssClassSet classes;

  /// Declared by `dart:svg`. Use `void click();` on `SvgElement`.
  void click();

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<MouseEvent> clickEvent;` on `SvgElement`.
  static const EventStreamProvider<MouseEvent> clickEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<MouseEvent> contextMenuEvent;` on `SvgElement`.
  static const EventStreamProvider<MouseEvent> contextMenuEvent;

  /// Create a DocumentFragment from the HTML fragment and ensure that it follows the sanitization rules specified by the validator or treeSanitizer.
  ///
  /// If the default validation behavior is too restrictive then a new NodeValidator should be created, either extending or wrapping a default validator and overriding the validation APIs.
  DocumentFragment createFragment(String? svg, { NodeValidator? validator, NodeTreeSanitizer? treeSanitizer, });

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> doubleClickEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> doubleClickEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<MouseEvent> dragEndEvent;` on `SvgElement`.
  static const EventStreamProvider<MouseEvent> dragEndEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<MouseEvent> dragEnterEvent;` on `SvgElement`.
  static const EventStreamProvider<MouseEvent> dragEnterEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<MouseEvent> dragEvent;` on `SvgElement`.
  static const EventStreamProvider<MouseEvent> dragEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<MouseEvent> dragLeaveEvent;` on `SvgElement`.
  static const EventStreamProvider<MouseEvent> dragLeaveEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<MouseEvent> dragOverEvent;` on `SvgElement`.
  static const EventStreamProvider<MouseEvent> dragOverEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<MouseEvent> dragStartEvent;` on `SvgElement`.
  static const EventStreamProvider<MouseEvent> dragStartEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<MouseEvent> dropEvent;` on `SvgElement`.
  static const EventStreamProvider<MouseEvent> dropEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> durationChangeEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> durationChangeEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> emptiedEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> emptiedEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> endedEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> endedEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> errorEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> errorEvent;

  /// Declared by `dart:svg`. Use `void focus();` on `SvgElement`.
  void focus();

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> focusEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> focusEvent;

  /// Parses the HTML fragment and sets it as the contents of this element.
  ///
  /// This uses the default sanitization behavior to sanitize the HTML fragment, use setInnerHtml to override the default behavior.
  String? innerHtml;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> inputEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> inputEvent;

  /// Inserts `element` into the DOM at the specified location.
  ///
  /// To see the possible values for `where`, read the doc for insertAdjacentHtml.
  Element insertAdjacentElement(String where, Element element);

  /// Parses text as an HTML fragment and inserts it into the DOM at the specified location.
  ///
  /// The `where` parameter indicates where to insert the HTML fragment:
  void insertAdjacentHtml(String where, String text, { NodeValidator? validator, NodeTreeSanitizer? treeSanitizer, });

  /// Inserts text into the DOM at the specified location.
  ///
  /// To see the possible values for `where`, read the doc for insertAdjacentHtml.
  void insertAdjacentText(String where, String text);

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> invalidEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> invalidEvent;

  /// Declared by `dart:svg`. Use `bool isContentEditable;` on `SvgElement`.
  bool isContentEditable;

  /// Checks to see if the SVG element type is supported by the current platform.
  ///
  /// The tag should be a valid SVG element tag name.
  static bool isTagSupported(String tag);

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<KeyboardEvent> keyDownEvent;` on `SvgElement`.
  static const EventStreamProvider<KeyboardEvent> keyDownEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<KeyboardEvent> keyPressEvent;` on `SvgElement`.
  static const EventStreamProvider<KeyboardEvent> keyPressEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<KeyboardEvent> keyUpEvent;` on `SvgElement`.
  static const EventStreamProvider<KeyboardEvent> keyUpEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> loadEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> loadEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> loadedDataEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> loadedDataEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> loadedMetadataEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> loadedMetadataEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<MouseEvent> mouseDownEvent;` on `SvgElement`.
  static const EventStreamProvider<MouseEvent> mouseDownEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<MouseEvent> mouseEnterEvent;` on `SvgElement`.
  static const EventStreamProvider<MouseEvent> mouseEnterEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<MouseEvent> mouseLeaveEvent;` on `SvgElement`.
  static const EventStreamProvider<MouseEvent> mouseLeaveEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<MouseEvent> mouseMoveEvent;` on `SvgElement`.
  static const EventStreamProvider<MouseEvent> mouseMoveEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<MouseEvent> mouseOutEvent;` on `SvgElement`.
  static const EventStreamProvider<MouseEvent> mouseOutEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<MouseEvent> mouseOverEvent;` on `SvgElement`.
  static const EventStreamProvider<MouseEvent> mouseOverEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<MouseEvent> mouseUpEvent;` on `SvgElement`.
  static const EventStreamProvider<MouseEvent> mouseUpEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<WheelEvent> mouseWheelEvent;` on `SvgElement`.
  static const EventStreamProvider<WheelEvent> mouseWheelEvent;

  /// Declared by `dart:svg`. Use `String? nonce;` on `SvgElement`.
  String? nonce;

  /// Stream of `abort` events handled by this Element.
  ElementStream<Event> onAbort;

  /// Stream of `blur` events handled by this Element.
  ElementStream<Event> onBlur;

  /// Declared by `dart:svg`. Use `ElementStream<Event> onCanPlay;` on `SvgElement`.
  ElementStream<Event> onCanPlay;

  /// Declared by `dart:svg`. Use `ElementStream<Event> onCanPlayThrough;` on `SvgElement`.
  ElementStream<Event> onCanPlayThrough;

  /// Stream of `change` events handled by this Element.
  ElementStream<Event> onChange;

  /// Stream of `click` events handled by this Element.
  ElementStream<MouseEvent> onClick;

  /// Stream of `contextmenu` events handled by this Element.
  ElementStream<MouseEvent> onContextMenu;

  /// Stream of `doubleclick` events handled by this Element.
  ElementStream<Event> onDoubleClick;

  /// A stream of `drag` events fired when this element currently being dragged.
  ///
  /// A `drag` event is added to this stream as soon as the drag begins. A `drag` event is also added to this stream at intervals while the drag operation is still ongoing.
  ElementStream<MouseEvent> onDrag;

  /// A stream of `dragend` events fired when this element completes a drag operation.
  ElementStream<MouseEvent> onDragEnd;

  /// A stream of `dragenter` events fired when a dragged object is first dragged over this element.
  ElementStream<MouseEvent> onDragEnter;

  /// A stream of `dragleave` events fired when an object being dragged over this element leaves this element's target area.
  ElementStream<MouseEvent> onDragLeave;

  /// A stream of `dragover` events fired when a dragged object is currently being dragged over this element.
  ElementStream<MouseEvent> onDragOver;

  /// A stream of `dragstart` events fired when this element starts being dragged.
  ElementStream<MouseEvent> onDragStart;

  /// A stream of `drop` events fired when a dragged object is dropped on this element.
  ElementStream<MouseEvent> onDrop;

  /// Declared by `dart:svg`. Use `ElementStream<Event> onDurationChange;` on `SvgElement`.
  ElementStream<Event> onDurationChange;

  /// Declared by `dart:svg`. Use `ElementStream<Event> onEmptied;` on `SvgElement`.
  ElementStream<Event> onEmptied;

  /// Declared by `dart:svg`. Use `ElementStream<Event> onEnded;` on `SvgElement`.
  ElementStream<Event> onEnded;

  /// Stream of `error` events handled by this Element.
  ElementStream<Event> onError;

  /// Stream of `focus` events handled by this Element.
  ElementStream<Event> onFocus;

  /// Stream of `input` events handled by this Element.
  ElementStream<Event> onInput;

  /// Stream of `invalid` events handled by this Element.
  ElementStream<Event> onInvalid;

  /// Stream of `keydown` events handled by this Element.
  ElementStream<KeyboardEvent> onKeyDown;

  /// Stream of `keypress` events handled by this Element.
  ElementStream<KeyboardEvent> onKeyPress;

  /// Stream of `keyup` events handled by this Element.
  ElementStream<KeyboardEvent> onKeyUp;

  /// Stream of `load` events handled by this Element.
  ElementStream<Event> onLoad;

  /// Declared by `dart:svg`. Use `ElementStream<Event> onLoadedData;` on `SvgElement`.
  ElementStream<Event> onLoadedData;

  /// Declared by `dart:svg`. Use `ElementStream<Event> onLoadedMetadata;` on `SvgElement`.
  ElementStream<Event> onLoadedMetadata;

  /// Stream of `mousedown` events handled by this Element.
  ElementStream<MouseEvent> onMouseDown;

  /// Stream of `mouseenter` events handled by this Element.
  ElementStream<MouseEvent> onMouseEnter;

  /// Stream of `mouseleave` events handled by this Element.
  ElementStream<MouseEvent> onMouseLeave;

  /// Stream of `mousemove` events handled by this Element.
  ElementStream<MouseEvent> onMouseMove;

  /// Stream of `mouseout` events handled by this Element.
  ElementStream<MouseEvent> onMouseOut;

  /// Stream of `mouseover` events handled by this Element.
  ElementStream<MouseEvent> onMouseOver;

  /// Stream of `mouseup` events handled by this Element.
  ElementStream<MouseEvent> onMouseUp;

  /// Stream of `mousewheel` events handled by this Element.
  ElementStream<WheelEvent> onMouseWheel;

  /// Declared by `dart:svg`. Use `ElementStream<Event> onPause;` on `SvgElement`.
  ElementStream<Event> onPause;

  /// Declared by `dart:svg`. Use `ElementStream<Event> onPlay;` on `SvgElement`.
  ElementStream<Event> onPlay;

  /// Declared by `dart:svg`. Use `ElementStream<Event> onPlaying;` on `SvgElement`.
  ElementStream<Event> onPlaying;

  /// Declared by `dart:svg`. Use `ElementStream<Event> onRateChange;` on `SvgElement`.
  ElementStream<Event> onRateChange;

  /// Stream of `reset` events handled by this Element.
  ElementStream<Event> onReset;

  /// Declared by `dart:svg`. Use `ElementStream<Event> onResize;` on `SvgElement`.
  ElementStream<Event> onResize;

  /// Stream of `scroll` events handled by this Element.
  ElementStream<Event> onScroll;

  /// Declared by `dart:svg`. Use `ElementStream<Event> onSeeked;` on `SvgElement`.
  ElementStream<Event> onSeeked;

  /// Declared by `dart:svg`. Use `ElementStream<Event> onSeeking;` on `SvgElement`.
  ElementStream<Event> onSeeking;

  /// Stream of `select` events handled by this Element.
  ElementStream<Event> onSelect;

  /// Declared by `dart:svg`. Use `ElementStream<Event> onStalled;` on `SvgElement`.
  ElementStream<Event> onStalled;

  /// Stream of `submit` events handled by this Element.
  ElementStream<Event> onSubmit;

  /// Declared by `dart:svg`. Use `ElementStream<Event> onSuspend;` on `SvgElement`.
  ElementStream<Event> onSuspend;

  /// Declared by `dart:svg`. Use `ElementStream<Event> onTimeUpdate;` on `SvgElement`.
  ElementStream<Event> onTimeUpdate;

  /// Stream of `touchcancel` events handled by this Element.
  ElementStream<TouchEvent> onTouchCancel;

  /// Stream of `touchend` events handled by this Element.
  ElementStream<TouchEvent> onTouchEnd;

  /// Stream of `touchmove` events handled by this Element.
  ElementStream<TouchEvent> onTouchMove;

  /// Stream of `touchstart` events handled by this Element.
  ElementStream<TouchEvent> onTouchStart;

  /// Declared by `dart:svg`. Use `ElementStream<Event> onVolumeChange;` on `SvgElement`.
  ElementStream<Event> onVolumeChange;

  /// Declared by `dart:svg`. Use `ElementStream<Event> onWaiting;` on `SvgElement`.
  ElementStream<Event> onWaiting;

  /// Declared by `dart:svg`. Use `ElementStream<WheelEvent> onWheel;` on `SvgElement`.
  ElementStream<WheelEvent> onWheel;

  /// Declared by `dart:svg`. Use `String? outerHtml;` on `SvgElement`.
  String? outerHtml;

  /// Declared by `dart:svg`. Use `SvgSvgElement? ownerSvgElement;` on `SvgElement`.
  SvgSvgElement? ownerSvgElement;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> pauseEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> pauseEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> playEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> playEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> playingEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> playingEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> rateChangeEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> rateChangeEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> resetEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> resetEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> resizeEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> resizeEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> scrollEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> scrollEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> seekedEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> seekedEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> seekingEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> seekingEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> selectEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> selectEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> stalledEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> stalledEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> submitEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> submitEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> suspendEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> suspendEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> timeUpdateEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> timeUpdateEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<TouchEvent> touchCancelEvent;` on `SvgElement`.
  static const EventStreamProvider<TouchEvent> touchCancelEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<TouchEvent> touchEndEvent;` on `SvgElement`.
  static const EventStreamProvider<TouchEvent> touchEndEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<TouchEvent> touchMoveEvent;` on `SvgElement`.
  static const EventStreamProvider<TouchEvent> touchMoveEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<TouchEvent> touchStartEvent;` on `SvgElement`.
  static const EventStreamProvider<TouchEvent> touchStartEvent;

  /// Declared by `dart:svg`. Use `SvgElement? viewportElement;` on `SvgElement`.
  SvgElement? viewportElement;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> volumeChangeEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> volumeChangeEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<Event> waitingEvent;` on `SvgElement`.
  static const EventStreamProvider<Event> waitingEvent;

  /// Declared by `dart:svg`. Use `static const EventStreamProvider<WheelEvent> wheelEvent;` on `SvgElement`.
  static const EventStreamProvider<WheelEvent> wheelEvent;

}
