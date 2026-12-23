// The purpose of the `encoding.txtar` module, is best described in the original
module txtar

  // str returns a string representation of the `a` Archive.
  // It is suitable for storing in a text file.
  // It is also in the same format, that txtar.parse/1 expects.
  pub fn (s Archive) str() string

  // unpack_to extracts the content of the archive `a`, into the folder `path`.
  pub fn (s Archive) unpack_to(path string) !

  // pack will create a txtar archive, given a path.
  // When the path is a folder, it will walk over all files in that base folder, read their contents and create a File entry for each.
  // When the path is a file, it will create an Archive, that contains just a single File entry, for that single file.
  pub fn pack(path string, comment string) !Archive

  // parse parses the serialized form of an Archive.
  // The returned Archive holds slices of data.
  pub fn parse(content string) Archive

  // parse_file parses the given `file_path` as an archive.
  // It will return an error, only if the `file_path` is not readable.
  // See the README.md, or the test txtar_test.v, for a description of the format.
  pub fn parse_file(file_path string) !Archive

  // unpack will extract *all files* in the archive `a`, into the base folder `path`.
  // Note that all file paths will be appended to the base folder `path`, i.e.
  // if you have a File with `path` field == 'abc/def/x.v', and base folder path == '/tmp',
  // then the final path for that File, will be '/tmp/abc/def/x.v'
  // Note that unpack will try to create any of the intermediate folders like
  // /tmp, /tmp/abc, /tmp/abc/def, if they do not already exist.
  pub fn unpack(a &Archive, path string) !

  // Archive is a collection of files
  pub struct Archive {
  pub:

    // the start of the archive; contains potentially multiple lines, before the files
    comment string

    // a series of files
    files []File
  }

  // File is a single file in an Archive. Each starting with a `-- FILENAME --` line.
  pub struct File {
  pub:

    // everything after that, till the next `-- name --` line.
    content string

    // 'abc/def.v' from the `-- abc/def.v --` header
    path string
  }
