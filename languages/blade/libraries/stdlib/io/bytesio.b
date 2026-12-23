import io.bytesio

/**
 * The BytesIO class implements a bytearray based I/O system
 * that allows you use treat bytearray (bytes) as if they were
 * a file.
 *
 * The class implements the essentials of a file except those
 * that ties it to the operating system filesystem such as
 * symbolic links, chmod and set time.
 *
 * See the tutorial on [working with files](/tutorial/working-with-files)
 * for more information.
 */
class BytesIO {

  /**
   * Returns a new instance of BytesIO
   *
   * @param bytes source
   * @param string mode: The I/O open mode - Default is `r`
   * @constructor
   */
  BytesIO(source, mode) {}

  /**
   * Returns `true` as BytesIO always exist.
   *
   * @returns bool
   */
  exists() {}

  /**
   * Closes the stream to an opened BytesIO. You'll rarely ever
   * need to call this method yourself in most use cases.
   */
  close() {}

  /**
   * Opens the stream to a BytesIO for the operation originally
   * specified on the BytesIO object during creation.
   *
   * You may need to call this method after a call to `read()`
   * if the length isn't specified or `write()` if you wish to
   * read or write again as the BytesIO will already be closed.
   */
  open() {}

  /**
   * Reads the content of an opened BytesIO up to the specified length
   * and returns it as string or bytes if the BytesIO was opened in the
   * binary mode. If the length is not specified, the BytesIO will be
   * read to the end.
   *
   * This method requires that the BytesIO be opened in the read mode
   * (default mode) or a mode that supports reading. If you aren't
   * reading the full length of the BytesIO, you'll need to call the
   * close() method to free the BytesIO for further reading, otherwise,
   * the close() method will be automatically called for you.
   *
   * @param number length: Default = -1
   * @returns bytes
   * @throws Exception
   */
  read(length) {}

  /**
   * Same as `read()`, but doesn't open or close the BytesIO automatically.
   *
   * @param number length: Default = -1
   * @returns bytes
   * @throws Exception
   */
  gets(length) {}

  /**
   * Writes a string or bytes to an opened BytesIO at the current insertion
   * point. When the BytesIO is opened with the a mode enabled, write will
   * always start from the end of the BytesIO.
   *
   * If the seek() method has been previously called, write will begin
   * from the seeked position, otherwise it will start at the beginning
   * of the BytesIO.
   *
   * @param bytes|string
   * @returns number
   */
  write(data) {}

  /**
   * Same as `write()`, but doesn't open or close the BytesIO automatically.
   *
   * @param bytes|string
   * @returns number
   */
  puts(data) {}

  /**
   * Returns the integer file descriptor number that is used by the
   * underlying implementation to request I/O operations from the
   * operating system. This can be very useful for low-level interfaces
   * that uses or act as BytesIO descriptors.
   *
   * @returns number
   */
  number() {}

  /**
   * Always returns `false` as a BytesIO is not a TTY device.
   *
   * @returns bool
   */
  is_tty() {}

  /**
   * Returns `true` if the BytesIO is open for reading or writing and
   * `false` otherwise.
   *
   * @returns bool
   */
  is_open() {}

  /**
   * Returns `true` if the BytesIO is closed for reading or writing and
   * `false` otherwise.
   */
  is_closed() {}

  /**
   * Does nothing for a BytesIO
   */
  flush() {}

  /**
   * Does nothing for BytesIO but simply returns `false` because
   * BytesIO cannot be symbolically linked.
   *
   * @returns bool
   */
  symlink(path) {}

  /**
   * Returns the statistics or details of the BytesIO.
   *
   * See the working with files documentation for more information
   * about the `stats()` method.
   *
   * @returns dict
   */
  stats() {}

  /**
   * Clears the bytearray and closes it for reading or writing.
   *
   * Any further attempt to perform most operations on the BytesIO
   * after calling `delete()` will raise an exception.
   *
   * @returns bool
   */
  delete() {}

  /**
   * Returns `false` because BytesIO cannot be renamed.
   *
   * @returns bool
   */
  rename(new_name) {}

  /**
   * Returns a new BytesIO with the source cloned and opened with
   * the same mode as the current BytesIO.
   *
   * @returns [[io.BytesIO]]
   */
  copy() {}

  /**
   * Returns an empty string because BytesIO do not have any
   * physical path.
   *
   * @returns string
   */
  path() {}

  /**
   * Same as [[io.BytesIO.path()]].
   *
   * @returns string
   */
  abs_path() {}

  /**
   * Truncates the entire BytesIO if length is not given or truncates
   * the BytesIO such that only length number of bytes is left in it.
   *
   * @returns bool
   */
  truncate(length) {}

  /**
   * Returns `false` because BytesIO do not have a permission scheme.
   *
   * @returns bool
   */
  chmod(number) {}

  /**
   * Sets the last access time and last modified time of the BytesIO.
   *
   * @return bool
   */
  set_times(atime, mtime) {}

  /**
   * Sets the position of a BytesIO reader or writer in a BytesIO.
   *
   * The position must be within the range of the BytesIO size. The
   * `seek_type` argument must be on of [[io.SEEK_SET]],
   * [[io.SEEK_CUR]] or [[io.SEEK_END]].
   *
   * @returns bool
   */
  seek(position, seek_type) {}

  /**
   * Returns the current position of the reader/writer in the BytesIO.
   *
   * @return number
   */
  tell() {}

  /**
   * Returns the mode in which the current BytesIO was opened.
   *
   * @return string
   */
  mode() {}

  /**
   * Returns an empty string since BytesIO do not have a name.
   *
   * @returns string
   */
  name() {}

}
