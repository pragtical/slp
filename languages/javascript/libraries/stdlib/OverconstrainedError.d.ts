/**
 * The **`OverconstrainedError`** interface of the Media Capture and Streams API indicates that the set of desired capabilities for the current MediaStreamTrack cannot currently be met. When this event is thrown on a MediaStreamTrack, it is muted until either the current constraints can be established or until satisfiable constraints are applied.
 */
declare class OverconstrainedError extends DOMException {

  /**
   * The **`constraint`** read-only property of the OverconstrainedError interface returns the constraint that was supplied in the constructor, meaning the constraint that was not satisfied.
   */
  constraint: string;

  /**
   * Prototype shared by instances of `OverconstrainedError`. Use it to inspect the instance API.
   */
  static prototype: OverconstrainedError;

  /**
   * Construct an instance with `new OverconstrainedError(constraint, message)`.
   *
   * The **`OverconstrainedError`** interface of the Media Capture and Streams API indicates that the set of desired capabilities for the current MediaStreamTrack cannot currently be met. When this event is thrown on a MediaStreamTrack, it is muted until either the current constraints can be established or until satisfiable constraints are applied.
   */
  constructor(constraint: string, message?: string);
}
