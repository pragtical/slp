/**
 * The **`ScriptProcessorNode`** interface allows the generation, processing, or analyzing of audio using JavaScript.
 */
declare class ScriptProcessorNode extends AudioNode {

  /**
   * The **`bufferSize`** property of the ScriptProcessorNode interface returns an integer representing both the input and output buffer size, in sample-frames. Its value can be a power of 2 value in the range 256 – 16384.
   */
  bufferSize: number;

  /**
   * Assign a callback for the `audioprocess` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   */
  onaudioprocess: ((this: ScriptProcessorNode, ev: AudioProcessingEvent) => any) | null;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: ScriptProcessorNode, ev: ScriptProcessorNodeEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: ScriptProcessorNode, ev: ScriptProcessorNodeEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `ScriptProcessorNode`. Use it to inspect the instance API.
   */
  static prototype: ScriptProcessorNode;

  /**
   * Construct an instance with `new ScriptProcessorNode()`.
   *
   * The **`ScriptProcessorNode`** interface allows the generation, processing, or analyzing of audio using JavaScript.
   */
  constructor();
}
