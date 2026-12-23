/**
 * Options for media key system. Pass to `navigator.requestMediaKeySystemAccess()`. Supported fields include `audioCapabilities`, `distinctiveIdentifier`, `initDataTypes` and `label`.
 */
declare class MediaKeySystemConfiguration {

  /**
   * An array of supported audio capabilities.
   */
  audioCapabilities: MediaKeySystemMediaCapability[];

  /**
   * A string indicating whether the implementation may use "distinctive identifiers" (or distinctive permanent identifiers) for any operations associated with any object created from this configuration.
   */
  distinctiveIdentifier: MediaKeysRequirement;

  /**
   * An array of strings that indicate the data type names for the supported initialization data formats (defaults to an empty array).
   */
  initDataTypes: string[];

  /**
   * An optional label for the configuration, which defaults to `""`.
   */
  label: string;

  /**
   * A string indicating whether the returned object must be able to persist session data or any other type of state.
   */
  persistentState: MediaKeysRequirement;

  /**
   * An array of strings indicating the session types that must be supported.
   */
  sessionTypes: string[];

  /**
   * An array of supported video capabilities.
   */
  videoCapabilities: MediaKeySystemMediaCapability[];
}
