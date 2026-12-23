/**
 * Global event handlers event map interface. Pass to `GlobalEventHandlers.addEventListener()` and `GlobalEventHandlers.removeEventListener()`.
 */
declare class GlobalEventHandlersEventMap {

  /**
   * The `abort` event supplies a `UIEvent` to a listener registered for this name.
   */
  abort: UIEvent;

  /**
   * The `animationcancel` event supplies a `AnimationEvent` to a listener registered for this name.
   */
  animationcancel: AnimationEvent;

  /**
   * The `animationend` event supplies a `AnimationEvent` to a listener registered for this name.
   */
  animationend: AnimationEvent;

  /**
   * The `animationiteration` event supplies a `AnimationEvent` to a listener registered for this name.
   */
  animationiteration: AnimationEvent;

  /**
   * The `animationstart` event supplies a `AnimationEvent` to a listener registered for this name.
   */
  animationstart: AnimationEvent;

  /**
   * The `auxclick` event supplies a `PointerEvent` to a listener registered for this name.
   */
  auxclick: PointerEvent;

  /**
   * The `beforeinput` event supplies a `InputEvent` to a listener registered for this name.
   */
  beforeinput: InputEvent;

  /**
   * The `beforematch` event supplies a `Event` to a listener registered for this name.
   */
  beforematch: Event;

  /**
   * The `beforetoggle` event supplies a `ToggleEvent` to a listener registered for this name.
   */
  beforetoggle: ToggleEvent;

  /**
   * The `blur` event supplies a `FocusEvent` to a listener registered for this name.
   */
  blur: FocusEvent;

  /**
   * The `cancel` event supplies a `Event` to a listener registered for this name.
   */
  cancel: Event;

  /**
   * The `canplay` event supplies a `Event` to a listener registered for this name.
   */
  canplay: Event;

  /**
   * The `canplaythrough` event supplies a `Event` to a listener registered for this name.
   */
  canplaythrough: Event;

  /**
   * The `change` event supplies a `Event` to a listener registered for this name.
   */
  change: Event;

  /**
   * The `click` event supplies a `PointerEvent` to a listener registered for this name.
   */
  click: PointerEvent;

  /**
   * The `close` event supplies a `Event` to a listener registered for this name.
   */
  close: Event;

  /**
   * The `command` event supplies a `Event` to a listener registered for this name.
   */
  command: Event;

  /**
   * The `compositionend` event supplies a `CompositionEvent` to a listener registered for this name.
   */
  compositionend: CompositionEvent;

  /**
   * The `compositionstart` event supplies a `CompositionEvent` to a listener registered for this name.
   */
  compositionstart: CompositionEvent;

  /**
   * The `compositionupdate` event supplies a `CompositionEvent` to a listener registered for this name.
   */
  compositionupdate: CompositionEvent;

  /**
   * The `contextlost` event supplies a `Event` to a listener registered for this name.
   */
  contextlost: Event;

  /**
   * The `contextmenu` event supplies a `PointerEvent` to a listener registered for this name.
   */
  contextmenu: PointerEvent;

  /**
   * The `contextrestored` event supplies a `Event` to a listener registered for this name.
   */
  contextrestored: Event;

  /**
   * The `copy` event supplies a `ClipboardEvent` to a listener registered for this name.
   */
  copy: ClipboardEvent;

  /**
   * The `cuechange` event supplies a `Event` to a listener registered for this name.
   */
  cuechange: Event;

  /**
   * The `cut` event supplies a `ClipboardEvent` to a listener registered for this name.
   */
  cut: ClipboardEvent;

  /**
   * The `dblclick` event supplies a `MouseEvent` to a listener registered for this name.
   */
  dblclick: MouseEvent;

  /**
   * The `drag` event supplies a `DragEvent` to a listener registered for this name.
   */
  drag: DragEvent;

  /**
   * The `dragend` event supplies a `DragEvent` to a listener registered for this name.
   */
  dragend: DragEvent;

  /**
   * The `dragenter` event supplies a `DragEvent` to a listener registered for this name.
   */
  dragenter: DragEvent;

  /**
   * The `dragleave` event supplies a `DragEvent` to a listener registered for this name.
   */
  dragleave: DragEvent;

  /**
   * The `dragover` event supplies a `DragEvent` to a listener registered for this name.
   */
  dragover: DragEvent;

  /**
   * The `dragstart` event supplies a `DragEvent` to a listener registered for this name.
   */
  dragstart: DragEvent;

  /**
   * The `drop` event supplies a `DragEvent` to a listener registered for this name.
   */
  drop: DragEvent;

  /**
   * The `durationchange` event supplies a `Event` to a listener registered for this name.
   */
  durationchange: Event;

  /**
   * The `emptied` event supplies a `Event` to a listener registered for this name.
   */
  emptied: Event;

  /**
   * The `ended` event supplies a `Event` to a listener registered for this name.
   */
  ended: Event;

  /**
   * The `error` event supplies a `ErrorEvent` to a listener registered for this name.
   */
  error: ErrorEvent;

  /**
   * The `focus` event supplies a `FocusEvent` to a listener registered for this name.
   */
  focus: FocusEvent;

  /**
   * The `focusin` event supplies a `FocusEvent` to a listener registered for this name.
   */
  focusin: FocusEvent;

  /**
   * The `focusout` event supplies a `FocusEvent` to a listener registered for this name.
   */
  focusout: FocusEvent;

  /**
   * The `formdata` event supplies a `FormDataEvent` to a listener registered for this name.
   */
  formdata: FormDataEvent;

  /**
   * The `gotpointercapture` event supplies a `PointerEvent` to a listener registered for this name.
   */
  gotpointercapture: PointerEvent;

  /**
   * The `input` event supplies a `InputEvent` to a listener registered for this name.
   */
  input: InputEvent;

  /**
   * The `invalid` event supplies a `Event` to a listener registered for this name.
   */
  invalid: Event;

  /**
   * The `keydown` event supplies a `KeyboardEvent` to a listener registered for this name.
   */
  keydown: KeyboardEvent;

  /**
   * The `keypress` event supplies a `KeyboardEvent` to a listener registered for this name.
   */
  keypress: KeyboardEvent;

  /**
   * The `keyup` event supplies a `KeyboardEvent` to a listener registered for this name.
   */
  keyup: KeyboardEvent;

  /**
   * The `load` event supplies a `Event` to a listener registered for this name.
   */
  load: Event;

  /**
   * The `loadeddata` event supplies a `Event` to a listener registered for this name.
   */
  loadeddata: Event;

  /**
   * The `loadedmetadata` event supplies a `Event` to a listener registered for this name.
   */
  loadedmetadata: Event;

  /**
   * The `loadstart` event supplies a `Event` to a listener registered for this name.
   */
  loadstart: Event;

  /**
   * The `lostpointercapture` event supplies a `PointerEvent` to a listener registered for this name.
   */
  lostpointercapture: PointerEvent;

  /**
   * The `mousedown` event supplies a `MouseEvent` to a listener registered for this name.
   */
  mousedown: MouseEvent;

  /**
   * The `mouseenter` event supplies a `MouseEvent` to a listener registered for this name.
   */
  mouseenter: MouseEvent;

  /**
   * The `mouseleave` event supplies a `MouseEvent` to a listener registered for this name.
   */
  mouseleave: MouseEvent;

  /**
   * The `mousemove` event supplies a `MouseEvent` to a listener registered for this name.
   */
  mousemove: MouseEvent;

  /**
   * The `mouseout` event supplies a `MouseEvent` to a listener registered for this name.
   */
  mouseout: MouseEvent;

  /**
   * The `mouseover` event supplies a `MouseEvent` to a listener registered for this name.
   */
  mouseover: MouseEvent;

  /**
   * The `mouseup` event supplies a `MouseEvent` to a listener registered for this name.
   */
  mouseup: MouseEvent;

  /**
   * The `paste` event supplies a `ClipboardEvent` to a listener registered for this name.
   */
  paste: ClipboardEvent;

  /**
   * The `pause` event supplies a `Event` to a listener registered for this name.
   */
  pause: Event;

  /**
   * The `play` event supplies a `Event` to a listener registered for this name.
   */
  play: Event;

  /**
   * The `playing` event supplies a `Event` to a listener registered for this name.
   */
  playing: Event;

  /**
   * The `pointercancel` event supplies a `PointerEvent` to a listener registered for this name.
   */
  pointercancel: PointerEvent;

  /**
   * The `pointerdown` event supplies a `PointerEvent` to a listener registered for this name.
   */
  pointerdown: PointerEvent;

  /**
   * The `pointerenter` event supplies a `PointerEvent` to a listener registered for this name.
   */
  pointerenter: PointerEvent;

  /**
   * The `pointerleave` event supplies a `PointerEvent` to a listener registered for this name.
   */
  pointerleave: PointerEvent;

  /**
   * The `pointermove` event supplies a `PointerEvent` to a listener registered for this name.
   */
  pointermove: PointerEvent;

  /**
   * The `pointerout` event supplies a `PointerEvent` to a listener registered for this name.
   */
  pointerout: PointerEvent;

  /**
   * The `pointerover` event supplies a `PointerEvent` to a listener registered for this name.
   */
  pointerover: PointerEvent;

  /**
   * The `pointerrawupdate` event supplies a `Event` to a listener registered for this name.
   */
  pointerrawupdate: Event;

  /**
   * The `pointerup` event supplies a `PointerEvent` to a listener registered for this name.
   */
  pointerup: PointerEvent;

  /**
   * The `progress` event supplies a `ProgressEvent` to a listener registered for this name.
   */
  progress: ProgressEvent;

  /**
   * The `ratechange` event supplies a `Event` to a listener registered for this name.
   */
  ratechange: Event;

  /**
   * The `reset` event supplies a `Event` to a listener registered for this name.
   */
  reset: Event;

  /**
   * The `resize` event supplies a `UIEvent` to a listener registered for this name.
   */
  resize: UIEvent;

  /**
   * The `scroll` event supplies a `Event` to a listener registered for this name.
   */
  scroll: Event;

  /**
   * The `scrollend` event supplies a `Event` to a listener registered for this name.
   */
  scrollend: Event;

  /**
   * The `securitypolicyviolation` event supplies a `SecurityPolicyViolationEvent` to a listener registered for this name.
   */
  securitypolicyviolation: SecurityPolicyViolationEvent;

  /**
   * The `seeked` event supplies a `Event` to a listener registered for this name.
   */
  seeked: Event;

  /**
   * The `seeking` event supplies a `Event` to a listener registered for this name.
   */
  seeking: Event;

  /**
   * The `select` event supplies a `Event` to a listener registered for this name.
   */
  select: Event;

  /**
   * The `selectionchange` event supplies a `Event` to a listener registered for this name.
   */
  selectionchange: Event;

  /**
   * The `selectstart` event supplies a `Event` to a listener registered for this name.
   */
  selectstart: Event;

  /**
   * The `slotchange` event supplies a `Event` to a listener registered for this name.
   */
  slotchange: Event;

  /**
   * The `stalled` event supplies a `Event` to a listener registered for this name.
   */
  stalled: Event;

  /**
   * The `submit` event supplies a `SubmitEvent` to a listener registered for this name.
   */
  submit: SubmitEvent;

  /**
   * The `suspend` event supplies a `Event` to a listener registered for this name.
   */
  suspend: Event;

  /**
   * The `timeupdate` event supplies a `Event` to a listener registered for this name.
   */
  timeupdate: Event;

  /**
   * The `toggle` event supplies a `ToggleEvent` to a listener registered for this name.
   */
  toggle: ToggleEvent;

  /**
   * The `touchcancel` event supplies a `TouchEvent` to a listener registered for this name.
   */
  touchcancel: TouchEvent;

  /**
   * The `touchend` event supplies a `TouchEvent` to a listener registered for this name.
   */
  touchend: TouchEvent;

  /**
   * The `touchmove` event supplies a `TouchEvent` to a listener registered for this name.
   */
  touchmove: TouchEvent;

  /**
   * The `touchstart` event supplies a `TouchEvent` to a listener registered for this name.
   */
  touchstart: TouchEvent;

  /**
   * The `transitioncancel` event supplies a `TransitionEvent` to a listener registered for this name.
   */
  transitioncancel: TransitionEvent;

  /**
   * The `transitionend` event supplies a `TransitionEvent` to a listener registered for this name.
   */
  transitionend: TransitionEvent;

  /**
   * The `transitionrun` event supplies a `TransitionEvent` to a listener registered for this name.
   */
  transitionrun: TransitionEvent;

  /**
   * The `transitionstart` event supplies a `TransitionEvent` to a listener registered for this name.
   */
  transitionstart: TransitionEvent;

  /**
   * The `volumechange` event supplies a `Event` to a listener registered for this name.
   */
  volumechange: Event;

  /**
   * The `waiting` event supplies a `Event` to a listener registered for this name.
   */
  waiting: Event;

  /**
   * The `webkitanimationend` event supplies a `Event` to a listener registered for this name.
   */
  webkitanimationend: Event;

  /**
   * The `webkitanimationiteration` event supplies a `Event` to a listener registered for this name.
   */
  webkitanimationiteration: Event;

  /**
   * The `webkitanimationstart` event supplies a `Event` to a listener registered for this name.
   */
  webkitanimationstart: Event;

  /**
   * The `webkittransitionend` event supplies a `Event` to a listener registered for this name.
   */
  webkittransitionend: Event;

  /**
   * The `wheel` event supplies a `WheelEvent` to a listener registered for this name.
   */
  wheel: WheelEvent;
}
