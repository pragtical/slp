/**
 * The **`Animation`** interface of the Web Animations API represents a single animation player and provides playback controls and a timeline for an animation node or source.
 */
declare class Animation extends EventTarget {

  /**
   * The **`Animation.currentTime`** property of the Web Animations API returns and sets the current time value of the animation in milliseconds, whether running or paused.
   */
  currentTime: CSSNumberish | null;

  /**
   * The **`Animation.effect`** property of the Web Animations API gets and sets the target effect of an animation. The target effect may be either an effect object of a type based on AnimationEffect, such as KeyframeEffect, or null.
   */
  effect: AnimationEffect | null;

  /**
   * The **`Animation.finished`** read-only property of the Web Animations API returns a Promise which resolves once the animation has finished playing.
   */
  finished: Promise<Animation>;

  /**
   * The **`Animation.id`** property of the Web Animations API returns or sets a string used to identify the animation.
   */
  id: string;

  /**
   * Assign a callback for the `cancel` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Animation/cancel_event)
   */
  oncancel: ((this: Animation, ev: AnimationPlaybackEvent) => any) | null;

  /**
   * Assign a callback for the `finish` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Animation/finish_event)
   */
  onfinish: ((this: Animation, ev: AnimationPlaybackEvent) => any) | null;

  /**
   * Assign a callback for the `remove` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Animation/remove_event)
   */
  onremove: ((this: Animation, ev: AnimationPlaybackEvent) => any) | null;

  /**
   * The **`overallProgress`** read-only property of the Animation interface returns a number between 0 and 1 indicating the animation's overall progress towards its finished state. This is the overall progress across all of the animation's iterations, not each individual iteration.
   */
  overallProgress: number | null;

  /**
   * The read-only **`Animation.pending`** property of the Web Animations API indicates whether the animation is currently waiting for an asynchronous operation such as initiating playback or pausing a running animation.
   */
  pending: boolean;

  /**
   * The read-only **`Animation.playState`** property of the Web Animations API returns an enumerated value describing the playback state of an animation.
   */
  playState: AnimationPlayState;

  /**
   * The **`Animation.playbackRate`** property of the Web Animations API returns or sets the playback rate of the animation.
   */
  playbackRate: number;

  /**
   * The read-only **`Animation.ready`** property of the Web Animations API returns a Promise which resolves when the animation is ready to play. A new promise is created every time the animation enters the "pending" play state as well as when the animation is canceled, since in both of those scenarios, the animation is ready to be started again.
   */
  ready: Promise<Animation>;

  /**
   * The read-only **`Animation.replaceState`** property of the Web Animations API indicates whether the animation has been removed by the browser automatically after being replaced by another animation.
   */
  replaceState: AnimationReplaceState;

  /**
   * The **`Animation.startTime`** property of the Animation interface is a double-precision floating-point value which indicates the scheduled time when an animation's playback should begin.
   */
  startTime: CSSNumberish | null;

  /**
   * The **`Animation.timeline`** property of the Animation interface returns or sets the timeline associated with this animation. A timeline is a source of time values for synchronization purposes, and is an AnimationTimeline-based object. By default, the animation's timeline and the Document's timeline are the same.
   */
  timeline: AnimationTimeline | null;

  /**
   * The Web Animations API's **`cancel()`** method of the Animation interface clears all KeyframeEffects caused by this animation and aborts its playback.
   */
  cancel(): void;

  /**
   * The **`commitStyles()`** method of the Web Animations API's Animation interface writes the computed values of the animation's current styles into its target element's style attribute.
   */
  commitStyles(): void;

  /**
   * The **`finish()`** method of the Web Animations API's Animation Interface sets the current playback time to the end of the animation corresponding to the current playback direction.
   */
  finish(): void;

  /**
   * The **`pause()`** method of the Web Animations API's Animation interface suspends playback of the animation.
   */
  pause(): void;

  /**
   * The **`persist()`** method of the Web Animations API's Animation interface explicitly persists an animation, preventing it from being automatically removed when it is replaced by another animation.
   */
  persist(): void;

  /**
   * The **`play()`** method of the Web Animations API's Animation Interface starts or resumes playing of an animation. If the animation is finished, calling play() restarts the animation, playing it from the beginning.
   */
  play(): void;

  /**
   * The **`Animation.reverse()`** method of the Animation Interface reverses the playback direction, meaning the animation ends at its beginning. If called on an unplayed animation, the whole animation is played backwards. If called on a paused animation, the animation will continue in reverse.
   */
  reverse(): void;

  /**
   * The **`updatePlaybackRate()`** method of the Web Animations API's Animation Interface sets the speed of an animation after first synchronizing its playback position.
   */
  updatePlaybackRate(playbackRate: number): void;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: Animation, ev: AnimationEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: Animation, ev: AnimationEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `Animation`. Use it to inspect the instance API.
   */
  static prototype: Animation;

  /**
   * Construct an instance with `new Animation(effect, timeline)`.
   *
   * The **`Animation`** interface of the Web Animations API represents a single animation player and provides playback controls and a timeline for an animation node or source.
   */
  constructor(effect?: AnimationEffect | null, timeline?: AnimationTimeline | null);
}
