/**
 * The **`MediaMetadata`** interface of the Media Session API allows a web page to provide rich media metadata for display in a platform UI.
 */
declare class MediaMetadata {

  /**
   * The **`album`** property of the MediaMetadata interface returns or sets the name of the album or collection containing the media to be played.
   */
  album: string;

  /**
   * The **`artist`** property of the MediaMetadata interface returns or sets the name of the artist, group, creator, etc., of the media to be played.
   */
  artist: string;

  /**
   * The **`artwork`** property of the MediaMetadata interface returns or sets an array of objects representing images associated with playing media.
   */
  artwork: ReadonlyArray<MediaImage>;

  /**
   * The **`title`** property of the MediaMetadata interface returns or sets the title of the media to be played.
   */
  title: string;

  /**
   * Prototype shared by instances of `MediaMetadata`. Use it to inspect the instance API.
   */
  static prototype: MediaMetadata;

  /**
   * Construct an instance with `new MediaMetadata(init)`.
   *
   * The **`MediaMetadata`** interface of the Media Session API allows a web page to provide rich media metadata for display in a platform UI.
   */
  constructor(init?: MediaMetadataInit);
}
