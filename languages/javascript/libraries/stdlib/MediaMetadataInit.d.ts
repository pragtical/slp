/**
 * Pass an options object to `new MediaMetadata()`. Supported fields include `album`, `artist`, `artwork` and `title`.
 */
declare class MediaMetadataInit {

  /**
   * The name of the album, or collection, containing the media to be played. It defaults to the empty string (`""`).
   */
  album: string;

  /**
   * The name of the artist, group, or creator, of the media to be played. It defaults to the empty string (`""`).
   */
  artist: string;

  /**
   * An `Array` of `artwork` objects (see above) representing images associated with the chapter. If omitted, `artwork` defaults to an empty array.
   */
  artwork: MediaImage[];

  /**
   * The title of the media to be played. It defaults to the empty string (`""`).
   */
  title: string;
}
