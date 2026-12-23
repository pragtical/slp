// compiles and runs lobster source, sandboxed from the current program (in its own VM). the argument is a string of code. returns the return value of the program as a string, with an error string as second return value, or nil if none. using parse_data(), two program can communicate more complex data structures even if they don't have the same version of struct definitions. max_errors is how many errors are collected (in the error string, one per line) before giving up, default 1.
def compile_run_code(code: string, args: [string], max_errors: int = 1) -> string, string?:

// same as compile_run_code(), only now you pass a filename.
def compile_run_file(filename: string, args: [string]) -> string, string?:

// compiles and runs C source code using the built-in C compiler (available in JIT mode only). the code must contain a main() function, which will be called. input must be a string, whose (mutable) contents are available to the C code thru input_buf() and input_len() (in bytes). additionally available: output_buf(ptr, len) to return a buffer allocated thru malloc/realloc as a string (ownership is transferred, do not free), and further malloc/realloc/free/memcpy/memmove/memset/strlen. all these are pre-declared. returns the output as a string (or nil if output_buf() was never called), plus an error string as second return value (nil if none). note the C code can also modify the input buffer in-place as a way to return data.
def compile_run_c_code(code: string, input: string) -> string?, string?:
