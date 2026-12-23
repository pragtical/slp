/**
 * The **`VTTCue`** interface of the WebVTT API represents a cue that can be added to the text track associated with a particular video (or other media).
 */
declare class VTTCue extends TextTrackCue {

  /**
   * The **`align`** property of the VTTCue interface represents the alignment of all of the lines of text in the text box.
   */
  align: AlignSetting;

  /**
   * The **`line`** property of the VTTCue interface represents the cue line of this WebVTT cue.
   */
  line: LineAndPositionSetting;

  /**
   * The **`lineAlign`** property of the VTTCue interface represents the alignment of this VTT cue.
   */
  lineAlign: LineAlignSetting;

  /**
   * The **`position`** property of the VTTCue interface represents the indentation of the cue within the line.
   */
  position: LineAndPositionSetting;

  /**
   * The **`positionAlign`** property of the VTTCue interface is used to determine what VTTCue.position is anchored to.
   */
  positionAlign: PositionAlignSetting;

  /**
   * The **`region`** property of the VTTCue interface returns and sets the VTTRegion that this cue belongs to.
   */
  region: VTTRegion | null;

  /**
   * The **`size`** property of the VTTCue interface represents the size of the cue as a percentage of the video size.
   */
  size: number;

  /**
   * The **`snapToLines`** property of the VTTCue interface is a Boolean indicating if the VTTCue.line property is an integer number of lines, or a percentage of the video size.
   */
  snapToLines: boolean;

  /**
   * The **`text`** property of the VTTCue interface represents the text contents of the cue.
   */
  text: string;

  /**
   * The **`vertical`** property of the VTTCue interface is a string representing the cue's writing direction.
   */
  vertical: DirectionSetting;

  /**
   * The **`getCueAsHTML()`** method of the VTTCue interface returns a DocumentFragment containing the cue content.
   */
  getCueAsHTML(): DocumentFragment;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: VTTCue, ev: TextTrackCueEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: VTTCue, ev: TextTrackCueEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `VTTCue`. Use it to inspect the instance API.
   */
  static prototype: VTTCue;

  /**
   * Construct an instance with `new VTTCue(startTime, endTime, text)`.
   *
   * The **`VTTCue`** interface of the WebVTT API represents a cue that can be added to the text track associated with a particular video (or other media).
   */
  constructor(startTime: number, endTime: number, text: string);
}
