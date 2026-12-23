/// Qualify names in `std` after including `<debugging>`.
namespace std {
  /// Unconditional breakpoint: Attempts to temporarily stop program execution and pass control to the debugger, regardless of whether the presence of a debugger can be detected. The behavior of this function is implementation-defined.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/breakpoint)
  void breakpoint();
  /// Conditional breakpoint: attempts to temporarily halt the execution of the program and transfer control to the debugger if it were able to determine that the debugger is present. Acts as a no-op otherwise.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/breakpoint_if_debugging)
  void breakpoint_if_debugging();
  /// Attempts to determine if the program is being executed with debugger present.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/is_debugger_present)
  bool is_debugger_present();
}
