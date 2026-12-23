/**
 * Script processor node event map interface. Pass to `ScriptProcessorNode.addEventListener()` and `ScriptProcessorNode.removeEventListener()`.
 */
declare class ScriptProcessorNodeEventMap {

  /**
   * The `audioprocess` event supplies a `AudioProcessingEvent` to a listener registered for this name.
   */
  audioprocess: AudioProcessingEvent;
}
