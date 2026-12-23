<?php
// Declaration stubs generated with tools/update_php.php. Do not include.
// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.

/**
 * The Phar class provides a high-level interface to accessing and creating phar archives.
 * @link https://www.php.net/manual/en/class.phar.php
 */
class Phar extends RecursiveDirectoryIterator
{
    /**
     * Phar compression flag for bzip2.
     * @var int
     */
    public const BZ2 = UNKNOWN;

    /**
     * Phar compression flag for testing the compression bits in an entry’s flags.
     * @var int
     */
    public const COMPRESSED = UNKNOWN;

    /**
     * Phar compression flag for gzip.
     * @var int
     */
    public const GZ = UNKNOWN;

    /**
     * Select MD5 for archive signatures with `Phar::setSignatureAlgorithm()`. Check
     * `Phar::getSupportedSignatures()` for availability.
     * @var int
     */
    public const MD5 = UNKNOWN;

    /**
     * Phar compression flag for uncompressed entries.
     * @var int
     */
    public const NONE = UNKNOWN;

    /**
     * Select OPENSSL for archive signatures with `Phar::setSignatureAlgorithm()`. Check
     * `Phar::getSupportedSignatures()` for availability.
     * @var int
     */
    public const OPENSSL = UNKNOWN;

    /**
     * Select OPENSSL SHA256 for archive signatures with `Phar::setSignatureAlgorithm()`.
     * Check `Phar::getSupportedSignatures()` for availability.
     * @var int
     */
    public const OPENSSL_SHA256 = UNKNOWN;

    /**
     * Select OPENSSL SHA512 for archive signatures with `Phar::setSignatureAlgorithm()`.
     * Check `Phar::getSupportedSignatures()` for availability.
     * @var int
     */
    public const OPENSSL_SHA512 = UNKNOWN;

    /**
     * Select the PHAR archive format for an archive conversion.
     * @var int
     */
    public const PHAR = UNKNOWN;

    /**
     * Tell `Phar::webPhar()` to process the entry as PHP code.
     * @var int
     */
    public const PHP = UNKNOWN;

    /**
     * Tell `Phar::webPhar()` to display highlighted PHP source.
     * @var int
     */
    public const PHPS = UNKNOWN;

    /**
     * Select SHA1 for archive signatures with `Phar::setSignatureAlgorithm()`. Check
     * `Phar::getSupportedSignatures()` for availability.
     * @var int
     */
    public const SHA1 = UNKNOWN;

    /**
     * Select SHA256 for archive signatures with `Phar::setSignatureAlgorithm()`. Check
     * `Phar::getSupportedSignatures()` for availability.
     * @var int
     */
    public const SHA256 = UNKNOWN;

    /**
     * Select SHA512 for archive signatures with `Phar::setSignatureAlgorithm()`. Check
     * `Phar::getSupportedSignatures()` for availability.
     * @var int
     */
    public const SHA512 = UNKNOWN;

    /**
     * Select the TAR archive format for an archive conversion.
     * @var int
     */
    public const TAR = UNKNOWN;

    /**
     * Select the ZIP archive format for an archive conversion.
     * @var int
     */
    public const ZIP = UNKNOWN;

    /**
     * Construct a Phar archive object
     * @param string $filename Path to an existing Phar archive or to-be-created archive. The file
     *     name's extension must contain .phar.
     * @param int $flags Flags to pass to parent class `RecursiveDirectoryIterator`.
     * @param ?string $alias Alias with which this Phar archive should be referred to in calls to
     *     stream functionality.
     * @link https://www.php.net/manual/en/phar.construct.php
     */
    public function __construct(string $filename, int $flags = 12288, ?string $alias = NULL) {}

    /**
     * Destructs a Phar archive object
     * @link https://www.php.net/manual/en/phar.destruct.php
     */
    public function __destruct() {}

    /**
     * Add an empty directory to the phar archive
     * @param string $directory The name of the empty directory to create in the phar archive
     * @return void no return value, exception is thrown on failure.
     * @link https://www.php.net/manual/en/phar.addemptydir.php
     */
    public function addEmptyDir(string $directory): void {}

    /**
     * Add a file from the filesystem to the phar archive
     * @param string $filename Full or relative path to a file on disk to be added to the phar
     *     archive.
     * @param ?string $localName Path that the file will be stored in the archive.
     * @return void no return value, exception is thrown on failure.
     * @link https://www.php.net/manual/en/phar.addfile.php
     */
    public function addFile(string $filename, ?string $localName = NULL): void {}

    /**
     * Add a file from a string to the phar archive
     * @param string $localName Path that the file will be stored in the archive.
     * @param string $contents The file contents to store
     * @return void no return value, exception is thrown on failure.
     * @link https://www.php.net/manual/en/phar.addfromstring.php
     */
    public function addFromString(string $localName, string $contents): void {}

    /**
     * Returns the api version
     * @return string The API version string as in `"1.0.0"`.
     * @link https://www.php.net/manual/en/phar.apiversion.php
     */
    public static function apiVersion(): string {}

    /**
     * Construct a phar archive from the files within a directory
     * @param string $directory The full or relative path to the directory that contains all files to
     *     add to the archive.
     * @param string $pattern An optional pcre regular expression that is used to filter the list of
     *     files. Only file paths matching the regular expression will be included in the archive.
     * @return array `Phar::buildFromDirectory` returns an associative array mapping internal path of
     *     file to the full path of the file on the filesystem.
     * @link https://www.php.net/manual/en/phar.buildfromdirectory.php
     */
    public function buildFromDirectory(string $directory, string $pattern = ''): array {}

    /**
     * Construct a phar archive from an iterator
     * @param Traversable $iterator Any iterator that either associatively maps phar file to location
     *     or returns SplFileInfo objects
     * @param ?string $baseDirectory For iterators that return SplFileInfo objects, the portion of
     *     each file's full path to remove when adding to the phar archive
     * @return array `Phar::buildFromIterator` returns an associative array mapping internal path of
     *     file to the full path of the file on the filesystem.
     * @link https://www.php.net/manual/en/phar.buildfromiterator.php
     */
    public function buildFromIterator(Traversable $iterator, ?string $baseDirectory = NULL): array {}

    /**
     * Returns whether phar extension supports compression using either zlib or bzip2
     * @param int $compression Either `Phar::GZ` or `Phar::BZ2` can be used to test whether
     *     compression is possible with a specific compression algorithm (zlib or bzip2).
     * @return bool `true` if compression/decompression is available, `false` if not.
     * @link https://www.php.net/manual/en/phar.cancompress.php
     */
    public static function canCompress(int $compression = 0): bool {}

    /**
     * Returns whether phar extension supports writing and creating phars
     * @return bool `true` if write access is enabled, `false` if it is disabled.
     * @link https://www.php.net/manual/en/phar.canwrite.php
     */
    public static function canWrite(): bool {}

    /**
     * Compresses the entire Phar archive using Gzip or Bzip2 compression
     * @param int $compression Compression must be one of `Phar::GZ`, `Phar::BZ2` to add compression,
     *     or `Phar::NONE` to remove compression.
     * @param ?string $extension By default, the extension is `.phar.gz` or `.phar.bz2` for
     *     compressing phar archives, and `.phar.tar.gz` or `.phar.tar.bz2` for compressing tar archives.
     *     For decompressing, the default file extensions are `.phar` and `.phar.tar`.
     * @return ?Phar Returns a `Phar` object, or `null` on failure.
     * @link https://www.php.net/manual/en/phar.compress.php
     */
    public function compress(int $compression, ?string $extension = NULL): ?Phar {}

    /**
     * Compresses all files in the current Phar archive
     * @param int $compression Compression must be one of `Phar::GZ`, `Phar::BZ2` to add compression,
     *     or `Phar::NONE` to remove compression.
     * @link https://www.php.net/manual/en/phar.compressfiles.php
     */
    public function compressFiles(int $compression): void {}

    /**
     * Convert a phar archive to a non-executable tar or zip file
     * @param ?int $format This should be one of `Phar::TAR` or `Phar::ZIP`. If set to `null`, the
     *     existing file format will be preserved.
     * @param ?int $compression This should be one of `Phar::NONE` for no whole-archive compression,
     *     `Phar::GZ` for zlib-based compression, and `Phar::BZ2` for bzip-based compression.
     * @param ?string $extension This parameter is used to override the default file extension for a
     *     converted archive. Note that `.phar` cannot be used anywhere in the filename for a
     *     non-executable tar or zip archive.
     * @return ?PharData The method returns a `PharData` object on success, or `null` on failure.
     * @link https://www.php.net/manual/en/phar.converttodata.php
     */
    public function convertToData(?int $format = NULL, ?int $compression = NULL, ?string $extension = NULL): ?PharData {}

    /**
     * Convert a phar archive to another executable phar archive file format
     * @param ?int $format This should be one of `Phar::PHAR`, `Phar::TAR`, or `Phar::ZIP`. If set to
     *     `null`, the existing file format will be preserved.
     * @param ?int $compression This should be one of `Phar::NONE` for no whole-archive compression,
     *     `Phar::GZ` for zlib-based compression, and `Phar::BZ2` for bzip-based compression.
     * @param ?string $extension This parameter is used to override the default file extension for a
     *     converted archive. Note that all zip- and tar-based phar archives must contain `.phar` in their
     *     file extension in order to be processed as a phar archive.
     * @return ?Phar The method returns a `Phar` object on success, or `null` on failure.
     * @link https://www.php.net/manual/en/phar.converttoexecutable.php
     */
    public function convertToExecutable(?int $format = NULL, ?int $compression = NULL, ?string $extension = NULL): ?Phar {}

    /**
     * Copy a file internal to the phar archive to another new file within the phar
     * @link https://www.php.net/manual/en/phar.copy.php
     */
    public function copy(string $from, string $to): true {}

    /**
     * Returns the number of entries (files) in the Phar archive
     * @param int $mode `mode` is an integer value specifying the counting mode to be used. By
     *     default, it is set to `COUNT_NORMAL`, which counts only the number of items in the archive that
     *     have not been deleted or hidden. When set to `COUNT_RECURSIVE`, it counts all items in the
     *     archive, including those that have been deleted or hidden.
     * @return int The number of files contained within this phar, or `0` (the number zero) if none.
     * @link https://www.php.net/manual/en/phar.count.php
     */
    public function count(int $mode = COUNT_NORMAL): int {}

    /**
     * Create a phar-file format specific stub
     * @param ?string $index Relative path within the phar archive to run if accessed on the
     *     command-line
     * @param ?string $webIndex Relative path within the phar archive to run if accessed through a web
     *     browser
     * @return string Returns a string containing the contents of a customized bootstrap loader (stub)
     *     that allows the created Phar archive to work with or without the Phar extension enabled.
     * @link https://www.php.net/manual/en/phar.createdefaultstub.php
     */
    public static function createDefaultStub(?string $index = NULL, ?string $webIndex = NULL): string {}

    /**
     * Decompresses the entire Phar archive
     * @param ?string $extension For decompressing, the default file extensions are `.phar` and
     *     `.phar.tar`. Use this parameter to specify another file extension. Be aware that all executable
     *     phar archives must contain `.phar` in their filename.
     * @return ?Phar A `Phar` object is returned on success, and `null` on failure.
     * @link https://www.php.net/manual/en/phar.decompress.php
     */
    public function decompress(?string $extension = NULL): ?Phar {}

    /**
     * Decompresses all files in the current Phar archive
     * @link https://www.php.net/manual/en/phar.decompressfiles.php
     */
    public function decompressFiles(): true {}

    /**
     * Deletes the global metadata of the phar
     * @link https://www.php.net/manual/en/phar.delmetadata.php
     */
    public function delMetadata(): true {}

    /**
     * Delete a file within a phar archive
     * @param string $localName Path within an archive to the file to delete.
     * @link https://www.php.net/manual/en/phar.delete.php
     */
    public function delete(string $localName): true {}

    /**
     * Extract the contents of a phar archive to a directory
     * @param string $directory Path to extract the given `files` to
     * @param array|string|null $files The name of a file or directory to extract, or an array of
     *     files/directories to extract, `null` to skip this param
     * @param bool $overwrite Set to `true` to enable overwriting existing files
     * @return bool returns `true` on success, but it is better to check for thrown exception, and
     *     assume success if none is thrown.
     * @link https://www.php.net/manual/en/phar.extractto.php
     */
    public function extractTo(string $directory, array|string|null $files = NULL, bool $overwrite = false): bool {}

    /**
     * Get the alias for Phar
     * @return ?string Returns the alias or `null` if there's no alias.
     * @link https://www.php.net/manual/en/phar.getalias.php
     */
    public function getAlias(): ?string {}

    /**
     * Returns phar archive meta-data
     * @return mixed Any PHP value that can be serialized and is stored as meta-data for the Phar
     *     archive, or `null` if no meta-data is stored.
     * @link https://www.php.net/manual/en/phar.getmetadata.php
     */
    public function getMetadata(array $unserializeOptions = []): mixed {}

    /**
     * Return whether phar was modified
     * @return bool `true` if the phar has been modified since opened, `false` if not.
     * @link https://www.php.net/manual/en/phar.getmodified.php
     */
    public function getModified(): bool {}

    /**
     * Get the real path to the Phar archive on disk
     * @link https://www.php.net/manual/en/phar.getpath.php
     */
    public function getPath(): string {}

    /**
     * Return MD5/SHA1/SHA256/SHA512/OpenSSL signature of a Phar archive
     * @return array|false Array with the opened archive's signature in `hash` key and `MD5`, `SHA-1`,
     *     `SHA-256`, `SHA-512`, or `OpenSSL` in `hash_type`. This signature is a hash calculated on the
     *     entire phar's contents, and may be used to verify the integrity of the archive.
     * @link https://www.php.net/manual/en/phar.getsignature.php
     */
    public function getSignature(): array|false {}

    /**
     * Return the PHP loader or bootstrap stub of a Phar archive
     * @return string Returns a string containing the contents of the bootstrap loader (stub) of the
     *     current Phar archive.
     * @link https://www.php.net/manual/en/phar.getstub.php
     */
    public function getStub(): string {}

    /**
     * Return array of supported compression algorithms
     * @return array Returns an array containing any of `Phar::GZ` or `Phar::BZ2`, depending on the
     *     availability of the zlib extension or the bz2 extension.
     * @link https://www.php.net/manual/en/phar.getsupportedcompression.php
     */
    public static function getSupportedCompression(): array {}

    /**
     * Return array of supported signature types
     * @return array Returns an array containing any of `MD5`, `SHA-1`, `SHA-256`, `SHA-512`, or
     *     `OpenSSL`.
     * @link https://www.php.net/manual/en/phar.getsupportedsignatures.php
     */
    public static function getSupportedSignatures(): array {}

    /**
     * Return version info of Phar archive
     * @return string The opened archive's API version. This is not to be confused with the API
     *     version that the loaded phar extension will use to create new phars. Each Phar archive has the
     *     API version hard-coded into its manifest. See Phar file format documentation for more
     *     information.
     * @link https://www.php.net/manual/en/phar.getversion.php
     */
    public function getVersion(): string {}

    /**
     * Returns whether phar has global meta-data
     * @return bool Returns `true` if meta-data has been set, and `false` if not.
     * @link https://www.php.net/manual/en/phar.hasmetadata.php
     */
    public function hasMetadata(): bool {}

    /**
     * Instructs phar to intercept fopen, file_get_contents, opendir, and all of the stat-related
     *     functions
     * @link https://www.php.net/manual/en/phar.interceptfilefuncs.php
     */
    public static function interceptFileFuncs(): void {}

    /**
     * Used to determine whether Phar write operations are being buffered, or are flushing directly to
     *     disk
     * @return bool Returns `true` if the write operations are being buffer, `false` otherwise.
     * @link https://www.php.net/manual/en/phar.isbuffering.php
     */
    public function isBuffering(): bool {}

    /**
     * Returns Phar::GZ or PHAR::BZ2 if the entire phar archive is compressed (.tar.gz/tar.bz and so
     *     on)
     * @return int|false `Phar::GZ`, `Phar::BZ2` or `false`.
     * @link https://www.php.net/manual/en/phar.iscompressed.php
     */
    public function isCompressed(): int|false {}

    /**
     * Returns true if the phar archive is based on the tar/phar/zip file format depending on the
     *     parameter
     * @param int $format Either `Phar::PHAR`, `Phar::TAR`, or `Phar::ZIP` to test for the format of
     *     the archive.
     * @return bool Returns `true` if the phar archive matches the file format requested by the
     *     parameter
     * @link https://www.php.net/manual/en/phar.isfileformat.php
     */
    public function isFileFormat(int $format): bool {}

    /**
     * Returns whether the given filename is a valid phar filename
     * @param string $filename The name or full path to a phar archive not yet created
     * @param bool $executable This parameter determines whether the filename should be treated as a
     *     phar executable archive, or a data non-executable archive
     * @return bool Returns `true` if the filename is valid, `false` if not.
     * @link https://www.php.net/manual/en/phar.isvalidpharfilename.php
     */
    public static function isValidPharFilename(string $filename, bool $executable = true): bool {}

    /**
     * Returns true if the phar archive can be modified
     * @return bool Returns `true` if the phar archive can be modified
     * @link https://www.php.net/manual/en/phar.iswritable.php
     */
    public function isWritable(): bool {}

    /**
     * Loads any phar archive with an alias
     * @param string $filename the full or relative path to the phar archive to open
     * @param ?string $alias The alias that may be used to refer to the phar archive. Note that many
     *     phar archives specify an explicit alias inside the phar archive, and a `PharException` will be
     *     thrown if a new alias is specified in this case.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/phar.loadphar.php
     */
    public static function loadPhar(string $filename, ?string $alias = NULL): bool {}

    /**
     * Reads the currently executed file (a phar) and registers its manifest
     * @param ?string $alias The alias that can be used in `phar://` URLs to refer to this archive,
     *     rather than its full path.
     * @param int $offset Unused variable, here for compatibility with PEAR's PHP_Archive.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/phar.mapphar.php
     */
    public static function mapPhar(?string $alias = NULL, int $offset = 0): bool {}

    /**
     * Mount an external path or file to a virtual location within the phar archive
     * @param string $pharPath The internal path within the phar archive to use as the mounted path
     *     location. This must be a relative path within the phar archive, and must not already exist.
     * @param string $externalPath A path or URL to an external file or directory to mount within the
     *     phar archive
     * @return void No return. `PharException` is thrown on failure.
     * @link https://www.php.net/manual/en/phar.mount.php
     */
    public static function mount(string $pharPath, string $externalPath): void {}

    /**
     * Defines a list of up to 4 $_SERVER variables that should be modified for execution
     * @param array $variables An array of any of the strings `REQUEST_URI`, `PHP_SELF`, `SCRIPT_NAME`
     *     and `SCRIPT_FILENAME`. Other values trigger an exception, and `Phar::mungServer` is
     *     case-sensitive.
     * @return void No return.
     * @link https://www.php.net/manual/en/phar.mungserver.php
     */
    public static function mungServer(array $variables): void {}

    /**
     * Determines whether a file exists in the phar
     * @param mixed $localName The filename (relative path) to look for in a Phar.
     * @return bool Returns `true` if the file exists within the phar, or `false` if not.
     * @link https://www.php.net/manual/en/phar.offsetexists.php
     */
    public function offsetExists($localName): bool {}

    /**
     * Gets a `PharFileInfo` object for a specific file
     * @param mixed $localName The filename (relative path) to look for in a Phar.
     * @return SplFileInfo A `PharFileInfo` object is returned that can be used to iterate over a
     *     file's contents or to retrieve information about the current file.
     * @link https://www.php.net/manual/en/phar.offsetget.php
     */
    public function offsetGet($localName): SplFileInfo {}

    /**
     * Set the contents of an internal file to those of an external file
     * @param mixed $localName The filename (relative path) to modify in a Phar.
     * @param mixed $value Content of the file.
     * @return void No return values.
     * @link https://www.php.net/manual/en/phar.offsetset.php
     */
    public function offsetSet($localName, $value): void {}

    /**
     * Remove a file from a phar
     * @param mixed $localName The filename (relative path) to modify in a Phar.
     * @link https://www.php.net/manual/en/phar.offsetunset.php
     */
    public function offsetUnset($localName): void {}

    /**
     * Returns the full path on disk or full phar URL to the currently executing Phar archive
     * @param bool $returnPhar If `false`, the full path on disk to the phar archive is returned. If
     *     `true`, a full phar URL is returned.
     * @return string Returns the filename if valid, empty string otherwise.
     * @link https://www.php.net/manual/en/phar.running.php
     */
    public static function running(bool $returnPhar = true): string {}

    /**
     * Set the alias for the Phar archive
     * @param string $alias A shorthand string that this archive can be referred to in `phar` stream
     *     wrapper access.
     * @link https://www.php.net/manual/en/phar.setalias.php
     */
    public function setAlias(string $alias): true {}

    /**
     * Used to set the PHP loader or bootstrap stub of a Phar archive to the default loader
     * @param ?string $index Relative path within the phar archive to run if accessed on the
     *     command-line
     * @param ?string $webIndex Relative path within the phar archive to run if accessed through a web
     *     browser
     * @link https://www.php.net/manual/en/phar.setdefaultstub.php
     */
    public function setDefaultStub(?string $index = NULL, ?string $webIndex = NULL): true {}

    /**
     * Sets phar archive meta-data
     * @param mixed $metadata Any PHP variable containing information to store that describes the phar
     *     archive
     * @link https://www.php.net/manual/en/phar.setmetadata.php
     */
    public function setMetadata(mixed $metadata): void {}

    /**
     * Set the signature algorithm for a phar and apply it
     * @param int $algo One of `Phar::MD5`, `Phar::SHA1`, `Phar::SHA256`, `Phar::SHA512`, or
     *     `Phar::OPENSSL`
     * @link https://www.php.net/manual/en/phar.setsignaturealgorithm.php
     */
    public function setSignatureAlgorithm(int $algo, ?string $privateKey = NULL): void {}

    /**
     * Used to set the PHP loader or bootstrap stub of a Phar archive
     * @param mixed $stub A string or an open stream handle to use as the executable stub for this
     *     phar archive.
     * @param int $length Length of `stub` in bytes.
     * @link https://www.php.net/manual/en/phar.setstub.php
     */
    public function setStub($stub, int $length = null): true {}

    /**
     * Start buffering Phar write operations, do not modify the Phar object on disk
     * @link https://www.php.net/manual/en/phar.startbuffering.php
     */
    public function startBuffering(): void {}

    /**
     * Stop buffering write requests to the Phar archive, and save changes to disk
     * @link https://www.php.net/manual/en/phar.stopbuffering.php
     */
    public function stopBuffering(): void {}

    /**
     * Completely remove a phar archive from disk and from memory
     * @param string $filename The path on disk to the phar archive.
     * @link https://www.php.net/manual/en/phar.unlinkarchive.php
     */
    public static function unlinkArchive(string $filename): true {}

    /**
     * Routes a request from a web browser to an internal file within the phar archive
     * @param ?string $alias The alias that can be used in `phar://` URLs to refer to this archive,
     *     rather than its full path.
     * @param ?string $index The location within the phar of the directory index.
     * @param ?string $fileNotFoundScript The location of the script to run when a file is not found.
     *     This script should output the proper HTTP 404 headers.
     * @param array $mimeTypes An array mapping additional file extensions to MIME type. If the
     *     default mapping is sufficient, pass an empty array.
     * @param ?callable $rewrite The rewrites function is passed a string as its only parameter and
     *     must return a `string` or `false`.
     * @link https://www.php.net/manual/en/phar.webphar.php
     */
    public static function webPhar(?string $alias = NULL, ?string $index = NULL, ?string $fileNotFoundScript = NULL, array $mimeTypes = [], ?callable $rewrite = NULL): void {}
}

/**
 * The PharData class provides a high-level interface to accessing and creating non-executable tar
 *     and zip archives.
 * @link https://www.php.net/manual/en/class.phardata.php
 */
class PharData extends RecursiveDirectoryIterator
{
    /**
     * Construct a non-executable tar or zip archive object
     * @param string $filename Path to an existing tar/zip archive or to-be-created archive
     * @param int $flags Flags to pass to `Phar` parent class `RecursiveDirectoryIterator`.
     * @param ?string $alias Alias with which this Phar archive should be referred to in calls to
     *     stream functionality.
     * @param int $format One of the file format constants available within the `Phar` class.
     * @link https://www.php.net/manual/en/phardata.construct.php
     */
    public function __construct(string $filename, int $flags = 12288, ?string $alias = NULL, int $format = 0) {}

    /**
     * Destructs a non-executable tar or zip archive object
     * @link https://www.php.net/manual/en/phardata.destruct.php
     */
    public function __destruct() {}

    /**
     * Add an empty directory to the tar/zip archive
     * @param string $directory The name of the empty directory to create in the phar archive
     * @return void no return value, exception is thrown on failure.
     * @link https://www.php.net/manual/en/phardata.addemptydir.php
     */
    public function addEmptyDir(string $directory): void {}

    /**
     * Add a file from the filesystem to the tar/zip archive
     * @param string $filename Full or relative path to a file on disk to be added to the phar
     *     archive.
     * @param ?string $localName Path that the file will be stored in the archive.
     * @return void no return value, exception is thrown on failure.
     * @link https://www.php.net/manual/en/phardata.addfile.php
     */
    public function addFile(string $filename, ?string $localName = NULL): void {}

    /**
     * Add a file from a string to the tar/zip archive
     * @param string $localName Path that the file will be stored in the archive.
     * @param string $contents The file contents to store
     * @return void no return value, exception is thrown on failure.
     * @link https://www.php.net/manual/en/phardata.addfromstring.php
     */
    public function addFromString(string $localName, string $contents): void {}

    /**
     * Returns the api version
     */
    public static function apiVersion(): string {}

    /**
     * Construct a tar/zip archive from the files within a directory
     * @param string $directory The full or relative path to the directory that contains all files to
     *     add to the archive.
     * @param string $pattern An optional pcre regular expression that is used to filter the list of
     *     files. Only file paths matching the regular expression will be included in the archive.
     * @return array `Phar::buildFromDirectory` returns an associative array mapping internal path of
     *     file to the full path of the file on the filesystem, Returns false on failure..
     * @link https://www.php.net/manual/en/phardata.buildfromdirectory.php
     */
    public function buildFromDirectory(string $directory, string $pattern = ''): array {}

    /**
     * Construct a tar or zip archive from an iterator
     * @param Traversable $iterator Any iterator that either associatively maps tar/zip file to
     *     location or returns SplFileInfo objects
     * @param ?string $baseDirectory For iterators that return SplFileInfo objects, the portion of
     *     each file's full path to remove when adding to the tar/zip archive
     * @return array `PharData::buildFromIterator` returns an associative array mapping internal path
     *     of file to the full path of the file on the filesystem.
     * @link https://www.php.net/manual/en/phardata.buildfromiterator.php
     */
    public function buildFromIterator(Traversable $iterator, ?string $baseDirectory = NULL): array {}

    /**
     * Returns whether phar extension supports compression using either zlib or bzip2
     */
    public static function canCompress(int $compression = 0): bool {}

    /**
     * Returns whether phar extension supports writing and creating phars
     */
    public static function canWrite(): bool {}

    /**
     * Compresses the entire tar/zip archive using Gzip or Bzip2 compression
     * @param int $compression Compression must be one of `Phar::GZ`, `Phar::BZ2` to add compression,
     *     or `Phar::NONE` to remove compression.
     * @param ?string $extension By default, the extension is `.tar.gz` or `.tar.bz2` for compressing
     *     a tar, and `.tar` for decompressing.
     * @return ?PharData A `PharData` object is returned on success, or `null` on failure.
     * @link https://www.php.net/manual/en/phardata.compress.php
     */
    public function compress(int $compression, ?string $extension = NULL): ?PharData {}

    /**
     * Compresses all files in the current tar/zip archive
     * @param int $compression Compression must be one of `Phar::GZ`, `Phar::BZ2` to add compression,
     *     or `Phar::NONE` to remove compression.
     * @link https://www.php.net/manual/en/phardata.compressfiles.php
     */
    public function compressFiles(int $compression): void {}

    /**
     * Convert a phar archive to a non-executable tar or zip file
     * @param ?int $format This should be one of `Phar::TAR` or `Phar::ZIP`. If set to `null`, the
     *     existing file format will be preserved.
     * @param ?int $compression This should be one of `Phar::NONE` for no whole-archive compression,
     *     `Phar::GZ` for zlib-based compression, and `Phar::BZ2` for bzip-based compression.
     * @param ?string $extension This parameter is used to override the default file extension for a
     *     converted archive. Note that `.phar` cannot be used anywhere in the filename for a
     *     non-executable tar or zip archive.
     * @return ?PharData The method returns a `PharData` object on success, or `null` on failure.
     * @link https://www.php.net/manual/en/phardata.converttodata.php
     */
    public function convertToData(?int $format = NULL, ?int $compression = NULL, ?string $extension = NULL): ?PharData {}

    /**
     * Convert a non-executable tar/zip archive to an executable phar archive
     * @param ?int $format This should be one of `Phar::PHAR`, `Phar::TAR`, or `Phar::ZIP`. If set to
     *     `null`, the existing file format will be preserved.
     * @param ?int $compression This should be one of `Phar::NONE` for no whole-archive compression,
     *     `Phar::GZ` for zlib-based compression, and `Phar::BZ2` for bzip-based compression.
     * @param ?string $extension This parameter is used to override the default file extension for a
     *     converted archive. Note that all zip- and tar-based phar archives must contain `.phar` in their
     *     file extension in order to be processed as a phar archive.
     * @return ?Phar The method returns a `Phar` object on success, or `null` on failure.
     * @link https://www.php.net/manual/en/phardata.converttoexecutable.php
     */
    public function convertToExecutable(?int $format = NULL, ?int $compression = NULL, ?string $extension = NULL): ?Phar {}

    /**
     * Copy a file internal to the tar/zip archive to another new file within the same archive
     * @link https://www.php.net/manual/en/phardata.copy.php
     */
    public function copy(string $from, string $to): true {}

    /**
     * Returns the number of entries (files) in the Phar archive
     */
    public function count(int $mode = COUNT_NORMAL): int {}

    /**
     * Create a phar-file format specific stub that allows the created Phar archive to
     * work with or without the Phar extension enabled.
     */
    public static function createDefaultStub(?string $index = NULL, ?string $webIndex = NULL): string {}

    /**
     * Decompresses the entire Phar archive
     * @param ?string $extension For decompressing, the default file extension is `.tar`. Use this
     *     parameter to specify another file extension. Be aware that only executable archives can contain
     *     `.phar` in their filename.
     * @return ?PharData A `PharData` object is returned on success, or `null` on failure.
     * @link https://www.php.net/manual/en/phardata.decompress.php
     */
    public function decompress(?string $extension = NULL): ?PharData {}

    /**
     * Decompresses all files in the current zip archive
     * @link https://www.php.net/manual/en/phardata.decompressfiles.php
     */
    public function decompressFiles(): true {}

    /**
     * Deletes the global metadata of a zip archive
     * @link https://www.php.net/manual/en/phardata.delmetadata.php
     */
    public function delMetadata(): true {}

    /**
     * Delete a file within a tar/zip archive
     * @param string $localName Path within an archive to the file to delete.
     * @link https://www.php.net/manual/en/phardata.delete.php
     */
    public function delete(string $localName): true {}

    /**
     * Extract the contents of a tar/zip archive to a directory
     * @param string $directory Path to extract the given `files` to
     * @param array|string|null $files The name of a file or directory to extract, or an array of
     *     files/directories to extract
     * @param bool $overwrite Set to `true` to enable overwriting existing files
     * @return bool returns `true` on success, but it is better to check for thrown exception, and
     *     assume success if none is thrown.
     * @link https://www.php.net/manual/en/phardata.extractto.php
     */
    public function extractTo(string $directory, array|string|null $files = NULL, bool $overwrite = false): bool {}

    /**
     * Get the alias for Phar
     */
    public function getAlias(): ?string {}

    /**
     * Returns phar archive meta-data archive, or `null` if no meta-data is stored.
     */
    public function getMetadata(array $unserializeOptions = []): mixed {}

    /**
     * Return whether phar was modified
     */
    public function getModified(): bool {}

    /**
     * Get the real path to the Phar archive on disk
     */
    public function getPath(): string {}

    /**
     * Return MD5/SHA1/SHA256/SHA512/OpenSSL signature of a Phar archive `SHA-256`,
     * `SHA-512`, or `OpenSSL` in `hash_type`. This signature is a hash calculated on the
     * entire phar's contents, and may be used to verify the integrity of the archive.
     */
    public function getSignature(): array|false {}

    /**
     * Return the PHP loader or bootstrap stub of a Phar archive current Phar archive.
     */
    public function getStub(): string {}

    /**
     * Return array of supported compression algorithms availability of the zlib
     * extension or the bz2 extension.
     */
    public static function getSupportedCompression(): array {}

    /**
     * Return array of supported signature types `OpenSSL`.
     */
    public static function getSupportedSignatures(): array {}

    /**
     * Return version info of Phar archive version that the loaded phar extension will
     * use to create new phars. Each Phar archive has the API version hard-coded into its
     * manifest. See Phar file format documentation for more information.
     */
    public function getVersion(): string {}

    /**
     * Returns whether phar has global meta-data
     */
    public function hasMetadata(): bool {}

    /**
     * Instructs phar to intercept fopen, file_get_contents, opendir, and all of the
     * stat-related functions
     */
    public static function interceptFileFuncs(): void {}

    /**
     * Used to determine whether Phar write operations are being buffered, or are
     * flushing directly to disk
     */
    public function isBuffering(): bool {}

    /**
     * Returns Phar::GZ or PHAR::BZ2 if the entire phar archive is compressed
     * (.tar.gz/tar.bz and so on)
     */
    public function isCompressed(): int|false {}

    /**
     * Returns true if the phar archive is based on the tar/phar/zip file format
     * depending on the parameter parameter
     */
    public function isFileFormat(int $format): bool {}

    /**
     * Returns whether the given filename is a valid phar filename
     */
    public static function isValidPharFilename(string $filename, bool $executable = true): bool {}

    /**
     * Returns true if the tar/zip archive can be modified
     * @return bool Returns `true` if the tar/zip archive can be modified
     * @link https://www.php.net/manual/en/phardata.iswritable.php
     */
    public function isWritable(): bool {}

    /**
     * Loads any phar archive with an alias
     */
    public static function loadPhar(string $filename, ?string $alias = NULL): bool {}

    /**
     * Reads the currently executed file (a phar) and registers its manifest
     */
    public static function mapPhar(?string $alias = NULL, int $offset = 0): bool {}

    /**
     * Mount an external path or file to a virtual location within the phar archive
     */
    public static function mount(string $pharPath, string $externalPath): void {}

    /**
     * Defines a list of up to 4 $_SERVER variables that should be modified for execution
     */
    public static function mungServer(array $variables): void {}

    /**
     * Determines whether a file exists in the phar
     */
    public function offsetExists($localName): bool {}

    /**
     * Gets a `PharFileInfo` object for a specific file file's contents or to retrieve
     * information about the current file.
     */
    public function offsetGet($localName): SplFileInfo {}

    /**
     * Set the contents of a file within the tar/zip to those of an external file or string
     * @param mixed $localName The filename (relative path) to modify in a tar or zip archive.
     * @param mixed $value Content of the file.
     * @return void No return values.
     * @link https://www.php.net/manual/en/phardata.offsetset.php
     */
    public function offsetSet($localName, $value): void {}

    /**
     * Remove a file from a tar/zip archive
     * @param mixed $localName The filename (relative path) to modify in the tar/zip archive.
     * @link https://www.php.net/manual/en/phardata.offsetunset.php
     */
    public function offsetUnset($localName): void {}

    /**
     * Returns the full path on disk or full phar URL to the currently executing Phar
     * archive
     */
    public static function running(bool $returnPhar = true): string {}

    /**
     * Dummy function (Phar::setAlias is not valid for PharData)
     * @param string $alias A shorthand string that this archive can be referred to in `phar` stream
     *     wrapper access. This parameter is ignored.
     * @link https://www.php.net/manual/en/phardata.setalias.php
     */
    public function setAlias(string $alias): bool {}

    /**
     * Dummy function (Phar::setDefaultStub is not valid for PharData)
     * @param ?string $index Relative path within the phar archive to run if accessed on the
     *     command-line
     * @param ?string $webIndex Relative path within the phar archive to run if accessed through a web
     *     browser
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/phardata.setdefaultstub.php
     */
    public function setDefaultStub(?string $index = NULL, ?string $webIndex = NULL): bool {}

    /**
     * Sets phar archive meta-data
     * @param mixed $metadata Any PHP variable containing information to store that describes the phar
     *     archive
     * @link https://www.php.net/manual/en/phardata.setmetadata.php
     */
    public function setMetadata(mixed $metadata): void {}

    /**
     * Set the signature algorithm for a phar and apply it
     * @param int $algo One of `Phar::MD5`, `Phar::SHA1`, `Phar::SHA256`, `Phar::SHA512`, or
     *     `Phar::OPENSSL`
     * @link https://www.php.net/manual/en/phardata.setsignaturealgorithm.php
     */
    public function setSignatureAlgorithm(int $algo, ?string $privateKey = NULL): void {}

    /**
     * Dummy function (Phar::setStub is not valid for PharData)
     * @param mixed $stub Formally, a string or an open stream handle to use as the executable stub
     *     for this phar archive. This parameter is ignored.
     * @param int $length `stub` in bytes. This parameter is ignored.
     * @link https://www.php.net/manual/en/phardata.setstub.php
     */
    public function setStub($stub, int $length = null): true {}

    /**
     * Start buffering Phar write operations, do not modify the Phar object on disk
     */
    public function startBuffering(): void {}

    /**
     * Stop buffering write requests to the Phar archive, and save changes to disk
     */
    public function stopBuffering(): void {}

    /**
     * Completely remove a phar archive from disk and from memory
     */
    public static function unlinkArchive(string $filename): true {}

    /**
     * Routes a request from a web browser to an internal file within the phar archive
     */
    public static function webPhar(?string $alias = NULL, ?string $index = NULL, ?string $fileNotFoundScript = NULL, array $mimeTypes = [], ?callable $rewrite = NULL): void {}
}

/**
 * The PharException class provides a phar-specific exception class for try/catch blocks.
 * @link https://www.php.net/manual/en/class.pharexception.php
 */
class PharException extends Exception {}

/**
 * The PharFileInfo class provides a high-level interface to the contents and attributes of a
 *     single file within a phar archive.
 * @link https://www.php.net/manual/en/class.pharfileinfo.php
 */
class PharFileInfo extends SplFileInfo
{
    /**
     * Construct a Phar entry object
     * @param string $filename The full url to retrieve a file. If you wish to retrieve the
     *     information for the file `my/file.php` from the phar `boo.phar`, the entry should be
     *     `phar://boo.phar/my/file.php`.
     * @link https://www.php.net/manual/en/pharfileinfo.construct.php
     */
    public function __construct(string $filename) {}

    /**
     * Destructs a Phar entry object
     * @link https://www.php.net/manual/en/pharfileinfo.destruct.php
     */
    public function __destruct() {}

    /**
     * Sets file-specific permission bits
     * @param int $perms permissions (see `chmod`)
     * @link https://www.php.net/manual/en/pharfileinfo.chmod.php
     */
    public function chmod(int $perms): void {}

    /**
     * Compresses the current Phar entry with either zlib or bzip2 compression
     * @param int $compression Compression must be `Phar::GZ` or `Phar::BZ2`.
     * @link https://www.php.net/manual/en/pharfileinfo.compress.php
     */
    public function compress(int $compression): true {}

    /**
     * Decompresses the current Phar entry within the phar
     * @link https://www.php.net/manual/en/pharfileinfo.decompress.php
     */
    public function decompress(): true {}

    /**
     * Deletes the metadata of the entry
     * @return true As with all functionality that modifies the contents of a phar, the phar.readonly
     *     INI variable must be off in order to succeed if the file is within a `Phar` archive. Files
     *     within `PharData` archives do not have this restriction.
     * @link https://www.php.net/manual/en/pharfileinfo.delmetadata.php
     */
    public function delMetadata(): true {}

    /**
     * Returns CRC32 code or throws an exception if CRC has not been verified
     * @return int The `crc32` checksum of the file within the Phar archive.
     * @link https://www.php.net/manual/en/pharfileinfo.getcrc32.php
     */
    public function getCRC32(): int {}

    /**
     * Returns the actual size of the file (with compression) inside the Phar archive
     * @return int The size in bytes of the file within the Phar archive on disk.
     * @link https://www.php.net/manual/en/pharfileinfo.getcompressedsize.php
     */
    public function getCompressedSize(): int {}

    /**
     * Get the complete file contents of the entry
     * @return string Returns the file contents.
     * @link https://www.php.net/manual/en/pharfileinfo.getcontent.php
     */
    public function getContent(): string {}

    /**
     * Returns file-specific meta-data saved with a file
     * @return mixed any PHP variable that can be serialized and is stored as meta-data for the file,
     *     or `null` if no meta-data is stored.
     * @link https://www.php.net/manual/en/pharfileinfo.getmetadata.php
     */
    public function getMetadata(array $unserializeOptions = []): mixed {}

    /**
     * Returns the Phar file entry flags
     * @return int The Phar flags (always `0` in the current implementation)
     * @link https://www.php.net/manual/en/pharfileinfo.getpharflags.php
     */
    public function getPharFlags(): int {}

    /**
     * Returns the metadata of the entry
     * @return bool Returns `false` if no metadata is set or is `null`, `true` if metadata is not
     *     `null`
     * @link https://www.php.net/manual/en/pharfileinfo.hasmetadata.php
     */
    public function hasMetadata(): bool {}

    /**
     * Returns whether file entry has had its CRC verified
     * @return bool `true` if the file has had its CRC verified, `false` if not.
     * @link https://www.php.net/manual/en/pharfileinfo.iscrcchecked.php
     */
    public function isCRCChecked(): bool {}

    /**
     * Returns whether the entry is compressed
     * @param ?int $compression One of `Phar::GZ` or `Phar::BZ2`, defaults to any compression.
     * @return bool `true` if the file is compressed within the Phar archive, `false` if not.
     * @link https://www.php.net/manual/en/pharfileinfo.iscompressed.php
     */
    public function isCompressed(?int $compression = NULL): bool {}

    /**
     * Sets file-specific meta-data saved with a file
     * @param mixed $metadata Any PHP variable containing information to store alongside a file
     * @link https://www.php.net/manual/en/pharfileinfo.setmetadata.php
     */
    public function setMetadata(mixed $metadata): void {}
}
