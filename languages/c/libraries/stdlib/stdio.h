/// Delete the named file. A zero result means success. Inspect `errno` after a failure.
int remove(const char *filename);
/// Move a file from the old path to the new one. Check for a nonzero result before using
/// the new path.
int rename(const char *old_name, const char *new_name);
/// Open a temporary binary update stream. Closing it also removes the file.
FILE * tmpfile(void);
/// Produce a candidate temporary name. Another process can claim the name before use.
/// Prefer `tmpfile` for a temporary stream.
char * tmpnam(char *buffer);

/// Close a stream and flush buffered output.
int fclose(FILE *stream);

/// Write any buffered output for a stream.
int fflush(FILE *stream);

/// Open a file in the requested mode. Returns a stream or a null pointer on failure.
FILE * fopen(const char *filename, const char *mode);
/// Reopen a stream on another file. For example, use `freopen("log", "w", stdout)` to
/// redirect normal output.
FILE * freopen(const char *filename, const char *mode, FILE *stream);
/// Set buffering before any other operation on the stream. A null buffer disables
/// buffering.
void setbuf(FILE *stream, char *buffer);
/// Select full, line or no buffering before performing I/O. Keep a supplied buffer alive
/// until the stream closes.
int setvbuf(FILE *stream, char *buffer, int mode, size_t size);

/// Write formatted text to a stream.
int fprintf(FILE *stream, const char *format, ...);

/// Write formatted text to standard output. Returns the character count or a negative value on error.
int printf(const char *format, ...);

/// Format text into a bounded buffer. Returns the length that would have been written, excluding the terminator.
int snprintf(char *buffer, size_t size, const char *format, ...);

/// Format text into a buffer that must be large enough for the entire result.
int sprintf(char *buffer, const char *format, ...);
/// Parse input according to a format string. Check the count of successful assignments
/// before using any output variables.
int fscanf(FILE *stream, const char *format, ...);

/// Read formatted input from standard input.
int scanf(const char *format, ...);
/// Parse input according to a format string. Check the count of successful assignments
/// before using any output variables.
int sscanf(const char *buffer, const char *format, ...);
/// Format arguments from a `va_list`. Make a `va_copy` before the call if the arguments
/// must be traversed again.
int vfprintf(FILE *stream, const char *format, va_list args);
/// Format arguments from a `va_list`. Make a `va_copy` before the call if the arguments
/// must be traversed again.
int vprintf(const char *format, va_list args);
/// Format arguments from a `va_list`. Make a `va_copy` before the call if the arguments
/// must be traversed again.
int vsnprintf(char *buffer, size_t size, const char *format, va_list args);
/// Format arguments from a `va_list`. Make a `va_copy` before the call if the arguments
/// must be traversed again.
int vsprintf(char *buffer, const char *format, va_list args);
/// Parse input according to a format string. Check the count of successful assignments
/// before using any output variables.
int vfscanf(FILE *stream, const char *format, va_list args);
/// Parse input according to a format string. Check the count of successful assignments
/// before using any output variables.
int vscanf(const char *format, va_list args);
/// Parse input according to a format string. Check the count of successful assignments
/// before using any output variables.
int vsscanf(const char *buffer, const char *format, va_list args);
/// Read one byte as an `int`. Compare with `EOF` before converting to `char`.
int fgetc(FILE *stream);

/// Read at most size minus one characters and terminate the string on success.
char * fgets(char *buffer, int size, FILE *stream);
/// Write one character to the stream. Compare the result with `EOF` to detect failure.
int fputc(int ch, FILE *stream);
/// Write a null-terminated string without adding a newline. A negative result indicates an
/// error.
int fputs(const char *text, FILE *stream);
/// Read one byte as an `int`. Compare with `EOF` before converting to `char`.
int getc(FILE *stream);
/// Read the next byte from `stdin`. Keep the result in an `int` so it can represent `EOF`.
int getchar(void);
/// Write one character to the stream. Compare the result with `EOF` to detect failure.
int putc(int ch, FILE *stream);
/// Write one character to `stdout`. For example, `putchar('\n')` ends a line.
int putchar(int ch);

/// Write a string followed by a newline to standard output.
int puts(const char *text);
/// Push a character back onto an input stream for the next read. Only one character of
/// pushback is guaranteed.
int ungetc(int ch, FILE *stream);

/// Read elements from a stream. Returns the number of complete elements read.
size_t fread(void *buffer, size_t size, size_t count, FILE *stream);

/// Write elements to a stream. Returns the number of complete elements written.
size_t fwrite(const void *buffer, size_t size, size_t count, FILE *stream);
/// Save a stream position in `*pos`. Restore it with `fsetpos` on the same file.
int fgetpos(FILE *stream, fpos_t *position);
/// Move relative to `SEEK_SET`, `SEEK_CUR` or `SEEK_END`. Check the result before reading
/// again.
int fseek(FILE *stream, long offset, int origin);
/// Restore a position captured by `fgetpos`. A successful seek also clears the end-of-file
/// indicator.
int fsetpos(FILE *stream, const fpos_t *position);
/// Record the current file position. Check for `-1L` before reusing the value with `fseek`.
long ftell(FILE *stream);
/// Return to the beginning of the file and clear the stream’s error and end-of-file
/// indicators.
void rewind(FILE *stream);
/// Reset both error and end-of-file indicators on an open stream.
void clearerr(FILE *stream);
/// Check whether a previous read encountered end of input. Test the read operation itself
/// in a loop.
int feof(FILE *stream);
/// Test the stream error indicator after a failed read or write. Use `clearerr` to reset
/// it.
int ferror(FILE *stream);
/// Write a prefix and an explanation of the current `errno` to `stderr`. Call immediately
/// after a failure.
void perror(const char *prefix);
/// Standard input stream. Use `fgets(line, sizeof line, stdin)` to read a bounded line.
extern FILE * stdin;
/// Standard output stream used by `printf`. Flush before waiting for input when a prompt
/// has no newline.
extern FILE * stdout;
/// Standard error stream. Send diagnostics here so redirected program output remains
/// usable.
extern FILE * stderr;
/// Stream object managed by the C library. Retain the pointer returned by `fopen` and
/// release it with `fclose`.
typedef struct FILE FILE;
/// Opaque stream position for use with `fgetpos` and `fsetpos`.
typedef struct fpos_t fpos_t;
/// Sentinel for read failure or end of input. Store the result of `getc` in an `int` for
/// comparison.
#define EOF
/// Default size in bytes for a stream buffer passed to `setbuf`.
#define BUFSIZ
/// Interpret a seek offset relative to the beginning of the file.
#define SEEK_SET
/// Apply the seek offset to the current stream position.
#define SEEK_CUR
/// Interpret a seek offset relative to the end of a file that supports seeking from the
/// end.
#define SEEK_END
