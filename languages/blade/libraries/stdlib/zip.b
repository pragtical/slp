import zip

/**
 * The maximum size of a single file in a zip archive when zip64 is not used
 * @type number
 */
var ZIP_FILE_MAX

/**
 * The maximum number of files in a zip archive when zip64 is not used
 * @type number
 */
var ZIP_FILE_COUNT_LIMIT

/**
 * The maximum size of a zip archive when zip64 is not used
 * @type number
 */
var ZIP_MAX

/**
 * The default zip file extension
 * @type string
 */
var ZIP_EXT

/**
 * Compression method that indicates no compression
 * @type number
 */
var ZIP_STORED

/**
 * Compression method that indicates zlib Deflate compression
 * @type number
 */
var ZIP_DEFLATE

/**
 * ZipItem represents a single file or directory in a zip archive.
 */
class ZipItem {

  /**
   * Name of the file or directory
   * @type string
   */
  var name

  /**
   * The directory in which the file or subdirectory belongs
   * @type string
   */
  var directory

  /**
   * The compression method for this file
   * @type string
   */
  var compression_method

  /**
   * The crc32 checksum for the file
   * @type string
   */
  var crc

  /**
   * The last modified date for the file
   * @type Date
   */
  var last_modified

  /**
   * The size of the file as compressed in the archive. You should note
   * that this value is not often dependable
   * @type number
   */
  var compressed_size

  /**
   * The size of the file when extracted from the archive
   * @type number
   */
  var uncompressed_size

  /**
   * If this file is encrypted or not.
   * @type bool
   */
  var is_encrypted

  /**
   * The file permission
   * @type number
   */
  var permission

  /**
   * Error encountered when attempting to read/extract the file
   * @type string
   */
  var error

  /**
   * The decompressed value of the zip item
   * @type bytes
   */
  var data

  /**
   * Creates a new ZipItem from a dictionary.
   * The dictionary should contain the following keys:
   * - `name`: string
   * - `dir`: string &mdash; optional
   * - `compress_method`: number
   * - `crc`: number
   * - `filemtime`: number
   * - `size_compressed`: number
   * - `size_uncompressed`: number
   * - `encrypted`: boolean
   * - `error`: string &mdash; optional
   * - `data`: bytes
   * - `permission`: number
   *
   * @param dictionary dict
   * @returns ZipItem
   */
  static from_dict(dict) {}

  /**
   * Exports the ZipItem to file. If base_dir is given, the file will be
   * exported into the base_dir and all ZipItem directories will be created
   * inside of base_dir to reflect the ZipItem's original structure.
   *
   * This function returns `true` if the operation succeeds or `false` otherwise.
   *
   * @param string? base_dir: Default value is `os.cwd()`.
   * @returns bool
   */
  export(base_dir) {}

}

/**
 * ZipFile represents an instance of zip file.
 */
class ZipFile {

  /**
   * The name of the zip file
   * @type string
   */
  var name

  /**
   * The last modified date for the zip file
   * @type Date
   */
  var last_modified

  /**
   * The time when the zip file was created
   * @type Date
   */
  var time_created

  /**
   * The size of the zip file
   * @type number
   */
  var size

  /**
   * The file handle for this zip file
   * @type file
   */
  var handle

  /**
   * A list of the ZipItems in the zip file
   * @type List<ZipItem>
   */
  var files

  /**
   * Exports the all files in the ZipFile to files on the machine. If base_dir is given,
   * the files will be exported into the base_dir and all directories will be
   * created inside of base_dir as is to reflect the ZipFile's original structure.
   *
   * This function returns `true` if the operation succeeds or `false` otherwise.
   *
   * @param string? base_dir: Default value is `os.cwd()`.
   * @returns bool
   */
  export(base_dir) {}

}

/**
 * ZipArchive provides a class for zip archive creation,
 * manipulation and extraction.
 */
class ZipArchive {

  /**
   * Import `zip` and use `instance.ZipArchive(path, compression_method, use_zip_64)`.
   * @param string path
   * @param number? compression_method: Default value is `ZIP_DEFLATE`
   * @param bool? use_zip_64: Default value is `false`.
   * @constructor
   */
  ZipArchive(path, compression_method, use_zip_64) {}

  /**
   * Adds a directory to the zip with the given name.
   *
   * @param string name
   * @returns bool
   */
  create_dir(name) {}

  /**
   * Adds a file to the path specified with the contents given data.
   *
   * @param string path
   * @param bytes|string data
   * @returns bool
   */
  create_file(path, data, stat) {}

  /**
   * Adds an existing file to the archive. If destination is given, the
   * file will be written to the destination path in the archive.
   *
   * @param string path
   * @param string? destination
   * @returns bool
   */
  add_file(path, destination) {}

  /**
   * Adds the specified `directory` recursively to the archive and set's it path in the archive to `dir`.
   *
   * - If `file_blacklist` is not empty, this function will ignore every file with a matching path.
   * - If `ext_blacklist` is not empty, this function will ignore every file with a matching.
   *
   * @param string directory
   * @param list file_blacklist: Default value is `[]`
   * @param list ext_blacklist: Default value is `[]`
   * @returns bool
   */
  add_directory(directory, file_blacklist, ext_blacklist) {}

  /**
   * Reads the zip file in the specified path and returns a list of
   * ZipFile describing it's contents.
   *
   * @param string path
   * @returns ZipFile
   */
  read() {}

  /**
   * Saves the current Zip archive to file.
   *
   * @param string filename
   * @returns bool
   */
  save() {}

}

/**
 * Extracts the zip archive at the _file_ path to the given _destination_ directory.
 * If _destination_ is not given, the file will be extracted into the current working
 * directory.
 *
 * This function returns `true` if the extraction was successful and `false` otherwise.
 *
 * > **NOTE:**
 * > Set `is_zip64` to true if the size of the zip file exceeds `ZIP_MAX`.
 *
 * @param string file
 * @param string? destination: Default value is `os.cwd()`.
 * @param bool? is_zip64: Default value is `false`.
 * @returns bool
 */
def extract(file, destination, is_zip64) {}

/**
 * Compresses the given path (file or directory) into the destination zip archive.
 * @raises  Exception if file could not be written of zip max size exceeded.
 *
 * > When an exception is thrown because max size was exceeded, some files could
 * > have already been compressed. In this case, the zip archive will should still
 * > be usable but not all desired files will be contained in it.
 *
 * > **NOTE:**
 * > Set `use_zip64` to true when compressing files exceeding `ZIP_FILE_MAX` or
 * > `ZIP_FILE_COUNT_LIMIT`
 *
 * @param string file
 * @param string? destination: Default value is `os.cwd()`.
 * @param number? compression_method: Default value is `ZIP_DEFLATE`
 * @param bool? is_zip64: Default value is `false`.
 * @returns bool
 */
def compress(path, destination, compression_method, use_zip64) {}
