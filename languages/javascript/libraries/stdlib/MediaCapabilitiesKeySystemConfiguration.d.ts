/**
 * Options for media capabilities key system. Include `keySystem`.
 */
declare class MediaCapabilitiesKeySystemConfiguration {

  /**
   * A boolean or a `MediaTrackConstraints` instance; the default value is `false`.
   */
  audio: KeySystemTrackConfiguration;

  /**
   * Indicates whether a persistent distinctive identifier is required.
   */
  distinctiveIdentifier: MediaKeysRequirement;

  /**
   * A string with the type of the initialization data contained in this object
   */
  initDataType: string;

  /**
   * A string identifying the media key system.
   */
  keySystem: string;

  /**
   * Indicates whether the ability to persist state is required.
   */
  persistentState: MediaKeysRequirement;

  /**
   * An array of strings indicating the session types that are supported by the configuration.
   */
  sessionTypes: string[];

  /**
   * A boolean or a `MediaTrackConstraints` instance; the default value is `true`.
   */
  video: KeySystemTrackConfiguration;
}
