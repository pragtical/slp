/**
 * Global event handlers interface. Members include `onabort`, `onanimationcancel`, `onanimationend` and `onanimationiteration`.
 */
declare class GlobalEventHandlers {

  /**
   * Assign a callback for the `abort` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/abort_event)
   */
  onabort: ((this: GlobalEventHandlers, ev: UIEvent) => any) | null;

  /**
   * Assign a callback for the `animationcancel` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/animationcancel_event)
   */
  onanimationcancel: ((this: GlobalEventHandlers, ev: AnimationEvent) => any) | null;

  /**
   * Assign a callback for the `animationend` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/animationend_event)
   */
  onanimationend: ((this: GlobalEventHandlers, ev: AnimationEvent) => any) | null;

  /**
   * Assign a callback for the `animationiteration` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/animationiteration_event)
   */
  onanimationiteration: ((this: GlobalEventHandlers, ev: AnimationEvent) => any) | null;

  /**
   * Assign a callback for the `animationstart` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/animationstart_event)
   */
  onanimationstart: ((this: GlobalEventHandlers, ev: AnimationEvent) => any) | null;

  /**
   * Assign a callback for the `auxclick` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/auxclick_event)
   */
  onauxclick: ((this: GlobalEventHandlers, ev: PointerEvent) => any) | null;

  /**
   * Assign a callback for the `beforeinput` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/beforeinput_event)
   */
  onbeforeinput: ((this: GlobalEventHandlers, ev: InputEvent) => any) | null;

  /**
   * Assign a callback for the `beforematch` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/beforematch_event)
   */
  onbeforematch: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `beforetoggle` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/beforetoggle_event)
   */
  onbeforetoggle: ((this: GlobalEventHandlers, ev: ToggleEvent) => any) | null;

  /**
   * Assign a callback for the `blur` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/blur_event)
   */
  onblur: ((this: GlobalEventHandlers, ev: FocusEvent) => any) | null;

  /**
   * Assign a callback for the `cancel` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLDialogElement/cancel_event)
   */
  oncancel: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `canplay` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/canplay_event)
   */
  oncanplay: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `canplaythrough` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/canplaythrough_event)
   */
  oncanplaythrough: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `change` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/change_event)
   */
  onchange: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `click` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/click_event)
   */
  onclick: ((this: GlobalEventHandlers, ev: PointerEvent) => any) | null;

  /**
   * Assign a callback for the `close` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLDialogElement/close_event)
   */
  onclose: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `command` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/command_event)
   */
  oncommand: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `contextlost` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLCanvasElement/contextlost_event)
   */
  oncontextlost: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `contextmenu` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/contextmenu_event)
   */
  oncontextmenu: ((this: GlobalEventHandlers, ev: PointerEvent) => any) | null;

  /**
   * Assign a callback for the `contextrestored` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLCanvasElement/contextrestored_event)
   */
  oncontextrestored: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `copy` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/copy_event)
   */
  oncopy: ((this: GlobalEventHandlers, ev: ClipboardEvent) => any) | null;

  /**
   * Assign a callback for the `cuechange` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLTrackElement/cuechange_event)
   */
  oncuechange: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `cut` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/cut_event)
   */
  oncut: ((this: GlobalEventHandlers, ev: ClipboardEvent) => any) | null;

  /**
   * Assign a callback for the `dblclick` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/dblclick_event)
   */
  ondblclick: ((this: GlobalEventHandlers, ev: MouseEvent) => any) | null;

  /**
   * Assign a callback for the `drag` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/drag_event)
   */
  ondrag: ((this: GlobalEventHandlers, ev: DragEvent) => any) | null;

  /**
   * Assign a callback for the `dragend` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/dragend_event)
   */
  ondragend: ((this: GlobalEventHandlers, ev: DragEvent) => any) | null;

  /**
   * Assign a callback for the `dragenter` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/dragenter_event)
   */
  ondragenter: ((this: GlobalEventHandlers, ev: DragEvent) => any) | null;

  /**
   * Assign a callback for the `dragleave` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/dragleave_event)
   */
  ondragleave: ((this: GlobalEventHandlers, ev: DragEvent) => any) | null;

  /**
   * Assign a callback for the `dragover` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/dragover_event)
   */
  ondragover: ((this: GlobalEventHandlers, ev: DragEvent) => any) | null;

  /**
   * Assign a callback for the `dragstart` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/dragstart_event)
   */
  ondragstart: ((this: GlobalEventHandlers, ev: DragEvent) => any) | null;

  /**
   * Assign a callback for the `drop` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/drop_event)
   */
  ondrop: ((this: GlobalEventHandlers, ev: DragEvent) => any) | null;

  /**
   * Assign a callback for the `durationchange` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/durationchange_event)
   */
  ondurationchange: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `emptied` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/emptied_event)
   */
  onemptied: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `ended` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/ended_event)
   */
  onended: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * The `error` event is fired on an element when a resource failed to load, or can't be used. For example, if a script has an execution error or an image can't be found or is invalid.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/error_event)
   */
  onerror: OnErrorEventHandler;

  /**
   * Assign a callback for the `focus` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/focus_event)
   */
  onfocus: ((this: GlobalEventHandlers, ev: FocusEvent) => any) | null;

  /**
   * Assign a callback for the `formdata` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLFormElement/formdata_event)
   */
  onformdata: ((this: GlobalEventHandlers, ev: FormDataEvent) => any) | null;

  /**
   * Assign a callback for the `gotpointercapture` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/gotpointercapture_event)
   */
  ongotpointercapture: ((this: GlobalEventHandlers, ev: PointerEvent) => any) | null;

  /**
   * Assign a callback for the `input` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/input_event)
   */
  oninput: ((this: GlobalEventHandlers, ev: InputEvent) => any) | null;

  /**
   * Assign a callback for the `invalid` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLInputElement/invalid_event)
   */
  oninvalid: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `keydown` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/keydown_event)
   */
  onkeydown: ((this: GlobalEventHandlers, ev: KeyboardEvent) => any) | null;

  /**
   * Assign a callback for the `keypress` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   */
  onkeypress: ((this: GlobalEventHandlers, ev: KeyboardEvent) => any) | null;

  /**
   * Assign a callback for the `keyup` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/keyup_event)
   */
  onkeyup: ((this: GlobalEventHandlers, ev: KeyboardEvent) => any) | null;

  /**
   * Assign a callback for the `load` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/load_event)
   */
  onload: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `loadeddata` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/loadeddata_event)
   */
  onloadeddata: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `loadedmetadata` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/loadedmetadata_event)
   */
  onloadedmetadata: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `loadstart` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/loadstart_event)
   */
  onloadstart: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `lostpointercapture` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/lostpointercapture_event)
   */
  onlostpointercapture: ((this: GlobalEventHandlers, ev: PointerEvent) => any) | null;

  /**
   * Assign a callback for the `mousedown` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/mousedown_event)
   */
  onmousedown: ((this: GlobalEventHandlers, ev: MouseEvent) => any) | null;

  /**
   * Assign a callback for the `mouseenter` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/mouseenter_event)
   */
  onmouseenter: ((this: GlobalEventHandlers, ev: MouseEvent) => any) | null;

  /**
   * Assign a callback for the `mouseleave` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/mouseleave_event)
   */
  onmouseleave: ((this: GlobalEventHandlers, ev: MouseEvent) => any) | null;

  /**
   * Assign a callback for the `mousemove` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/mousemove_event)
   */
  onmousemove: ((this: GlobalEventHandlers, ev: MouseEvent) => any) | null;

  /**
   * Assign a callback for the `mouseout` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/mouseout_event)
   */
  onmouseout: ((this: GlobalEventHandlers, ev: MouseEvent) => any) | null;

  /**
   * Assign a callback for the `mouseover` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/mouseover_event)
   */
  onmouseover: ((this: GlobalEventHandlers, ev: MouseEvent) => any) | null;

  /**
   * Assign a callback for the `mouseup` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/mouseup_event)
   */
  onmouseup: ((this: GlobalEventHandlers, ev: MouseEvent) => any) | null;

  /**
   * Assign a callback for the `paste` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/paste_event)
   */
  onpaste: ((this: GlobalEventHandlers, ev: ClipboardEvent) => any) | null;

  /**
   * Assign a callback for the `pause` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/pause_event)
   */
  onpause: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `play` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/play_event)
   */
  onplay: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `playing` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/playing_event)
   */
  onplaying: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `pointercancel` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/pointercancel_event)
   */
  onpointercancel: ((this: GlobalEventHandlers, ev: PointerEvent) => any) | null;

  /**
   * Assign a callback for the `pointerdown` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/pointerdown_event)
   */
  onpointerdown: ((this: GlobalEventHandlers, ev: PointerEvent) => any) | null;

  /**
   * Assign a callback for the `pointerenter` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/pointerenter_event)
   */
  onpointerenter: ((this: GlobalEventHandlers, ev: PointerEvent) => any) | null;

  /**
   * Assign a callback for the `pointerleave` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/pointerleave_event)
   */
  onpointerleave: ((this: GlobalEventHandlers, ev: PointerEvent) => any) | null;

  /**
   * Assign a callback for the `pointermove` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/pointermove_event)
   */
  onpointermove: ((this: GlobalEventHandlers, ev: PointerEvent) => any) | null;

  /**
   * Assign a callback for the `pointerout` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/pointerout_event)
   */
  onpointerout: ((this: GlobalEventHandlers, ev: PointerEvent) => any) | null;

  /**
   * Assign a callback for the `pointerover` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/pointerover_event)
   */
  onpointerover: ((this: GlobalEventHandlers, ev: PointerEvent) => any) | null;

  /**
   * Available only in secure contexts.
   */
  onpointerrawupdate: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `pointerup` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/pointerup_event)
   */
  onpointerup: ((this: GlobalEventHandlers, ev: PointerEvent) => any) | null;

  /**
   * Assign a callback for the `progress` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/progress_event)
   */
  onprogress: ((this: GlobalEventHandlers, ev: ProgressEvent) => any) | null;

  /**
   * Assign a callback for the `ratechange` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/ratechange_event)
   */
  onratechange: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `reset` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLFormElement/reset_event)
   */
  onreset: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `resize` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLVideoElement/resize_event)
   */
  onresize: ((this: GlobalEventHandlers, ev: UIEvent) => any) | null;

  /**
   * Assign a callback for the `scroll` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Document/scroll_event)
   */
  onscroll: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `scrollend` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Document/scrollend_event)
   */
  onscrollend: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `securitypolicyviolation` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Document/securitypolicyviolation_event)
   */
  onsecuritypolicyviolation: ((this: GlobalEventHandlers, ev: SecurityPolicyViolationEvent) => any) | null;

  /**
   * Assign a callback for the `seeked` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/seeked_event)
   */
  onseeked: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `seeking` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/seeking_event)
   */
  onseeking: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `select` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLInputElement/select_event)
   */
  onselect: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `selectionchange` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Document/selectionchange_event)
   */
  onselectionchange: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `selectstart` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Node/selectstart_event)
   */
  onselectstart: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `slotchange` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLSlotElement/slotchange_event)
   */
  onslotchange: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `stalled` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/stalled_event)
   */
  onstalled: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `submit` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLFormElement/submit_event)
   */
  onsubmit: ((this: GlobalEventHandlers, ev: SubmitEvent) => any) | null;

  /**
   * Assign a callback for the `suspend` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/suspend_event)
   */
  onsuspend: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `timeupdate` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/timeupdate_event)
   */
  ontimeupdate: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `toggle` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/toggle_event)
   */
  ontoggle: ((this: GlobalEventHandlers, ev: ToggleEvent) => any) | null;

  /**
   * Assign a callback for the `touchcancel` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/touchcancel_event)
   */
  ontouchcancel: ((this: GlobalEventHandlers, ev: TouchEvent) => any) | null | undefined;

  /**
   * Assign a callback for the `touchend` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/touchend_event)
   */
  ontouchend: ((this: GlobalEventHandlers, ev: TouchEvent) => any) | null | undefined;

  /**
   * Assign a callback for the `touchmove` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/touchmove_event)
   */
  ontouchmove: ((this: GlobalEventHandlers, ev: TouchEvent) => any) | null | undefined;

  /**
   * Assign a callback for the `touchstart` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/touchstart_event)
   */
  ontouchstart: ((this: GlobalEventHandlers, ev: TouchEvent) => any) | null | undefined;

  /**
   * Assign a callback for the `transitioncancel` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/transitioncancel_event)
   */
  ontransitioncancel: ((this: GlobalEventHandlers, ev: TransitionEvent) => any) | null;

  /**
   * Assign a callback for the `transitionend` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/transitionend_event)
   */
  ontransitionend: ((this: GlobalEventHandlers, ev: TransitionEvent) => any) | null;

  /**
   * Assign a callback for the `transitionrun` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/transitionrun_event)
   */
  ontransitionrun: ((this: GlobalEventHandlers, ev: TransitionEvent) => any) | null;

  /**
   * Assign a callback for the `transitionstart` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/transitionstart_event)
   */
  ontransitionstart: ((this: GlobalEventHandlers, ev: TransitionEvent) => any) | null;

  /**
   * Assign a callback for the `volumechange` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/volumechange_event)
   */
  onvolumechange: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `waiting` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/waiting_event)
   */
  onwaiting: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `webkitanimationend` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   */
  onwebkitanimationend: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `webkitanimationiteration` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   */
  onwebkitanimationiteration: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `webkitanimationstart` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   */
  onwebkitanimationstart: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `webkittransitionend` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   */
  onwebkittransitionend: ((this: GlobalEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `wheel` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/wheel_event)
   */
  onwheel: ((this: GlobalEventHandlers, ev: WheelEvent) => any) | null;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: GlobalEventHandlers, ev: GlobalEventHandlersEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: GlobalEventHandlers, ev: GlobalEventHandlersEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;
}
