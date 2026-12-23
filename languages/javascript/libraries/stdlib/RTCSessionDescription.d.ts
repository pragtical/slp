/**
 * The **`RTCSessionDescription`** interface describes one end of a connection—or potential connection—and how it's configured. Each RTCSessionDescription consists of a description type indicating which part of the offer/answer negotiation process it describes and of the SDP descriptor of the session.
 */
declare class RTCSessionDescription {

  /**
   * The property **`RTCSessionDescription.sdp`** is a read-only string containing the SDP which describes the session.
   */
  sdp: string;

  /**
   * The property **`RTCSessionDescription.type`** is a read-only string value which describes the description's type.
   */
  type: RTCSdpType;

  /**
   * The **`RTCSessionDescription.toJSON()`** method generates a JSON description of the object. Both properties, type and sdp, are contained in the generated JSON.
   */
  toJSON(): RTCSessionDescriptionInit;

  /**
   * Prototype shared by instances of `RTCSessionDescription`. Use it to inspect the instance API.
   */
  static prototype: RTCSessionDescription;

  /**
   * Construct an instance with `new RTCSessionDescription(descriptionInitDict)`.
   *
   * The **`RTCSessionDescription`** interface describes one end of a connection—or potential connection—and how it's configured. Each RTCSessionDescription consists of a description type indicating which part of the offer/answer negotiation process it describes and of the SDP descriptor of the session.
   */
  constructor(descriptionInitDict: RTCSessionDescriptionInit);
}
