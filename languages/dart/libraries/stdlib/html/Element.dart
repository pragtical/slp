import 'dart:html';

/// An abstract class, which all HTML elements extend.
class Element extends Node implements ParentNode, ChildNode, NonDocumentTypeChildNode, GlobalEventHandlers {

  /// Creates a new `<a>` element.
  ///
  /// This is equivalent to calling `new Element.tag('a')`.
  Element.a();

  /// Creates a new `<article>` element.
  ///
  /// This is equivalent to calling `new Element.tag('article')`.
  Element.article();

  /// Creates a new `<aside>` element.
  ///
  /// This is equivalent to calling `new Element.tag('aside')`.
  Element.aside();

  /// Creates a new `<audio>` element.
  ///
  /// This is equivalent to calling `new Element.tag('audio')`.
  Element.audio();

  /// Creates a new `<br>` element.
  ///
  /// This is equivalent to calling `new Element.tag('br')`.
  Element.br();

  /// Creates a new `<canvas>` element.
  ///
  /// This is equivalent to calling `new Element.tag('canvas')`.
  Element.canvas();

  /// Creates a new `<div>` element.
  ///
  /// This is equivalent to calling `new Element.tag('div')`.
  Element.div();

  /// Creates a new `<footer>` element.
  ///
  /// This is equivalent to calling `new Element.tag('footer')`.
  Element.footer();

  /// Creates a new `<header>` element.
  ///
  /// This is equivalent to calling `new Element.tag('header')`.
  Element.header();

  /// Creates a new `<hr>` element.
  ///
  /// This is equivalent to calling `new Element.tag('hr')`.
  Element.hr();

  /// Creates an HTML element from a valid fragment of HTML.
  ///
  /// The HTML fragment should contain only one single root element, any leading or trailing text nodes will be removed.
  Element.html(String? html, { NodeValidator? validator, NodeTreeSanitizer? treeSanitizer, });

  /// Creates a new `<iframe>` element.
  ///
  /// This is equivalent to calling `new Element.tag('iframe')`.
  Element.iframe();

  /// Creates a new `<img>` element.
  ///
  /// This is equivalent to calling `new Element.tag('img')`.
  Element.img();

  /// Creates a new `<li>` element.
  ///
  /// This is equivalent to calling `new Element.tag('li')`.
  Element.li();

  /// Creates a new `<nav>` element.
  ///
  /// This is equivalent to calling `new Element.tag('nav')`.
  Element.nav();

  /// Creates a new `<ol>` element.
  ///
  /// This is equivalent to calling `new Element.tag('ol')`.
  Element.ol();

  /// Creates a new `<option>` element.
  ///
  /// This is equivalent to calling `new Element.tag('option')`.
  Element.option();

  /// Creates a new `<p>` element.
  ///
  /// This is equivalent to calling `new Element.tag('p')`.
  Element.p();

  /// Creates a new `<pre>` element.
  ///
  /// This is equivalent to calling `new Element.tag('pre')`.
  Element.pre();

  /// Creates a new `<section>` element.
  ///
  /// This is equivalent to calling `new Element.tag('section')`.
  Element.section();

  /// Creates a new `<select>` element.
  ///
  /// This is equivalent to calling `new Element.tag('select')`.
  Element.select();

  /// Creates a new `<span>` element.
  ///
  /// This is equivalent to calling `new Element.tag('span')`.
  Element.span();

  /// Creates a new `<svg>` element.
  ///
  /// This is equivalent to calling `new Element.tag('svg')`.
  Element.svg();

  /// Creates a new `<table>` element.
  ///
  /// This is equivalent to calling `new Element.tag('table')`.
  Element.table();

  /// Creates the HTML element specified by the tag name.
  ///
  /// This is similar to Document.createElement. `tag` should be a valid HTML tag name. If `tag` is an unknown tag then this will create an UnknownElement.
  Element.tag(String tag, [ String? typeExtension ]);

  /// Creates a new `<td>` element.
  ///
  /// This is equivalent to calling `new Element.tag('td')`.
  Element.td();

  /// Creates a new `<textarea>` element.
  ///
  /// This is equivalent to calling `new Element.tag('textarea')`.
  Element.textarea();

  /// Creates a new `<th>` element.
  ///
  /// This is equivalent to calling `new Element.tag('th')`.
  Element.th();

  /// Creates a new `<tr>` element.
  ///
  /// This is equivalent to calling `new Element.tag('tr')`.
  Element.tr();

  /// Creates a new `<ul>` element.
  ///
  /// This is equivalent to calling `new Element.tag('ul')`.
  Element.ul();

  /// Creates a new `<video>` element.
  ///
  /// This is equivalent to calling `new Element.tag('video')`.
  Element.video();

  /// Static factory designed to expose `abort` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> abortEvent;

  /// Declared by `dart:html`. Use `AccessibleNode? accessibleNode;` on `Element`.
  AccessibleNode? accessibleNode;

  /// Declared by `dart:html`. Use `void after(Object nodes);` on `Element`.
  void after(Object nodes);

  /// Creates a new AnimationEffect object whose target element is the object on which the method is called, and calls the play() method of the AnimationTimeline object of the document timeline of the node document of the element, passing the newly created AnimationEffect as the argument to the method. Returns an Animation for the effect.
  ///
  /// Examples
  Animation animate(Iterable<Map<String, dynamic>> frames, [ dynamic timing ]);

  /// Parses the specified text as HTML and adds the resulting node after the last child of this element.
  void appendHtml(String text, { NodeValidator? validator, NodeTreeSanitizer? treeSanitizer, });

  /// Adds the specified text after the last child of this element.
  void appendText(String text);

  /// Declared by `dart:html`. Use `SlotElement? assignedSlot;` on `Element`.
  SlotElement? assignedSlot;

  /// Declared by `dart:html`. Use `ShadowRoot attachShadow(Map shadowRootInitDict);` on `Element`.
  ShadowRoot attachShadow(Map shadowRootInitDict);

  /// Called by the DOM when this element has been inserted into the live document.
  ///
  /// Warning: This API is part of multiple custom element APIs that are no longer supported.
  void attached();

  /// Called by the DOM whenever an attribute on this has been changed.
  void attributeChanged(String name, String oldValue, String newValue);

  /// All attributes on this element.
  ///
  /// Any modifications to the attribute map will automatically be applied to this element.
  Map<String, String> attributes;

  /// Declared by `dart:html`. Use `void before(Object nodes);` on `Element`.
  void before(Object nodes);

  /// Static factory designed to expose `beforecopy` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> beforeCopyEvent;

  /// Static factory designed to expose `beforecut` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> beforeCutEvent;

  /// Static factory designed to expose `beforepaste` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> beforePasteEvent;

  /// Declared by `dart:html`. Use `void blur();` on `Element`.
  void blur();

  /// Static factory designed to expose `blur` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> blurEvent;

  /// Access the dimensions and position of this element's content + padding + border box.
  ///
  /// This returns a rectangle with the dimensions actually available for content in this element, in pixels, regardless of this element's box-sizing property. Unlike getBoundingClientRect, the dimensions of this rectangle will return the same numerical height if the element is hidden or not. This can be used to retrieve jQuery's outerHeight value for an element.
  CssRect borderEdge;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> canPlayEvent;` on `Element`.
  static const EventStreamProvider<Event> canPlayEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> canPlayThroughEvent;` on `Element`.
  static const EventStreamProvider<Event> canPlayThroughEvent;

  /// Static factory designed to expose `change` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> changeEvent;

  /// List of the direct children of this element.
  ///
  /// This collection can be used to add and remove elements from the document.
  List<Element> children;

  /// Declared by `dart:html`. Use `String className;` on `Element`.
  String className;

  /// The set of CSS classes applied to this element.
  ///
  /// This set makes it easy to add, remove or toggle the classes applied to this element.
  CssClassSet classes;

  /// Declared by `dart:html`. Use `void click();` on `Element`.
  void click();

  /// Static factory designed to expose `click` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<MouseEvent> clickEvent;

  /// Gets the position of this element relative to the client area of the page.
  Rectangle<num> client;

  /// Declared by `dart:html`. Use `int clientHeight;` on `Element`.
  int clientHeight;

  /// Declared by `dart:html`. Use `int? clientLeft;` on `Element`.
  int? clientLeft;

  /// Declared by `dart:html`. Use `int? clientTop;` on `Element`.
  int? clientTop;

  /// Declared by `dart:html`. Use `int clientWidth;` on `Element`.
  int clientWidth;

  /// Declared by `dart:html`. Use `Element? closest(String selectors);` on `Element`.
  Element? closest(String selectors);

  /// Declared by `dart:html`. Use `String? computedName;` on `Element`.
  String? computedName;

  /// Declared by `dart:html`. Use `String? computedRole;` on `Element`.
  String? computedRole;

  /// Access this element's content position.
  ///
  /// This returns a rectangle with the dimensions actually available for content in this element, in pixels, regardless of this element's box-sizing property. Unlike getBoundingClientRect, the dimensions of this rectangle will return the same numerical height if the element is hidden or not.
  CssRect contentEdge;

  /// Declared by `dart:html`. Use `String contentEditable;` on `Element`.
  String contentEditable;

  /// Static factory designed to expose `contextmenu` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<MouseEvent> contextMenuEvent;

  /// Static factory designed to expose `copy` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<ClipboardEvent> copyEvent;

  /// Create a DocumentFragment from the HTML fragment and ensure that it follows the sanitization rules specified by the validator or treeSanitizer.
  ///
  /// If the default validation behavior is too restrictive then a new NodeValidator should be created, either extending or wrapping a default validator and overriding the validation APIs.
  DocumentFragment createFragment(String? html, { NodeValidator? validator, NodeTreeSanitizer? treeSanitizer, });

  /// Creates a new shadow root for this shadow host.
  ShadowRoot createShadowRoot();

  /// Static factory designed to expose `cut` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<ClipboardEvent> cutEvent;

  /// Allows access to all custom data attributes (data-*) set on this element.
  ///
  /// Any data attributes in the markup will be converted to camel-cased keys in the map based on these conversion rules.
  Map<String, String> dataset;

  /// Called by the DOM when this element has been removed from the live document.
  ///
  /// Warning: This API is part of multiple custom element APIs that are no longer supported. draft specification.
  void detached();

  /// Declared by `dart:html`. Use `String? dir;` on `Element`.
  String? dir;

  /// Provides the coordinates of the element relative to the top of the document.
  ///
  /// This method is the Dart equivalent to jQuery's offset method.
  Point<num> documentOffset;

  /// Static factory designed to expose `doubleclick` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> doubleClickEvent;

  /// A stream of `dragend` events fired when an element completes a drag operation.
  static const EventStreamProvider<MouseEvent> dragEndEvent;

  /// A stream of `dragenter` events fired when a dragged object is first dragged over an element.
  static const EventStreamProvider<MouseEvent> dragEnterEvent;

  /// A stream of `drag` events fired when an element is currently being dragged.
  ///
  /// A `drag` event is added to this stream as soon as the drag begins. A `drag` event is also added to this stream at intervals while the drag operation is still ongoing.
  static const EventStreamProvider<MouseEvent> dragEvent;

  /// A stream of `dragleave` events fired when an object being dragged over an element leaves the element's target area.
  static const EventStreamProvider<MouseEvent> dragLeaveEvent;

  /// A stream of `dragover` events fired when a dragged object is currently being dragged over an element.
  static const EventStreamProvider<MouseEvent> dragOverEvent;

  /// A stream of `dragstart` events for a dragged element whose drag has begun.
  static const EventStreamProvider<MouseEvent> dragStartEvent;

  /// Indicates whether the element can be dragged and dropped.
  bool draggable;

  /// A stream of `drop` events fired when a dragged object is dropped on an element.
  static const EventStreamProvider<MouseEvent> dropEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> durationChangeEvent;` on `Element`.
  static const EventStreamProvider<Event> durationChangeEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> emptiedEvent;` on `Element`.
  static const EventStreamProvider<Event> emptiedEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> endedEvent;` on `Element`.
  static const EventStreamProvider<Event> endedEvent;

  /// Deprecated*: override attached instead.
  void enteredView();

  /// Static factory designed to expose `error` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> errorEvent;

  /// Declared by `dart:html`. Use `void focus();` on `Element`.
  void focus();

  /// Static factory designed to expose `focus` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> focusEvent;

  /// Static factory designed to expose `fullscreenchange` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> fullscreenChangeEvent;

  /// Static factory designed to expose `fullscreenerror` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> fullscreenErrorEvent;

  /// Declared by `dart:html`. Use `List<Animation> getAnimations();` on `Element`.
  List<Animation> getAnimations();

  /// Declared by `dart:html`. Use `String? getAttribute(String name);` on `Element`.
  String? getAttribute(String name);

  /// Declared by `dart:html`. Use `String? getAttributeNS(String? namespaceURI, String name);` on `Element`.
  String? getAttributeNS(String? namespaceURI, String name);

  /// Declared by `dart:html`. Use `List<String> getAttributeNames();` on `Element`.
  List<String> getAttributeNames();

  /// Returns the smallest bounding rectangle that encompasses this element's padding, scrollbar, and border.
  Rectangle<num> getBoundingClientRect();

  /// Declared by `dart:html`. Use `List<Rectangle<num>> getClientRects();` on `Element`.
  List<Rectangle<num>> getClientRects();

  /// The set of all CSS values applied to this element, including inherited and default values.
  ///
  /// The computedStyle contains values that are inherited from other sources, such as parent elements or stylesheets. This differs from the style property, which contains only the values specified directly on this element.
  CssStyleDeclaration getComputedStyle([ String? pseudoElement ]);

  /// Returns a list of shadow DOM insertion points to which this element is distributed.
  List<Node> getDestinationInsertionPoints();

  /// Returns a list of nodes with the given class name inside this element.
  List<Node> getElementsByClassName(String classNames);

  /// Gets a map for manipulating the attributes of a particular namespace.
  ///
  /// This is primarily useful for SVG attributes such as xref:link.
  Map<String, String> getNamespacedAttributes(String namespace);

  /// Declared by `dart:html`. Use `bool hasAttribute(String name);` on `Element`.
  bool hasAttribute(String name);

  /// Declared by `dart:html`. Use `bool hasAttributeNS(String? namespaceURI, String name);` on `Element`.
  bool hasAttributeNS(String? namespaceURI, String name);

  /// Declared by `dart:html`. Use `bool hasPointerCapture(int pointerId);` on `Element`.
  bool hasPointerCapture(int pointerId);

  /// Indicates whether the element is not relevant to the page's current state.
  bool hidden;

  /// Declared by `dart:html`. Use `String id;` on `Element`.
  String id;

  /// Declared by `dart:html`. Use `bool? inert;` on `Element`.
  bool? inert;

  /// Parses the HTML fragment and sets it as the contents of this element.
  ///
  /// This uses the default sanitization behavior to sanitize the HTML fragment, use setInnerHtml to override the default behavior.
  String? innerHtml;

  /// Declared by `dart:html`. Use `String innerText;` on `Element`.
  String innerText;

  /// Static factory designed to expose `input` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> inputEvent;

  /// Declared by `dart:html`. Use `String? inputMode;` on `Element`.
  String? inputMode;

  /// Inserts `element` into the DOM at the specified location.
  ///
  /// To see the possible values for `where`, read the doc for insertAdjacentHtml.
  Element insertAdjacentElement(String where, Element element);

  /// Parses text as an HTML fragment and inserts it into the DOM at the specified location.
  ///
  /// The `where` parameter indicates where to insert the HTML fragment:
  void insertAdjacentHtml(String where, String html, { NodeValidator? validator, NodeTreeSanitizer? treeSanitizer, });

  /// Inserts text into the DOM at the specified location.
  ///
  /// To see the possible values for `where`, read the doc for insertAdjacentHtml.
  void insertAdjacentText(String where, String text);

  /// Static factory designed to expose `invalid` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> invalidEvent;

  /// Declared by `dart:html`. Use `bool? isContentEditable;` on `Element`.
  bool? isContentEditable;

  /// Checks to see if the tag name is supported by the current platform.
  ///
  /// The tag should be a valid HTML tag name.
  static bool isTagSupported(String tag);

  /// Static factory designed to expose `keydown` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<KeyboardEvent> keyDownEvent;

  /// Static factory designed to expose `keypress` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<KeyboardEvent> keyPressEvent;

  /// Static factory designed to expose `keyup` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<KeyboardEvent> keyUpEvent;

  /// Declared by `dart:html`. Use `String? lang;` on `Element`.
  String? lang;

  /// Deprecated*: override detached instead.
  void leftView();

  /// Static factory designed to expose `load` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> loadEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> loadedDataEvent;` on `Element`.
  static const EventStreamProvider<Event> loadedDataEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> loadedMetadataEvent;` on `Element`.
  static const EventStreamProvider<Event> loadedMetadataEvent;

  /// Declared by `dart:html`. Use `String localName;` on `Element`.
  String localName;

  /// Access the dimensions and position of this element's content + padding + border + margin box.
  ///
  /// This returns a rectangle with the dimensions actually available for content in this element, in pixels, regardless of this element's box-sizing property. Unlike getBoundingClientRect, the dimensions of this rectangle will return the same numerical height if the element is hidden or not. This can be used to retrieve jQuery's outerHeight value for an element.
  CssRect marginEdge;

  /// Checks if this element matches the CSS selectors.
  bool matches(String selectors);

  /// Checks if this element or any of its parents match the CSS selectors.
  bool matchesWithAncestors(String selectors);

  /// Static factory designed to expose `mousedown` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<MouseEvent> mouseDownEvent;

  /// Static factory designed to expose `mouseenter` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<MouseEvent> mouseEnterEvent;

  /// Static factory designed to expose `mouseleave` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<MouseEvent> mouseLeaveEvent;

  /// Static factory designed to expose `mousemove` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<MouseEvent> mouseMoveEvent;

  /// Static factory designed to expose `mouseout` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<MouseEvent> mouseOutEvent;

  /// Static factory designed to expose `mouseover` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<MouseEvent> mouseOverEvent;

  /// Static factory designed to expose `mouseup` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<MouseEvent> mouseUpEvent;

  /// Static factory designed to expose `mousewheel` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<WheelEvent> mouseWheelEvent;

  /// A URI that identifies the XML namespace of this element.
  ///
  /// `null` if no namespace URI is specified.
  String? namespaceUri;

  /// Declared by `dart:html`. Use `Element? nextElementSibling;` on `Element`.
  Element? nextElementSibling;

  /// Gets the offset of this element relative to its offsetParent.
  Rectangle<num> offset;

  /// Declared by `dart:html`. Use `int offsetHeight;` on `Element`.
  int offsetHeight;

  /// Declared by `dart:html`. Use `int offsetLeft;` on `Element`.
  int offsetLeft;

  /// Declared by `dart:html`. Use `Element? offsetParent;` on `Element`.
  Element? offsetParent;

  /// Provides the offset of this element's borderEdge relative to the specified `parent`.
  ///
  /// This is the Dart equivalent of jQuery's position method. Unlike jQuery's position, however, `parent` can be any parent element of `this`, rather than only `this`'s immediate offsetParent. If the specified element is not an offset parent or transitive offset parent to this element, an ArgumentError is thrown.
  Point<num> offsetTo(Element parent);

  /// Declared by `dart:html`. Use `int offsetTop;` on `Element`.
  int offsetTop;

  /// Declared by `dart:html`. Use `int offsetWidth;` on `Element`.
  int offsetWidth;

  /// This is an ease-of-use accessor for event streams which should only be used when an explicit accessor is not available.
  ElementEvents on;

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

  /// Declared by `dart:html`. Use `ElementStream<Event> onCanPlay;` on `Element`.
  ElementStream<Event> onCanPlay;

  /// Declared by `dart:html`. Use `ElementStream<Event> onCanPlayThrough;` on `Element`.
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

  /// Declared by `dart:html`. Use `ElementStream<Event> onDurationChange;` on `Element`.
  ElementStream<Event> onDurationChange;

  /// Declared by `dart:html`. Use `ElementStream<Event> onEmptied;` on `Element`.
  ElementStream<Event> onEmptied;

  /// Declared by `dart:html`. Use `ElementStream<Event> onEnded;` on `Element`.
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

  /// Declared by `dart:html`. Use `ElementStream<Event> onLoadedData;` on `Element`.
  ElementStream<Event> onLoadedData;

  /// Declared by `dart:html`. Use `ElementStream<Event> onLoadedMetadata;` on `Element`.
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

  /// Declared by `dart:html`. Use `ElementStream<Event> onPause;` on `Element`.
  ElementStream<Event> onPause;

  /// Declared by `dart:html`. Use `ElementStream<Event> onPlay;` on `Element`.
  ElementStream<Event> onPlay;

  /// Declared by `dart:html`. Use `ElementStream<Event> onPlaying;` on `Element`.
  ElementStream<Event> onPlaying;

  /// Declared by `dart:html`. Use `ElementStream<Event> onRateChange;` on `Element`.
  ElementStream<Event> onRateChange;

  /// Stream of `reset` events handled by this Element.
  ElementStream<Event> onReset;

  /// Declared by `dart:html`. Use `ElementStream<Event> onResize;` on `Element`.
  ElementStream<Event> onResize;

  /// Stream of `scroll` events handled by this Element.
  ElementStream<Event> onScroll;

  /// Stream of `search` events handled by this Element.
  ElementStream<Event> onSearch;

  /// Declared by `dart:html`. Use `ElementStream<Event> onSeeked;` on `Element`.
  ElementStream<Event> onSeeked;

  /// Declared by `dart:html`. Use `ElementStream<Event> onSeeking;` on `Element`.
  ElementStream<Event> onSeeking;

  /// Stream of `select` events handled by this Element.
  ElementStream<Event> onSelect;

  /// Stream of `selectstart` events handled by this Element.
  ElementStream<Event> onSelectStart;

  /// Declared by `dart:html`. Use `ElementStream<Event> onStalled;` on `Element`.
  ElementStream<Event> onStalled;

  /// Stream of `submit` events handled by this Element.
  ElementStream<Event> onSubmit;

  /// Declared by `dart:html`. Use `ElementStream<Event> onSuspend;` on `Element`.
  ElementStream<Event> onSuspend;

  /// Declared by `dart:html`. Use `ElementStream<Event> onTimeUpdate;` on `Element`.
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

  /// Declared by `dart:html`. Use `ElementStream<Event> onVolumeChange;` on `Element`.
  ElementStream<Event> onVolumeChange;

  /// Declared by `dart:html`. Use `ElementStream<Event> onWaiting;` on `Element`.
  ElementStream<Event> onWaiting;

  /// Declared by `dart:html`. Use `ElementStream<WheelEvent> onWheel;` on `Element`.
  ElementStream<WheelEvent> onWheel;

  /// Declared by `dart:html`. Use `String? outerHtml;` on `Element`.
  String? outerHtml;

  /// Access the dimensions and position of this element's content + padding box.
  ///
  /// This returns a rectangle with the dimensions actually available for content in this element, in pixels, regardless of this element's box-sizing property. Unlike getBoundingClientRect, the dimensions of this rectangle will return the same numerical height if the element is hidden or not. This can be used to retrieve jQuery's innerHeight value for an element. This is also a rectangle equalling the dimensions of clientHeight and clientWidth.
  CssRect paddingEdge;

  /// Static factory designed to expose `paste` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<ClipboardEvent> pasteEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> pauseEvent;` on `Element`.
  static const EventStreamProvider<Event> pauseEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> playEvent;` on `Element`.
  static const EventStreamProvider<Event> playEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> playingEvent;` on `Element`.
  static const EventStreamProvider<Event> playingEvent;

  /// Declared by `dart:html`. Use `Element? previousElementSibling;` on `Element`.
  Element? previousElementSibling;

  /// Finds the first descendant element of this element that matches the specified group of selectors.
  ///
  /// `selectors` should be a string using CSS selector syntax.
  Element? querySelector(String selectors);

  /// Finds all descendent elements of this element that match the specified group of selectors.
  ///
  /// `selectors` should be a string using CSS selector syntax.
  ElementList<T> querySelectorAll<T extends Element>(String selectors);

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> rateChangeEvent;` on `Element`.
  static const EventStreamProvider<Event> rateChangeEvent;

  /// Declared by `dart:html`. Use `void releasePointerCapture(int pointerId);` on `Element`.
  void releasePointerCapture(int pointerId);

  /// Declared by `dart:html`. Use `void removeAttribute(String name);` on `Element`.
  void removeAttribute(String name);

  /// Declared by `dart:html`. Use `void removeAttributeNS(String? namespaceURI, String name);` on `Element`.
  void removeAttributeNS(String? namespaceURI, String name);

  /// Displays this element fullscreen.
  Future<void> requestFullscreen([ Map? options ]);

  /// Declared by `dart:html`. Use `void requestPointerLock();` on `Element`.
  void requestPointerLock();

  /// Static factory designed to expose `reset` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> resetEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> resizeEvent;` on `Element`.
  static const EventStreamProvider<Event> resizeEvent;

  /// Declared by `dart:html`. Use `void scroll([ dynamic options_OR_x, num? y ]);` on `Element`.
  void scroll([ dynamic options_OR_x, num? y ]);

  /// Declared by `dart:html`. Use `void scrollBy([ dynamic options_OR_x, num? y ]);` on `Element`.
  void scrollBy([ dynamic options_OR_x, num? y ]);

  /// Static factory designed to expose `scroll` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> scrollEvent;

  /// Declared by `dart:html`. Use `int scrollHeight;` on `Element`.
  int scrollHeight;

  /// Scrolls this element into view.
  ///
  /// Only one of the alignment options may be specified at a time.
  void scrollIntoView([ ScrollAlignment? alignment ]);

  /// Nonstandard version of `scrollIntoView` that scrolls the current element into the visible area of the browser window if it's not already within the visible area of the browser window. If the element is already within the visible area of the browser window, then no scrolling takes place.
  void scrollIntoViewIfNeeded([ bool? centerIfNeeded ]);

  /// Declared by `dart:html`. Use `int scrollLeft;` on `Element`.
  int scrollLeft;

  /// Declared by `dart:html`. Use `void scrollTo([ dynamic options_OR_x, num? y ]);` on `Element`.
  void scrollTo([ dynamic options_OR_x, num? y ]);

  /// Declared by `dart:html`. Use `int scrollTop;` on `Element`.
  int scrollTop;

  /// Declared by `dart:html`. Use `int scrollWidth;` on `Element`.
  int scrollWidth;

  /// Static factory designed to expose `search` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> searchEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> seekedEvent;` on `Element`.
  static const EventStreamProvider<Event> seekedEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> seekingEvent;` on `Element`.
  static const EventStreamProvider<Event> seekingEvent;

  /// Static factory designed to expose `select` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> selectEvent;

  /// Static factory designed to expose `selectstart` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> selectStartEvent;

  /// Declared by `dart:html`. Use `Future<ScrollState> setApplyScroll(String nativeScrollBehavior);` on `Element`.
  Future<ScrollState> setApplyScroll(String nativeScrollBehavior);

  /// Declared by `dart:html`. Use `void setAttribute(String name, Object value);` on `Element`.
  void setAttribute(String name, Object value);

  /// Declared by `dart:html`. Use `void setAttributeNS(String? namespaceURI, String name, Object value);` on `Element`.
  void setAttributeNS(String? namespaceURI, String name, Object value);

  /// Declared by `dart:html`. Use `Future<ScrollState> setDistributeScroll(String nativeScrollBehavior);` on `Element`.
  Future<ScrollState> setDistributeScroll(String nativeScrollBehavior);

  /// Parses the HTML fragment and sets it as the contents of this element. This ensures that the generated content follows the sanitization rules specified by the validator or treeSanitizer.
  ///
  /// If the default validation behavior is too restrictive then a new NodeValidator should be created, either extending or wrapping a default validator and overriding the validation APIs.
  void setInnerHtml(String? html, { NodeValidator? validator, NodeTreeSanitizer? treeSanitizer, });

  /// Declared by `dart:html`. Use `void setPointerCapture(int pointerId);` on `Element`.
  void setPointerCapture(int pointerId);

  /// The shadow root of this shadow host.
  ShadowRoot? shadowRoot;

  /// Declared by `dart:html`. Use `String? slot;` on `Element`.
  String? slot;

  /// Declared by `dart:html`. Use `bool? spellcheck;` on `Element`.
  bool? spellcheck;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> stalledEvent;` on `Element`.
  static const EventStreamProvider<Event> stalledEvent;

  /// Declared by `dart:html`. Use `CssStyleDeclaration style;` on `Element`.
  CssStyleDeclaration style;

  /// Declared by `dart:html`. Use `StylePropertyMap? styleMap;` on `Element`.
  StylePropertyMap? styleMap;

  /// Static factory designed to expose `submit` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> submitEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> suspendEvent;` on `Element`.
  static const EventStreamProvider<Event> suspendEvent;

  /// Declared by `dart:html`. Use `int? tabIndex;` on `Element`.
  int? tabIndex;

  /// Declared by `dart:html`. Use `String tagName;` on `Element`.
  String tagName;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> timeUpdateEvent;` on `Element`.
  static const EventStreamProvider<Event> timeUpdateEvent;

  /// Declared by `dart:html`. Use `String? title;` on `Element`.
  String? title;

  /// The string representation of this element.
  ///
  /// This is equivalent to reading the localName property.
  String toString();

  /// Static factory designed to expose `touchcancel` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<TouchEvent> touchCancelEvent;

  /// Static factory designed to expose `touchend` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<TouchEvent> touchEndEvent;

  /// Static factory designed to expose `touchenter` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<TouchEvent> touchEnterEvent;

  /// Static factory designed to expose `touchleave` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<TouchEvent> touchLeaveEvent;

  /// Static factory designed to expose `touchmove` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<TouchEvent> touchMoveEvent;

  /// Static factory designed to expose `touchstart` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<TouchEvent> touchStartEvent;

  /// Static factory designed to expose `transitionend` events to event handlers that are not necessarily instances of Element.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<TransitionEvent> transitionEndEvent;

  /// Specifies whether this element's text content changes when the page is localized.
  bool? translate;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> volumeChangeEvent;` on `Element`.
  static const EventStreamProvider<Event> volumeChangeEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> waitingEvent;` on `Element`.
  static const EventStreamProvider<Event> waitingEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<WheelEvent> wheelEvent;` on `Element`.
  static const EventStreamProvider<WheelEvent> wheelEvent;

}
