-doc """
Erlang/OTP stdlib module. Call its exports as `filename:Function(Args)`.
""".
-module(filename).

  -doc """
  Converts a relative Filename and returns an absolute name. No attempt is made to create the shortest absolute name, as this can give incorrect results on file systems that allow links.
  Types: `Filename :: file:name_all()`.
  """.
  -spec absname(Filename) -> file:filename_all().

  -doc """
  Same as absname/1, except that the directory to which the filename is to be made relative is specified in argument Dir.
  Types: `Filename :: file:name_all(), Dir :: file:name_all()`.
  """.
  -spec absname(Filename, Dir) -> file:filename_all().

  -doc """
  Joins an absolute directory with a relative filename.
  Types: `Dir :: file:name_all(), Filename :: file:name_all()`.
  """.
  -spec absname_join(Dir, Filename) -> file:filename_all().

  -doc """
  Equivalent to basedir(PathType, Application, #{}) or basedir(PathsType, Application, #{}).
  Types: `PathType :: basedir_path_type(), Application :: string() | binary(); (PathsType, Application) -> [file:filename_all()] when PathsType :: basedir_paths_type(), Application :: string() | binary()`.
  """.
  -spec basedir(PathType, Application) -> file:filename_all().

  -doc """
  Returns a suitable path, or paths, for a given type.
  Types: `PathType :: basedir_path_type(), Application :: string() | binary(), Opts :: basedir_opts(); (PathsType, Application, Opts) -> [file:filename_all()] when PathsType :: basedir_paths_type(), Application :: string() | binary(), Opts :: basedir_opts()`.
  """.
  -spec basedir(PathType, Application, Opts) -> file:filename_all().

  -doc """
  Returns the last component of Filename, or Filename itself if it does not contain any directory separators.
  Types: `Filename :: file:name_all()`.
  """.
  -spec basename(Filename) -> file:filename_all().

  -doc """
  Returns the last component of Filename with extension Ext stripped.
  Types: `Filename :: file:name_all(), Ext :: file:name_all()`.
  """.
  -spec basename(Filename, Ext) -> file:filename_all().

  -doc """
  Returns the directory part of Filename.
  Types: `Filename :: file:name_all()`.
  """.
  -spec dirname(Filename) -> file:filename_all().

  -doc """
  Returns the file extension of Filename, including the period. Returns an empty string if no extension exists.
  Types: `Filename :: file:name_all()`.
  """.
  -spec extension(Filename) -> file:filename_all().

  -doc """
  Converts a possibly deep list filename consisting of characters and atoms into the corresponding flat string filename.
  Types: `Filename :: file:name_all()`.
  """.
  -spec flatten(Filename) -> file:filename_all().

  -doc """
  Joins a list of filename Components with directory separators. If one of the elements of Components includes an absolute path, such as "/xxx", the preceding elements, if any, are removed from the result.
  Types: `Components :: [file:name_all()]`.
  """.
  -spec join(Components) -> file:filename_all().

  -doc """
  Joins two filename components with directory separators. Equivalent to join([Name1, Name2]).
  Types: `Name1 :: file:name_all(), Name2 :: file:name_all()`.
  """.
  -spec join(Name1, Name2) -> file:filename_all().

  -doc """
  Converts Path to a form accepted by the command shell and native applications on the current platform. On Windows, forward slashes are converted to backward slashes. On all platforms, the name is normalized as done by join/1.
  Types: `Path :: file:name_all()`.
  """.
  -spec nativename(Path) -> file:filename_all().

  -doc """
  Returns the path type, which is one of the following:
  Types: `Path :: file:name_all()`.
  """.
  -spec pathtype(Path) -> absolute | relative | volumerelative.

  -doc """
  Removes the filename extension.
  Types: `Filename :: file:name_all()`.
  """.
  -spec rootname(Filename) -> file:filename_all().

  -doc """
  Removes the filename extension Ext from Filename.
  Types: `Filename :: file:name_all(), Ext :: file:name_all()`.
  """.
  -spec rootname(Filename, Ext) -> file:filename_all().

  -doc """
  Returns a list whose elements are the path components of Filename.
  Types: `Filename :: file:name_all(), Components :: [file:name_all()]`.
  """.
  -spec split(Filename) -> Components.
