/// Size in bytes of a character array that can hold the longest supported file name including its terminator.
#define FILENAME_MAX

/// Minimum number of streams that the implementation guarantees can be open at once.
#define FOPEN_MAX

/// Creates a unique valid file name (no longer than L_tmpnam in length) and stores it in character string pointed to by filename. The function is capable of generating up to TMP_MAX of unique filenames, but some or all of them may be in use in the filesystem and thus not suitable return values.
/// [cppreference](https://en.cppreference.com/w/c/io/tmpnam)
#define L_tmpnam

/// Creates a unique valid file name (no longer than L_tmpnam in length) and stores it in character string pointed to by filename. The function is capable of generating up to TMP_MAX of unique filenames, but some or all of them may be in use in the filesystem and thus not suitable return values.
/// [cppreference](https://en.cppreference.com/w/c/io/tmpnam)
#define TMP_MAX

/// Changes the buffering mode of the given file stream stream as indicated by the argument mode. In addition,
/// [cppreference](https://en.cppreference.com/w/c/io/setvbuf)
#define _IOFBF

/// Changes the buffering mode of the given file stream stream as indicated by the argument mode. In addition,
/// [cppreference](https://en.cppreference.com/w/c/io/setvbuf)
#define _IOLBF

/// Changes the buffering mode of the given file stream stream as indicated by the argument mode. In addition,
/// [cppreference](https://en.cppreference.com/w/c/io/setvbuf)
#define _IONBF
