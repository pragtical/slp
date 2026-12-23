import 'dart:html';

/// An immutable list containing HTML elements. This list contains some additional methods when compared to regular lists for ease of CSS manipulation on a group of elements.
class ElementList extends ListBase {

  /// Declared by `dart:html`. Use `ElementList();` on `ElementList`.
  ElementList();

  /// Access dimensions and position of the first Element's content + padding + border box in this list.
  ///
  /// This returns a rectangle with the dimensions actually available for content in this element, in pixels, regardless of this element's box-sizing property. Unlike Element.getBoundingClientRect, the dimensions of this rectangle will return the same numerical height if the element is hidden or not. This can be used to retrieve jQuery's `outerHeight` value for an element.
  CssRect borderEdge;

  /// The union of all CSS classes applied to the elements in this list.
  ///
  /// This set makes it easy to add, remove or toggle (add if not present, remove if present) the classes applied to a collection of elements.
  CssClassSet classes;

  /// Access dimensions and position of the Elements in this list.
  ///
  /// Setting the height or width properties will set the height or width property for all elements in the list. This returns a rectangle with the dimensions actually available for content in this element, in pixels, regardless of this element's box-sizing property. Getting the height or width returns the height or width of the first Element in this list.
  CssRect contentEdge;

  /// Access dimensions and position of the first Element's content + padding + border + margin box in this list.
  ///
  /// This returns a rectangle with the dimensions actually available for content in this element, in pixels, regardless of this element's box-sizing property. Unlike Element.getBoundingClientRect, the dimensions of this rectangle will return the same numerical height if the element is hidden or not. This can be used to retrieve jQuery's `outerHeight` value for an element.
  CssRect marginEdge;

  /// Stream of `abort` events handled by this Element.
  ElementStream<Event> onAbort;

  /// Stream of `beforecopy` events handled by this Element.
  ElementStream<Event> onBeforeCopy;

  /// Stream of `beforecut` events handled by this Element.
  ElementStream<Event> onBeforeCut;

  /// Stream of `beforepaste` events handled by this Element.
  ElementStream<Event> onBeforePaste;

  /// Stream of `blur` events handled by this Element.
  ElementStream<Event> onBlur;

  /// Declared by `dart:html`. Use `ElementStream<Event> onCanPlay;` on `ElementList`.
  ElementStream<Event> onCanPlay;

  /// Declared by `dart:html`. Use `ElementStream<Event> onCanPlayThrough;` on `ElementList`.
  ElementStream<Event> onCanPlayThrough;

  /// Stream of `change` events handled by this Element.
  ElementStream<Event> onChange;

  /// Stream of `click` events handled by this Element.
  ElementStream<MouseEvent> onClick;

  /// Stream of `contextmenu` events handled by this Element.
  ElementStream<MouseEvent> onContextMenu;

  /// Stream of `copy` events handled by this Element.
  ElementStream<ClipboardEvent> onCopy;

  /// Stream of `cut` events handled by this Element.
  ElementStream<ClipboardEvent> onCut;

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

  /// Declared by `dart:html`. Use `ElementStream<Event> onDurationChange;` on `ElementList`.
  ElementStream<Event> onDurationChange;

  /// Declared by `dart:html`. Use `ElementStream<Event> onEmptied;` on `ElementList`.
  ElementStream<Event> onEmptied;

  /// Declared by `dart:html`. Use `ElementStream<Event> onEnded;` on `ElementList`.
  ElementStream<Event> onEnded;

  /// Stream of `error` events handled by this Element.
  ElementStream<Event> onError;

  /// Stream of `focus` events handled by this Element.
  ElementStream<Event> onFocus;

  /// Stream of `fullscreenchange` events handled by this Element.
  ElementStream<Event> onFullscreenChange;

  /// Stream of `fullscreenerror` events handled by this Element.
  ElementStream<Event> onFullscreenError;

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

  /// Declared by `dart:html`. Use `ElementStream<Event> onLoadedData;` on `ElementList`.
  ElementStream<Event> onLoadedData;

  /// Declared by `dart:html`. Use `ElementStream<Event> onLoadedMetadata;` on `ElementList`.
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

  /// Stream of `paste` events handled by this Element.
  ElementStream<ClipboardEvent> onPaste;

  /// Declared by `dart:html`. Use `ElementStream<Event> onPause;` on `ElementList`.
  ElementStream<Event> onPause;

  /// Declared by `dart:html`. Use `ElementStream<Event> onPlay;` on `ElementList`.
  ElementStream<Event> onPlay;

  /// Declared by `dart:html`. Use `ElementStream<Event> onPlaying;` on `ElementList`.
  ElementStream<Event> onPlaying;

  /// Declared by `dart:html`. Use `ElementStream<Event> onRateChange;` on `ElementList`.
  ElementStream<Event> onRateChange;

  /// Stream of `reset` events handled by this Element.
  ElementStream<Event> onReset;

  /// Declared by `dart:html`. Use `ElementStream<Event> onResize;` on `ElementList`.
  ElementStream<Event> onResize;

  /// Stream of `scroll` events handled by this Element.
  ElementStream<Event> onScroll;

  /// Stream of `search` events handled by this Element.
  ElementStream<Event> onSearch;

  /// Declared by `dart:html`. Use `ElementStream<Event> onSeeked;` on `ElementList`.
  ElementStream<Event> onSeeked;

  /// Declared by `dart:html`. Use `ElementStream<Event> onSeeking;` on `ElementList`.
  ElementStream<Event> onSeeking;

  /// Stream of `select` events handled by this Element.
  ElementStream<Event> onSelect;

  /// Stream of `selectstart` events handled by this Element.
  ElementStream<Event> onSelectStart;

  /// Declared by `dart:html`. Use `ElementStream<Event> onStalled;` on `ElementList`.
  ElementStream<Event> onStalled;

  /// Stream of `submit` events handled by this Element.
  ElementStream<Event> onSubmit;

  /// Declared by `dart:html`. Use `ElementStream<Event> onSuspend;` on `ElementList`.
  ElementStream<Event> onSuspend;

  /// Declared by `dart:html`. Use `ElementStream<Event> onTimeUpdate;` on `ElementList`.
  ElementStream<Event> onTimeUpdate;

  /// Stream of `touchcancel` events handled by this Element.
  ElementStream<TouchEvent> onTouchCancel;

  /// Stream of `touchend` events handled by this Element.
  ElementStream<TouchEvent> onTouchEnd;

  /// Stream of `touchenter` events handled by this Element.
  ElementStream<TouchEvent> onTouchEnter;

  /// Stream of `touchleave` events handled by this Element.
  ElementStream<TouchEvent> onTouchLeave;

  /// Stream of `touchmove` events handled by this Element.
  ElementStream<TouchEvent> onTouchMove;

  /// Stream of `touchstart` events handled by this Element.
  ElementStream<TouchEvent> onTouchStart;

  /// Stream of `transitionend` events handled by this Element.
  ElementStream<TransitionEvent> onTransitionEnd;

  /// Declared by `dart:html`. Use `ElementStream<Event> onVolumeChange;` on `ElementList`.
  ElementStream<Event> onVolumeChange;

  /// Declared by `dart:html`. Use `ElementStream<Event> onWaiting;` on `ElementList`.
  ElementStream<Event> onWaiting;

  /// Declared by `dart:html`. Use `ElementStream<WheelEvent> onWheel;` on `ElementList`.
  ElementStream<WheelEvent> onWheel;

  /// Access dimensions and position of the first Element's content + padding box in this list.
  ///
  /// This returns a rectangle with the dimensions actually available for content in this element, in pixels, regardless of this element's box-sizing property. Unlike Element.getBoundingClientRect, the dimensions of this rectangle will return the same numerical height if the element is hidden or not. This can be used to retrieve jQuery's `innerHeight` value for an element. This is also a rectangle equalling the dimensions of clientHeight and clientWidth.
  CssRect paddingEdge;

  /// Access the union of all CssStyleDeclarations that are associated with an ElementList.
  ///
  /// Grouping the style objects all together provides easy editing of specific properties of a collection of elements. Setting a specific property value will set that property in all Elements in the ElementList. Getting a specific property value will return the value of the property of the first element in the ElementList.
  CssStyleDeclarationBase style;

}
