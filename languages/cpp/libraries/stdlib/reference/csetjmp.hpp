/// Qualify names in `std` after including `<csetjmp>`.
namespace std {
  /// The std::jmp_buf type is an array type suitable for storing information to restore a calling environment. The stored information is sufficient to restore execution at the correct block of the program and invocation of that block. The state of floating-point status flags, or open files, or any other data is not stored in an object of type std::jmp_buf.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/program/jmp_buf)
  class jmp_buf {
  };
  /// Loads the execution context env saved by a previous call to setjmp. This function does not return. Control is transferred to the call site of the macro setjmp that set up env. That setjmp then returns the value, passed as the status.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/program/longjmp)
  void longjmp(std::jmp_buf env, int status);
}
