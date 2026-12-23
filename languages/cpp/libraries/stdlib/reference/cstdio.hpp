/// Include `<cstdio>` to use `BUFSIZ`.
#define BUFSIZ
/// Include `<cstdio>` to use `EOF`.
#define EOF
/// Include `<cstdio>` to use `FILE`.
#define FILE
/// Include `<cstdio>` to use `FILENAME_MAX`.
#define FILENAME_MAX
/// Include `<cstdio>` to use `FOPEN_MAX`.
#define FOPEN_MAX
/// Include `<cstdio>` to use `SEEK_CUR`.
#define SEEK_CUR
/// Include `<cstdio>` to use `SEEK_END`.
#define SEEK_END
/// Include `<cstdio>` to use `SEEK_SET`.
#define SEEK_SET
/// Include `<cstdio>` to use `TMP_MAX`.
#define TMP_MAX
/// Include `<cstdio>` to use `_IOFBF`.
#define _IOFBF
/// Include `<cstdio>` to use `_IOLBF`.
#define _IOLBF
/// Include `<cstdio>` to use `_IONBF`.
#define _IONBF
/// Qualify names in `std` after including `<cstdio>`.
namespace std {
  /// Each std::FILE object denotes a C stream.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/FILE)
  class FILE {
  };
  /// Resets the error flags and the EOF indicator for the given file stream.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/clearerr)
  void clearerr(std::FILE* stream);
  /// Closes the given file stream. Any unwritten buffered data are flushed to the OS. Any unread buffered data are discarded.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fclose)
  int fclose(std::FILE* stream);
  /// Checks if the end of the given file stream has been reached.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/feof)
  int feof(std::FILE* stream);
  /// Checks the given stream for errors.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/ferror)
  int ferror(std::FILE* stream);
  /// For output streams (and for update streams on which the last operation was output), writes any unwritten data from the stream's buffer to the associated output device.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fflush)
  int fflush(std::FILE* stream);
  /// Reads the next character from the given input stream.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fgetc)
  int fgetc(std::FILE* stream);
  /// Obtains the file position indicator and the current parse state (if any) for the file stream stream and stores them in the object pointed to by pos. The value stored is only meaningful as the input to std::fsetpos.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fgetpos)
  int fgetpos(std::FILE* stream, std::fpos_t* pos);
  /// Reads at most count - 1 characters from the given file stream and stores them in the character array pointed to by str. 
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fgets)
  char* fgets(char* str, int count, std::FILE* stream);
  /// Opens a file indicated by filename and returns a file stream associated with that file. mode is used to determine the file access mode.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fopen)
  std::FILE* fopen(const char* filename, const char* mode);
  /// std::fpos_t is a non-array complete object type, can be used to store (by std::fgetpos) and restore (by std::fsetpos) the position and multibyte parser state (if any) for a C stream.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fpos_t)
  class fpos_t {
  };
  /// Loads the data from the given locations, converts them to character string equivalents and writes the results to a variety of sinks.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fprintf)
  int fprintf(std::FILE* stream, const char* format, ...);
  /// Writes a character ch to the given output stream stream.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fputc)
  int fputc(int ch, std::FILE* stream);
  /// Writes every character from the null-terminated string str to the output stream stream, as if by repeatedly executing std::fputc.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fputs)
  int fputs(const char* str, std::FILE* stream);
  /// Reads up to count objects into the array buffer from the given input stream stream as if by calling std::fgetc size times for each object, and storing the results, in the order obtained, into the successive positions of buffer, which is reinterpreted as an array of unsigned char. 
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fread)
  std::size_t fread(void* buffer, std::size_t size, std::size_t count, std::FILE* stream);
  /// First, attempts to close the file associated with stream, ignoring any errors. 
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/freopen)
  std::FILE* freopen(const char* filename, const char* mode, std::FILE* stream);
  /// Reads data from a variety of sources, interprets it according to format and stores the results into given locations.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fscanf)
  int fscanf(std::FILE* stream, const char* format, ...);
  /// Sets the file position indicator for the file stream stream.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fseek)
  int fseek(std::FILE* stream, long offset, int origin);
  /// Sets the file position indicator and the multibyte parsing state (if any) for the C file stream stream according to the value pointed to by pos.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fsetpos)
  int fsetpos(std::FILE* stream, const std::fpos_t* pos);
  /// Returns the current value of the file position indicator for the file stream stream.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/ftell)
  long ftell(std::FILE* stream);
  /// Writes up to count binary objects from the given array buffer to the output stream stream. 
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fwrite)
  std::size_t fwrite(const void* buffer, std::size_t size, std::size_t count, std::FILE* stream);
  /// Reads the next character from the given input stream.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fgetc)
  auto getc(...);
  /// Reads the next character from stdin.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/getchar)
  int getchar();
  /// Reads stdin into given character string until a newline character is found or end-of-file occurs.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/gets)
  char* gets(char* str);
  /// Prints a textual description of the error code currently stored in the system variable errno to stderr.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/perror)
  void perror(const char *s);
  /// Loads the data from the given locations, converts them to character string equivalents and writes the results to a variety of sinks.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fprintf)
  int printf(const char* format, ...);
  /// Writes a character ch to the given output stream stream.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fputc)
  auto putc(...);
  /// Writes a character ch to stdout. Internally, the character is converted to unsigned char just before being written.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/putchar)
  int putchar(int ch);
  /// Writes every character from the null-terminated string str and one additional newline character '\n' to the output stream stdout, as if by repeatedly executing std::fputc.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/puts)
  int puts(const char *str);
  /// Changes the filename of a file. The file is identified by character string pointed to by old_filename. The new filename is identified by character string pointed to by new_filename.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/rename)
  int rename(const char* old_filename, const char* new_filename);
  /// Moves the file position indicator to the beginning of the given file stream.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/rewind)
  void rewind(std::FILE* stream);
  /// Reads data from a variety of sources, interprets it according to format and stores the results into given locations.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fscanf)
  int scanf(const char* format, ...);
  /// Sets the internal buffer to use for I/O operations performed on the C stream stream.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/setbuf)
  void setbuf(std::FILE* stream, char* buffer);
  /// Changes the buffering mode of the given file stream stream as indicated by the argument mode. In addition,
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/setvbuf)
  int setvbuf(std::FILE* stream, char* buffer, int mode, std::size_t size);
  /// Loads the data from the given locations, converts them to character string equivalents and writes the results to a variety of sinks.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fprintf)
  int snprintf(char* buffer, std::size_t buf_size, const char* format, ...);
  /// Loads the data from the given locations, converts them to character string equivalents and writes the results to a variety of sinks.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fprintf)
  int sprintf(char* buffer, const char* format, ...);
  /// Reads data from a variety of sources, interprets it according to format and stores the results into given locations.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fscanf)
  int sscanf(const char* buffer, const char* format, ...);
  /// Creates and opens a temporary file with a unique auto-generated filename.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/tmpfile)
  std::FILE* tmpfile();
  /// Creates a unique filename that does not name a currently existing file, and stores it in the character string pointed to by filename. The function is capable of generating up to TMP_MAX of unique filenames, but some or all of them may already be in use, and thus not suitable return values.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/tmpnam)
  char* tmpnam(char* filename);
  /// If ch does not equal EOF, pushes the character ch (reinterpreted as unsigned char) into the input buffer associated with the stream stream in such a manner than subsequent read operation from stream will retrieve that character. The external device associated with the stream is not modified.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/ungetc)
  int ungetc(int ch, std::FILE *stream);
  /// Loads the data from the locations, defined by vlist, converts them to character string equivalents and writes the results to a variety of sinks.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/vfprintf)
  int vfprintf(std::FILE* stream, const char* format, std::va_list vlist);
  /// Reads data from a variety of sources, interprets it according to format and stores the results into locations defined by vlist.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/vfscanf)
  int vfscanf(std::FILE* stream, const char* format, std::va_list vlist);
  /// Loads the data from the locations, defined by vlist, converts them to character string equivalents and writes the results to a variety of sinks.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/vfprintf)
  int vprintf(const char* format, std::va_list vlist);
  /// Reads data from a variety of sources, interprets it according to format and stores the results into locations defined by vlist.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/vfscanf)
  int vscanf(const char* format, std::va_list vlist);
  /// Loads the data from the locations, defined by vlist, converts them to character string equivalents and writes the results to a variety of sinks.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/vfprintf)
  int vsnprintf(char* buffer, std::size_t buf_size, const char* format, std::va_list vlist);
  /// Loads the data from the locations, defined by vlist, converts them to character string equivalents and writes the results to a variety of sinks.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/vfprintf)
  int vsprintf(char* buffer, const char* format, std::va_list vlist);
  /// Reads data from a variety of sources, interprets it according to format and stores the results into locations defined by vlist.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/vfscanf)
  int vsscanf(const char* buffer, const char* format, std::va_list vlist);
}
