import mime

/**
 * Mime format representation class.
 */
class MimeFormat {

  /**
   * Import `mime` and use `instance.MimeFormat(mimetype, header)`.
   * @param string mimetype
   * @param list|bytes|nil header
   * @note only the first 16 bytes of a file header will be used.
   * @constructor
   */
  MimeFormat(mimetype, header) {}

}

/**
 * Detects the mimetype of a file based on the
 * extension defined in it's path.
 *
 * Example,
 *
 * ```blade
 * import mime
 * echo mime.detect_from_name('myimage.png')
 * ```
 *
 * @note For popular files such as Jpeg and Pngs, calling this method directly is more efficient and provides a faster lookup.
 * @param string name
 * @returns string
 */
def detect_from_name(name) {}

/**
 * Detects the mimetype of a file based on it's file header.
 *
 * When multiple file formats share very similar or shadowing
 * file headers (such as the relationship between Zip files and Docx files),
 * this method will perform an extension before returning it's result.
 *
 * Example,
 *
 * ```blade
 * import mime
 * var f = file('my_file.ext', 'rb')
 * echo mime.detect_from_header(f)
 * ```
 *
 * @note For dealing with files without extension, or where the accuracy of the file extension cannot be trusted, this method provides a more efficient lookup.
 * @note This method may produce slightly more rigorous results
 * @note This method requires that the file must be opened in binary mode.
 * @param file file
 * @returns string
 */
def detect_from_header(file) {}

/**
 * Performs mimetype detection on a file.
 *
 * this method is capable of detecting file mimetypes even
 * in the absence of an extension.
 *
 * If the file is opened in binary mode, it first attempt the more
 * accurate header check. If the header check returns a generic result
 * (i.e. application/octet-stream), it performs an extension lookup.
 *
 * Example,
 *
 * ```blade
 * import mime
 * var f = file('myfile', 'rb')
 *
 * # using 'rb' here for two reasons:
 * # 1. Our file has no extension, so extension based detection is impossible
 * # 2. We want more accuracy by having Mime check file headers
 *
 * echo mime.detect(f)
 * ```
 *
 * @note this method gives the best result, but slightly slower than a direct lookup of name or header.
 * @param file file
 * @returns string
 */
def detect(file) {}

/**
 * Extends the mime module with support for files with the given _extension_ as
 * defined in the given _format_.
 *
 * Example,
 *
 * ```blade-repl
 * %> import mime
 * %> mime.detect_from_name('myfile.ppk')
 * 'application/octet-stream'
 * %> mime.extend('.ppk', mime.MimeFormat('file/ppk'))
 * true
 * %> mime.detect_from_name('myfile.ppk')
 * 'file/ppk'
 * ```
 *
 * @note the extension MUST start with `.`
 * @param string extension
 * @param MimeFormat format
 * @returns bool
 */
def extend(extension, format) {}
