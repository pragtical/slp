/// Qualify names in `std::filesystem` after including `<filesystem>`.
namespace std {
  /// Qualify names in `std::filesystem` after including `<filesystem>`.
  namespace filesystem {
    /// Returns a path referencing the same file system location as p, for which filesystem::path::is_absolute() is true.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/absolute)
    path absolute(const std::filesystem::path& p);
    /// Returns a path referencing the same file system location as p, for which filesystem::path::is_absolute() is true.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/absolute)
    path absolute(const std::filesystem::path& p, std::error_code& ec);
    /// Include `<filesystem>` to use `std::filesystem::begin`.
    class begin;
    /// 1,2) Converts path p to a canonical absolute path, i.e. an absolute path that has no dot, dot-dot elements or symbolic links in its generic format representation. If p is not an absolute path, the function behaves as if it is first made absolute by std::filesystem::absolute(p). The path p must exist.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/canonical)
    path canonical(const std::filesystem::path& p);
    /// 1,2) Converts path p to a canonical absolute path, i.e. an absolute path that has no dot, dot-dot elements or symbolic links in its generic format representation. If p is not an absolute path, the function behaves as if it is first made absolute by std::filesystem::absolute(p). The path p must exist.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/canonical)
    path canonical(const std::filesystem::path& p, std::error_code& ec);
    /// Copies files and directories, with a variety of options.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/copy)
    void copy(const std::filesystem::path& from, const std::filesystem::path& to);
    /// Copies files and directories, with a variety of options.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/copy)
    void copy(const std::filesystem::path& from, const std::filesystem::path& to, std::error_code& ec);
    /// Copies files and directories, with a variety of options.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/copy)
    void copy(const std::filesystem::path& from, const std::filesystem::path& to, std::filesystem::copy_options options);
    /// Copies files and directories, with a variety of options.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/copy)
    void copy(const std::filesystem::path& from, const std::filesystem::path& to, std::filesystem::copy_options options, std::error_code& ec);
    /// 1,2) The default, equivalent to (3,4) with copy_options::none used as options.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/copy_file)
    bool copy_file(const std::filesystem::path& from, const std::filesystem::path& to);
    /// 1,2) The default, equivalent to (3,4) with copy_options::none used as options.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/copy_file)
    bool copy_file(const std::filesystem::path& from, const std::filesystem::path& to, std::error_code& ec);
    /// 1,2) The default, equivalent to (3,4) with copy_options::none used as options.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/copy_file)
    bool copy_file(const std::filesystem::path& from, const std::filesystem::path& to, std::filesystem::copy_options options);
    /// 1,2) The default, equivalent to (3,4) with copy_options::none used as options.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/copy_file)
    bool copy_file(const std::filesystem::path& from, const std::filesystem::path& to, std::filesystem::copy_options options, std::error_code& ec);
    /// This type represents available options that control the behavior of the copy() and copy_file() function.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/copy_options)
    class copy_options {
    };
    /// Copies a symlink to another location.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/copy_symlink)
    void copy_symlink(const std::filesystem::path& from, const std::filesystem::path& to);
    /// Copies a symlink to another location.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/copy_symlink)
    void copy_symlink(const std::filesystem::path& from, const std::filesystem::path& to, std::error_code& ec);
    /// 1,2) Creates the directory p as if by POSIX mkdir() with a second argument of static_cast<int>(std::filesystem::perms::all) (the parent directory must already exist). If the function fails because p resolves to an existing directory, no error is reported. Otherwise on failure an error is reported.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/create_directory)
    bool create_directories(const std::filesystem::path& p);
    /// 1,2) Creates the directory p as if by POSIX mkdir() with a second argument of static_cast<int>(std::filesystem::perms::all) (the parent directory must already exist). If the function fails because p resolves to an existing directory, no error is reported. Otherwise on failure an error is reported.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/create_directory)
    bool create_directories(const std::filesystem::path& p, std::error_code& ec);
    /// 1,2) Creates the directory p as if by POSIX mkdir() with a second argument of static_cast<int>(std::filesystem::perms::all) (the parent directory must already exist). If the function fails because p resolves to an existing directory, no error is reported. Otherwise on failure an error is reported.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/create_directory)
    bool create_directory(const std::filesystem::path& p);
    /// 1,2) Creates the directory p as if by POSIX mkdir() with a second argument of static_cast<int>(std::filesystem::perms::all) (the parent directory must already exist). If the function fails because p resolves to an existing directory, no error is reported. Otherwise on failure an error is reported.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/create_directory)
    bool create_directory(const std::filesystem::path& p, std::error_code& ec);
    /// 1,2) Creates the directory p as if by POSIX mkdir() with a second argument of static_cast<int>(std::filesystem::perms::all) (the parent directory must already exist). If the function fails because p resolves to an existing directory, no error is reported. Otherwise on failure an error is reported.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/create_directory)
    bool create_directory(const std::filesystem::path& p, const std::filesystem::path& existing_p);
    /// 1,2) Creates the directory p as if by POSIX mkdir() with a second argument of static_cast<int>(std::filesystem::perms::all) (the parent directory must already exist). If the function fails because p resolves to an existing directory, no error is reported. Otherwise on failure an error is reported.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/create_directory)
    bool create_directory(const std::filesystem::path& p, const std::filesystem::path& existing_p, std::error_code& ec);
    /// Creates a symbolic link link with its target set to target as if by POSIX symlink(): the pathname target may be invalid or non-existing.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/create_symlink)
    void create_directory_symlink(const std::filesystem::path& target, const std::filesystem::path& link);
    /// Creates a symbolic link link with its target set to target as if by POSIX symlink(): the pathname target may be invalid or non-existing.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/create_symlink)
    void create_directory_symlink(const std::filesystem::path& target, const std::filesystem::path& link, std::error_code& ec);
    /// Creates a hard link link with its target set to target as if by POSIX link(): the pathname target must exist.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/create_hard_link)
    void create_hard_link(const std::filesystem::path& target, const std::filesystem::path& link);
    /// Creates a hard link link with its target set to target as if by POSIX link(): the pathname target must exist.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/create_hard_link)
    void create_hard_link(const std::filesystem::path& target, const std::filesystem::path& link, std::error_code& ec);
    /// Creates a symbolic link link with its target set to target as if by POSIX symlink(): the pathname target may be invalid or non-existing.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/create_symlink)
    void create_symlink(const std::filesystem::path& target, const std::filesystem::path& link);
    /// Creates a symbolic link link with its target set to target as if by POSIX symlink(): the pathname target may be invalid or non-existing.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/create_symlink)
    void create_symlink(const std::filesystem::path& target, const std::filesystem::path& link, std::error_code& ec);
    /// Returns or changes the current path.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/current_path)
    path current_path();
    /// Returns or changes the current path.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/current_path)
    path current_path(std::error_code& ec);
    /// Returns or changes the current path.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/current_path)
    void current_path(const std::filesystem::path& p);
    /// Returns or changes the current path.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/current_path)
    void current_path(const std::filesystem::path& p, std::error_code& ec);
    /// Represents a directory entry. The object stores a path as a member and may also store additional file attributes (hard link count, status, symlink status, file size, and last write time) during directory iteration.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry)
    class directory_entry {
      /// Assigns new content to the directory entry object. Sets the path to p and calls refresh to update the cached attributes. If an error occurs, the values of the cached attributes are unspecified.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/assign)
      void assign(const std::filesystem::path& p);
      /// Assigns new content to the directory entry object. Sets the path to p and calls refresh to update the cached attributes. If an error occurs, the values of the cached attributes are unspecified.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/assign)
      void assign(const std::filesystem::path& p, std::error_code& ec);
      /// Checks whether the pointed-to object exists. Effectively returns:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/exists)
      bool exists();
      /// Checks whether the pointed-to object exists. Effectively returns:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/exists)
      bool exists(std::error_code& ec);
      /// If the file size is cached in this directory_entry, returns the cached value. Otherwise, returns:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/file_size)
      std::uintmax_t file_size();
      /// If the file size is cached in this directory_entry, returns the cached value. Otherwise, returns:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/file_size)
      std::uintmax_t file_size(std::error_code& ec);
      /// If the number of hard links is cached in this directory_entry, returns the cached value. Otherwise, returns:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/hard_link_count)
      std::uintmax_t hard_link_count();
      /// If the number of hard links is cached in this directory_entry, returns the cached value. Otherwise, returns:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/hard_link_count)
      std::uintmax_t hard_link_count(std::error_code& ec);
      /// Checks whether the pointed-to object is a block device. Effectively returns:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/is_block_file)
      bool is_block_file();
      /// Checks whether the pointed-to object is a block device. Effectively returns:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/is_block_file)
      bool is_block_file(std::error_code& ec);
      /// Checks whether the pointed-to object is a character device. Effectively returns:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/is_character_file)
      bool is_character_file();
      /// Checks whether the pointed-to object is a character device. Effectively returns:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/is_character_file)
      bool is_character_file(std::error_code& ec);
      /// Checks whether the pointed-to object is a directory. Effectively returns:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/is_directory)
      bool is_directory();
      /// Checks whether the pointed-to object is a directory. Effectively returns:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/is_directory)
      bool is_directory(std::error_code& ec);
      /// Checks whether the pointed-to object is a FIFO or pipe file. Effectively returns:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/is_fifo)
      bool is_fifo();
      /// Checks whether the pointed-to object is a FIFO or pipe file. Effectively returns:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/is_fifo)
      bool is_fifo(std::error_code& ec);
      /// Checks whether the pointed-to object is an other file (not a regular file, directory or symlink). Effectively returns:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/is_other)
      bool is_other();
      /// Checks whether the pointed-to object is an other file (not a regular file, directory or symlink). Effectively returns:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/is_other)
      bool is_other(std::error_code& ec);
      /// Checks whether the pointed-to object is a regular file. Effectively returns:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/is_regular_file)
      bool is_regular_file();
      /// Checks whether the pointed-to object is a regular file. Effectively returns:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/is_regular_file)
      bool is_regular_file(std::error_code& ec);
      /// Checks whether the pointed-to object is a named socket. Effectively returns:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/is_socket)
      bool is_socket();
      /// Checks whether the pointed-to object is a named socket. Effectively returns:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/is_socket)
      bool is_socket(std::error_code& ec);
      /// Checks whether the pointed-to object is a symlink. Effectively returns:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/is_symlink)
      bool is_symlink();
      /// Checks whether the pointed-to object is a symlink. Effectively returns:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/is_symlink)
      bool is_symlink(std::error_code& ec);
      /// If the last modification time is cached in this directory_entry, returns the cached value. Otherwise, returns:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/last_write_time)
      std::filesystem::file_time_type last_write_time();
      /// If the last modification time is cached in this directory_entry, returns the cached value. Otherwise, returns:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/last_write_time)
      std::filesystem::file_time_type last_write_time(std::error_code& ec);
      /// Returns the full path the directory entry refers to.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/path)
      const std::filesystem::path& path();
      /// Examines the filesystem object referred to by this directory entry and stores its attributes for retrieval with status, exists, is_regular_file, and other status accessors.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/refresh)
      void refresh();
      /// Examines the filesystem object referred to by this directory entry and stores its attributes for retrieval with status, exists, is_regular_file, and other status accessors.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/refresh)
      void refresh(std::error_code& ec);
      /// Changes the filename of the directory entry.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/replace_filename)
      void replace_filename(const std::filesystem::path& p);
      /// Changes the filename of the directory entry.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/replace_filename)
      void replace_filename(const std::filesystem::path& p, std::error_code& ec);
      /// 1,2) Returns status of the entry, as if determined by a filesystem::status call (symlinks are followed to their targets).
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/status)
      std::filesystem::file_status status();
      /// 1,2) Returns status of the entry, as if determined by a filesystem::status call (symlinks are followed to their targets).
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/status)
      std::filesystem::file_status status(std::error_code& ec);
      /// 1,2) Returns status of the entry, as if determined by a filesystem::status call (symlinks are followed to their targets).
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/status)
      std::filesystem::file_status symlink_status();
      /// 1,2) Returns status of the entry, as if determined by a filesystem::status call (symlinks are followed to their targets).
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_entry/status)
      std::filesystem::file_status symlink_status(std::error_code& ec);
    };
    /// directory_iterator is a LegacyInputIterator that iterates over the directory_entry elements of a directory (but does not visit the subdirectories). The iteration order is unspecified, except that each directory entry is visited only once. The special pathnames dot and dot-dot are skipped.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_iterator)
    class directory_iterator {
      /// Advances the iterator to the next entry. Invalidates all copies of the previous value of *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_iterator/increment)
      directory_iterator& increment(std::error_code& ec);
    };
    /// This type represents available options that control the behavior of the directory_iterator and recursive_directory_iterator.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/directory_options)
    class directory_options {
    };
    /// Include `<filesystem>` to use `std::filesystem::end`.
    class end;
    /// Checks whether the paths p1 and p2 resolve to the same file system entity.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/equivalent)
    bool equivalent(const std::filesystem::path& p1, const std::filesystem::path& p2);
    /// Checks whether the paths p1 and p2 resolve to the same file system entity.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/equivalent)
    bool equivalent(const std::filesystem::path& p1, const std::filesystem::path& p2, std::error_code& ec);
    /// Checks if the given file status or path corresponds to an existing file or directory.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/exists)
    bool exists(std::filesystem::file_status s);
    /// Checks if the given file status or path corresponds to an existing file or directory.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/exists)
    bool exists(const std::filesystem::path& p);
    /// Checks if the given file status or path corresponds to an existing file or directory.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/exists)
    bool exists(const std::filesystem::path& p, std::error_code& ec);
    /// If p does not exist, reports an error.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/file_size)
    std::uintmax_t file_size(const std::filesystem::path& p);
    /// If p does not exist, reports an error.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/file_size)
    std::uintmax_t file_size(const std::filesystem::path& p, std::error_code& ec);
    /// Stores information about the type and permissions of a file.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/file_status)
    class file_status {
      /// Accesses the file permissions information.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/file_status/permissions)
      std::filesystem::perms permissions();
      /// Accesses the file permissions information.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/file_status/permissions)
      void permissions(std::filesystem::perms perm);
      /// Accesses the file type information.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/file_status/type)
      std::filesystem::file_type type();
      /// Accesses the file type information.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/file_status/type)
      void type(std::filesystem::file_type type);
    };
    /// Represents file time.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/file_time_type)
    class file_time_type {
    };
    /// file_type defines constants that indicate a type of a file or directory a path refers to. The value of the enumerators are distinct.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/file_type)
    class file_type {
    };
    /// The class std::filesystem::filesystem_error defines an exception object that is thrown on failure by the throwing overloads of the functions in the filesystem library.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/filesystem_error)
    class filesystem_error {
      /// Returns the paths that were stored in the exception object.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/filesystem_error/path)
      const std::filesystem::path& path1();
      /// Returns the paths that were stored in the exception object.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/filesystem_error/path)
      const std::filesystem::path& path2();
      /// Returns an explanatory byte string. This explanatory string contains the explanatory string passed at the time of construction. Implementations are encouraged to include the pathnames of path1() and path2() in native format and the std::system_error::what() string inside the returned string as well.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/filesystem_error/what)
      const char* what();
    };
    /// Returns the number of hard links for the filesystem object identified by path p.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/hard_link_count)
    std::uintmax_t hard_link_count(const std::filesystem::path& p);
    /// Returns the number of hard links for the filesystem object identified by path p.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/hard_link_count)
    std::uintmax_t hard_link_count(const std::filesystem::path& p, std::error_code& ec);
    /// Include `<filesystem>` to use `std::filesystem::hash_value`.
    class hash_value;
    /// Checks if the given file status or path corresponds to a block special file, as if determined by the POSIX S_ISBLK. Examples of block special files are block devices such as /dev/sda or /dev/loop0 on Linux.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/is_block_file)
    bool is_block_file(std::filesystem::file_status s);
    /// Checks if the given file status or path corresponds to a block special file, as if determined by the POSIX S_ISBLK. Examples of block special files are block devices such as /dev/sda or /dev/loop0 on Linux.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/is_block_file)
    bool is_block_file(const std::filesystem::path& p);
    /// Checks if the given file status or path corresponds to a block special file, as if determined by the POSIX S_ISBLK. Examples of block special files are block devices such as /dev/sda or /dev/loop0 on Linux.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/is_block_file)
    bool is_block_file(const std::filesystem::path& p, std::error_code& ec);
    /// Checks if the given file status or path corresponds to a character special file, as if determined by POSIX S_ISCHR. Examples of character special files are character devices such as /dev/null, /dev/tty, /dev/audio, or /dev/nvram on Linux.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/is_character_file)
    bool is_character_file(std::filesystem::file_status s);
    /// Checks if the given file status or path corresponds to a character special file, as if determined by POSIX S_ISCHR. Examples of character special files are character devices such as /dev/null, /dev/tty, /dev/audio, or /dev/nvram on Linux.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/is_character_file)
    bool is_character_file(const std::filesystem::path& p);
    /// Checks if the given file status or path corresponds to a character special file, as if determined by POSIX S_ISCHR. Examples of character special files are character devices such as /dev/null, /dev/tty, /dev/audio, or /dev/nvram on Linux.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/is_character_file)
    bool is_character_file(const std::filesystem::path& p, std::error_code& ec);
    /// Checks if the given file status or path corresponds to a directory.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/is_directory)
    bool is_directory(std::filesystem::file_status s);
    /// Checks if the given file status or path corresponds to a directory.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/is_directory)
    bool is_directory(const std::filesystem::path& p);
    /// Checks if the given file status or path corresponds to a directory.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/is_directory)
    bool is_directory(const std::filesystem::path& p, std::error_code& ec);
    /// Checks whether the given path refers to an empty file or directory.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/is_empty)
    bool is_empty(const std::filesystem::path& p);
    /// Checks whether the given path refers to an empty file or directory.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/is_empty)
    bool is_empty(const std::filesystem::path& p, std::error_code& ec);
    /// Checks if the given file status or path corresponds to a FIFO or pipe file as if determined by POSIX S_ISFIFO.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/is_fifo)
    bool is_fifo(std::filesystem::file_status s);
    /// Checks if the given file status or path corresponds to a FIFO or pipe file as if determined by POSIX S_ISFIFO.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/is_fifo)
    bool is_fifo(const std::filesystem::path& p);
    /// Checks if the given file status or path corresponds to a FIFO or pipe file as if determined by POSIX S_ISFIFO.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/is_fifo)
    bool is_fifo(const std::filesystem::path& p, std::error_code& ec);
    /// Checks if the given file status or path corresponds to a file of type other type. That is, the file exists, but is neither regular file, nor directory nor a symlink.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/is_other)
    bool is_other(std::filesystem::file_status s);
    /// Checks if the given file status or path corresponds to a file of type other type. That is, the file exists, but is neither regular file, nor directory nor a symlink.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/is_other)
    bool is_other(const std::filesystem::path& p);
    /// Checks if the given file status or path corresponds to a file of type other type. That is, the file exists, but is neither regular file, nor directory nor a symlink.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/is_other)
    bool is_other(const std::filesystem::path& p, std::error_code& ec);
    /// Checks if the given file status or path corresponds to a regular file.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/is_regular_file)
    bool is_regular_file(std::filesystem::file_status s);
    /// Checks if the given file status or path corresponds to a regular file.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/is_regular_file)
    bool is_regular_file(const std::filesystem::path& p);
    /// Checks if the given file status or path corresponds to a regular file.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/is_regular_file)
    bool is_regular_file(const std::filesystem::path& p, std::error_code& ec);
    /// Checks if the given file status or path corresponds to a named IPC socket, as if determined by the POSIX S_IFSOCK.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/is_socket)
    bool is_socket(std::filesystem::file_status s);
    /// Checks if the given file status or path corresponds to a named IPC socket, as if determined by the POSIX S_IFSOCK.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/is_socket)
    bool is_socket(const std::filesystem::path& p);
    /// Checks if the given file status or path corresponds to a named IPC socket, as if determined by the POSIX S_IFSOCK.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/is_socket)
    bool is_socket(const std::filesystem::path& p, std::error_code& ec);
    /// Checks if the given file status or path corresponds to a symbolic link, as if determined by the POSIX S_IFLNK.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/is_symlink)
    bool is_symlink(std::filesystem::file_status s);
    /// Checks if the given file status or path corresponds to a symbolic link, as if determined by the POSIX S_IFLNK.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/is_symlink)
    bool is_symlink(const std::filesystem::path& p);
    /// Checks if the given file status or path corresponds to a symbolic link, as if determined by the POSIX S_IFLNK.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/is_symlink)
    bool is_symlink(const std::filesystem::path& p, std::error_code& ec);
    /// 1,2) Returns the time of the last modification of p, determined as if by accessing the member st_mtime of the POSIX stat (symlinks are followed). The non-throwing overload returns file_time_type::min() on errors.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/last_write_time)
    std::filesystem::file_time_type last_write_time(const std::filesystem::path& p);
    /// 1,2) Returns the time of the last modification of p, determined as if by accessing the member st_mtime of the POSIX stat (symlinks are followed). The non-throwing overload returns file_time_type::min() on errors.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/last_write_time)
    std::filesystem::file_time_type last_write_time(const std::filesystem::path& p, std::error_code& ec);
    /// 1,2) Returns the time of the last modification of p, determined as if by accessing the member st_mtime of the POSIX stat (symlinks are followed). The non-throwing overload returns file_time_type::min() on errors.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/last_write_time)
    void last_write_time(const std::filesystem::path& p, std::filesystem::file_time_type new_time);
    /// 1,2) Returns the time of the last modification of p, determined as if by accessing the member st_mtime of the POSIX stat (symlinks are followed). The non-throwing overload returns file_time_type::min() on errors.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/last_write_time)
    void last_write_time(const std::filesystem::path& p, std::filesystem::file_time_type new_time, std::error_code& ec);
    /// Objects of type path represent paths on a filesystem. Only syntactic aspects of paths are handled: the pathname may represent a non-existing path or even one that is not allowed to exist on the current file system or OS.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path)
    class path {
      /// If p.is_absolute() || (p.has_root_name() && p.root_name() != root_name()), then replaces the current path with p as if by operator=(p) and finishes.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/append)
      path& append(const Source& source);
      /// If p.is_absolute() || (p.has_root_name() && p.root_name() != root_name()), then replaces the current path with p as if by operator=(p) and finishes.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/append)
      path& append(InputIt first, InputIt last);
      /// Replaces the contents to the path object by a new pathname constructed from the given character sequence.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/assign)
      path& assign(string_type&& source);
      /// Replaces the contents to the path object by a new pathname constructed from the given character sequence.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/assign)
      path& assign(const Source& source);
      /// Replaces the contents to the path object by a new pathname constructed from the given character sequence.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/assign)
      path& assign(InputIt first, InputIt last);
      /// Returns an iterator to the first element of the path. If the path is empty, the returned iterator is equal to end().
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/begin)
      iterator begin();
      /// Accesses the native path name as a character string.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/native)
      const value_type* c_str();
      /// Clears the stored pathname. empty() is true after the call.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/clear)
      void clear();
      /// Compares the lexical representations of the path and another path.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/compare)
      int compare(const path& p);
      /// Compares the lexical representations of the path and another path.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/compare)
      int compare(const string_type& str);
      /// Compares the lexical representations of the path and another path.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/compare)
      int compare(const value_type* s);
      /// Concatenates the current path and the argument
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/concat)
      path& concat(const Source& source);
      /// Concatenates the current path and the argument
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/concat)
      path& concat(InputIt first, InputIt last);
      /// Checks if the path in generic format is empty.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/empty)
      bool empty();
      /// Returns an iterator to the first element of the path. If the path is empty, the returned iterator is equal to end().
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/begin)
      iterator end();
      /// Returns the extension of the filename component of the generic-format view of *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/extension)
      path extension();
      /// Returns the generic-format filename component of the path.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/filename)
      path filename();
      /// Returns the internal pathname in generic pathname format, converted to specific string type. Conversion, if any, is specified as follows:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/generic_string)
      std::basic_string<CharT,Traits,Alloc> generic_string(const Alloc& a = Alloc());
      /// Returns the internal pathname in generic pathname format, converted to specific string type. Conversion, if any, is specified as follows:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/generic_string)
      std::string generic_string();
      /// Returns the internal pathname in generic pathname format, converted to specific string type. Conversion, if any, is specified as follows:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/generic_string)
      std::u16string generic_u16string();
      /// Returns the internal pathname in generic pathname format, converted to specific string type. Conversion, if any, is specified as follows:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/generic_string)
      std::u32string generic_u32string();
      /// Returns the internal pathname in generic pathname format, converted to specific string type. Conversion, if any, is specified as follows:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/generic_string)
      std::string generic_u8string();
      /// Returns the internal pathname in generic pathname format, converted to specific string type. Conversion, if any, is specified as follows:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/generic_string)
      std::wstring generic_wstring();
      /// Checks whether the path contains the corresponding path element.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/has_path)
      bool has_extension();
      /// Checks whether the path contains the corresponding path element.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/has_path)
      bool has_filename();
      /// Checks whether the path contains the corresponding path element.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/has_path)
      bool has_parent_path();
      /// Checks whether the path contains the corresponding path element.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/has_path)
      bool has_relative_path();
      /// Checks whether the path contains the corresponding path element.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/has_path)
      bool has_root_directory();
      /// Checks whether the path contains the corresponding path element.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/has_path)
      bool has_root_name();
      /// Checks whether the path contains the corresponding path element.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/has_path)
      bool has_root_path();
      /// Checks whether the path contains the corresponding path element.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/has_path)
      bool has_stem();
      /// Checks whether the path is absolute or relative. An absolute path is a path that unambiguously identifies the location of a file without reference to an additional starting location. The first version returns true if the path, in native format, is absolute, false otherwise; the second version the other way round.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/is_absrel)
      bool is_absolute();
      /// Checks whether the path is absolute or relative. An absolute path is a path that unambiguously identifies the location of a file without reference to an additional starting location. The first version returns true if the path, in native format, is absolute, false otherwise; the second version the other way round.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/is_absrel)
      bool is_relative();
      /// Returns *this converted to normal form in its generic format.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/lexically_normal)
      path lexically_normal();
      /// Returns *this converted to normal form in its generic format.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/lexically_normal)
      path lexically_proximate(const path& base);
      /// Returns *this converted to normal form in its generic format.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/lexically_normal)
      path lexically_relative(const path& base);
      /// Converts all directory separators in the generic-format view of the path to the preferred directory separator.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/make_preferred)
      path& make_preferred();
      /// Accesses the native path name as a character string.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/native)
      const string_type& native();
      /// Returns the path to the parent directory.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/parent_path)
      path parent_path();
      /// Returns path relative to root-path, that is, a pathname composed of every generic-format component of *this after root-path. If *this is an empty path, returns an empty path.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/relative_path)
      path relative_path();
      /// Removes a single generic-format filename component (as returned by filename) from the given generic-format path.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/remove_filename)
      path& remove_filename();
      /// Replaces the extension with replacement or removes it when the default value of replacement is used.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/replace_extension)
      path& replace_extension(const path& replacement = path());
      /// Replaces a single filename component with replacement.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/replace_filename)
      path& replace_filename(const path& replacement);
      /// Returns the root directory of the generic-format path. If the path (in generic format) does not include root directory, returns path().
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/root_directory)
      path root_directory();
      /// Returns the root name of the generic-format path. If the path (in generic format) does not include root name, returns path().
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/root_name)
      path root_name();
      /// Returns the root path of the path. If the path does not include root path, returns path().
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/root_path)
      path root_path();
      /// Returns the filename identified by the generic-format path stripped of its extension.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/stem)
      path stem();
      /// Returns the internal pathname in native pathname format, converted to specific string type. Conversion, if any, is performed as follows:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/string)
      std::basic_string<CharT,Traits,Alloc> string(const Alloc& a = Alloc());
      /// Returns the internal pathname in native pathname format, converted to specific string type. Conversion, if any, is performed as follows:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/string)
      std::string string();
      /// Swaps the contents (both native and generic format) of *this and other.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/swap)
      void swap(path& other);
      /// Returns the internal pathname in native pathname format, converted to specific string type. Conversion, if any, is performed as follows:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/string)
      std::u16string u16string();
      /// Returns the internal pathname in native pathname format, converted to specific string type. Conversion, if any, is performed as follows:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/string)
      std::u32string u32string();
      /// Returns the internal pathname in native pathname format, converted to specific string type. Conversion, if any, is performed as follows:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/string)
      std::string u8string();
      /// Returns the internal pathname in native pathname format, converted to specific string type. Conversion, if any, is performed as follows:
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/string)
      std::wstring wstring();
    };
    /// This type represents available options that control the behavior of the function std::filesystem::permissions().
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/perm_options)
    class perm_options {
    };
    /// Changes access permissions of the file to which p resolves, as if by POSIX fchmodat. Symlinks are followed unless perm_options::nofollow is set in opts.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/permissions)
    void permissions(const std::filesystem::path& p, std::filesystem::perms prms, std::filesystem::perm_options opts = perm_options::replace);
    /// Changes access permissions of the file to which p resolves, as if by POSIX fchmodat. Symlinks are followed unless perm_options::nofollow is set in opts.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/permissions)
    void permissions(const std::filesystem::path& p, std::filesystem::perms prms, std::error_code& ec);
    /// Changes access permissions of the file to which p resolves, as if by POSIX fchmodat. Symlinks are followed unless perm_options::nofollow is set in opts.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/permissions)
    void permissions(const std::filesystem::path& p, std::filesystem::perms prms, std::filesystem::perm_options opts, std::error_code& ec);
    /// This type represents file access permissions.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/perms)
    class perms {
    };
    /// Returns relative(p, current_path(), ec).
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/relative)
    path proximate(const std::filesystem::path& p, std::error_code& ec);
    /// Returns relative(p, current_path(), ec).
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/relative)
    path proximate(const std::filesystem::path& p, const std::filesystem::path& base = std::filesystem::current_path());
    /// Returns relative(p, current_path(), ec).
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/relative)
    path proximate(const std::filesystem::path& p, const std::filesystem::path& base, std::error_code& ec);
    /// If the path p refers to a symbolic link, returns a new path object which refers to the target of that symbolic link.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/read_symlink)
    std::filesystem::path read_symlink(const std::filesystem::path& p);
    /// If the path p refers to a symbolic link, returns a new path object which refers to the target of that symbolic link.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/read_symlink)
    std::filesystem::path read_symlink(const std::filesystem::path& p, std::error_code& ec);
    /// recursive_directory_iterator is a LegacyInputIterator that iterates over the directory_entry elements of a directory, and, recursively, over the entries of all subdirectories. The iteration order is unspecified, except that each directory entry is visited only once.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/recursive_directory_iterator)
    class recursive_directory_iterator {
      /// Returns the number of directories from the starting directory to the currently iterated directory, i.e. the current depth of the directory hierarchy.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/recursive_directory_iterator/depth)
      int depth();
      /// Disables recursion to the currently referred subdirectory, if any.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/recursive_directory_iterator/disable_recursion_pending)
      void disable_recursion_pending();
      /// Advances the iterator to the next entry. Invalidates all copies of the previous value of *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/recursive_directory_iterator/increment)
      recursive_directory_iterator& increment(std::error_code& ec);
      /// Returns the options that affect the directory iteration. The options can only be supplied when constructing the directory iterator.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/recursive_directory_iterator/options)
      std::filesystem::directory_options options();
      /// Moves the iterator one level up in the directory hierarchy. Invalidates all copies of the previous value of *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/recursive_directory_iterator/pop)
      void pop();
      /// Moves the iterator one level up in the directory hierarchy. Invalidates all copies of the previous value of *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/recursive_directory_iterator/pop)
      void pop(std::error_code& ec);
      /// Returns true if the next increment will cause the directory currently referred to by *this to be iterated into.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/recursive_directory_iterator/recursion_pending)
      bool recursion_pending();
    };
    /// Returns relative(p, current_path(), ec).
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/relative)
    path relative(const std::filesystem::path& p, std::error_code& ec);
    /// Returns relative(p, current_path(), ec).
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/relative)
    path relative(const std::filesystem::path& p, const std::filesystem::path& base = std::filesystem::current_path());
    /// Returns relative(p, current_path(), ec).
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/relative)
    path relative(const std::filesystem::path& p, const std::filesystem::path& base, std::error_code& ec);
    /// 1,2) The file or empty directory identified by the path p is deleted as if by the POSIX remove. Symlinks are not followed (symlink is removed, not its target).
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/remove)
    bool remove(const std::filesystem::path& p);
    /// 1,2) The file or empty directory identified by the path p is deleted as if by the POSIX remove. Symlinks are not followed (symlink is removed, not its target).
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/remove)
    bool remove(const std::filesystem::path& p, std::error_code& ec);
    /// 1,2) The file or empty directory identified by the path p is deleted as if by the POSIX remove. Symlinks are not followed (symlink is removed, not its target).
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/remove)
    std::uintmax_t remove_all(const std::filesystem::path& p);
    /// 1,2) The file or empty directory identified by the path p is deleted as if by the POSIX remove. Symlinks are not followed (symlink is removed, not its target).
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/remove)
    std::uintmax_t remove_all(const std::filesystem::path& p, std::error_code& ec);
    /// Moves or renames the filesystem object identified by old_p to new_p as if by the POSIX rename:
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/rename)
    void rename(const std::filesystem::path& old_p, const std::filesystem::path& new_p);
    /// Moves or renames the filesystem object identified by old_p to new_p as if by the POSIX rename:
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/rename)
    void rename(const std::filesystem::path& old_p, const std::filesystem::path& new_p, std::error_code& ec);
    /// Changes the size of the regular file named by p as if by POSIX truncate: if the file size was previously larger than new_size, the remainder of the file is discarded. If the file was previously smaller than new_size, the file size is increased and the new area appears as if zero-filled.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/resize_file)
    void resize_file(const std::filesystem::path& p, std::uintmax_t new_size);
    /// Changes the size of the regular file named by p as if by POSIX truncate: if the file size was previously larger than new_size, the remainder of the file is discarded. If the file was previously smaller than new_size, the file size is increased and the new area appears as if zero-filled.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/resize_file)
    void resize_file(const std::filesystem::path& p, std::uintmax_t new_size, std::error_code& ec);
    /// Determines the information about the filesystem on which the pathname p is located, as if by POSIX statvfs.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/space)
    std::filesystem::space_info space(const std::filesystem::path& p);
    /// Determines the information about the filesystem on which the pathname p is located, as if by POSIX statvfs.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/space)
    std::filesystem::space_info space(const std::filesystem::path& p, std::error_code& ec);
    /// Represents the filesystem information as determined by filesystem::space.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/space_info)
    class space_info {
      /// Represents the filesystem information as determined by filesystem::space.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/space_info)
      extern auto available;
      /// Represents the filesystem information as determined by filesystem::space.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/space_info)
      extern auto capacity;
      /// Represents the filesystem information as determined by filesystem::space.
      /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/space_info)
      extern auto free;
    };
    /// 1,2) Determines the type and attributes of the filesystem object identified by p as if by POSIX stat (symlinks are followed to their targets). 
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/status)
    std::filesystem::file_status status(const std::filesystem::path& p);
    /// 1,2) Determines the type and attributes of the filesystem object identified by p as if by POSIX stat (symlinks are followed to their targets). 
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/status)
    std::filesystem::file_status status(const std::filesystem::path& p, std::error_code& ec);
    /// Checks if the given file status is known, equivalent to s.type() != file_type::none.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/status_known)
    bool status_known(std::filesystem::file_status s);
    /// 1,2) Determines the type and attributes of the filesystem object identified by p as if by POSIX stat (symlinks are followed to their targets). 
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/status)
    std::filesystem::file_status symlink_status(const std::filesystem::path& p);
    /// 1,2) Determines the type and attributes of the filesystem object identified by p as if by POSIX stat (symlinks are followed to their targets). 
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/status)
    std::filesystem::file_status symlink_status(const std::filesystem::path& p, std::error_code& ec);
    /// Returns the directory location suitable for temporary files.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/temp_directory_path)
    path temp_directory_path();
    /// Returns the directory location suitable for temporary files.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/temp_directory_path)
    path temp_directory_path(std::error_code& ec);
    /// Constructs a path p from a UTF-8 encoded sequence of chars or char8_ts(since C++20), supplied either as an std::string, or as std::string_view, or as a null-terminated multibyte string, or as a [first, last) iterator pair.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/u8path)
    std::filesystem::path u8path(const Source& source);
    /// Constructs a path p from a UTF-8 encoded sequence of chars or char8_ts(since C++20), supplied either as an std::string, or as std::string_view, or as a null-terminated multibyte string, or as a [first, last) iterator pair.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/path/u8path)
    std::filesystem::path u8path(InputIt first, InputIt last);
    /// 1,2) Converts path p to a canonical absolute path, i.e. an absolute path that has no dot, dot-dot elements or symbolic links in its generic format representation. If p is not an absolute path, the function behaves as if it is first made absolute by std::filesystem::absolute(p). The path p must exist.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/canonical)
    path weakly_canonical(const std::filesystem::path& p);
    /// 1,2) Converts path p to a canonical absolute path, i.e. an absolute path that has no dot, dot-dot elements or symbolic links in its generic format representation. If p is not an absolute path, the function behaves as if it is first made absolute by std::filesystem::absolute(p). The path p must exist.
    /// [cppreference](https://en.cppreference.com/w/cpp/filesystem/canonical)
    path weakly_canonical(const std::filesystem::path& p, std::error_code& ec);
  }
}
