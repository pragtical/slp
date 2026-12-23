/// Each of the above macro constants expands to an integer constant expression with distinct values, which represent different signals sent to the program.
/// [cppreference](https://en.cppreference.com/w/cpp/utility/program/SIG_types)
#define SIGABRT
/// Each of the above macro constants expands to an integer constant expression with distinct values, which represent different signals sent to the program.
/// [cppreference](https://en.cppreference.com/w/cpp/utility/program/SIG_types)
#define SIGFPE
/// Each of the above macro constants expands to an integer constant expression with distinct values, which represent different signals sent to the program.
/// [cppreference](https://en.cppreference.com/w/cpp/utility/program/SIG_types)
#define SIGILL
/// Each of the above macro constants expands to an integer constant expression with distinct values, which represent different signals sent to the program.
/// [cppreference](https://en.cppreference.com/w/cpp/utility/program/SIG_types)
#define SIGINT
/// Each of the above macro constants expands to an integer constant expression with distinct values, which represent different signals sent to the program.
/// [cppreference](https://en.cppreference.com/w/cpp/utility/program/SIG_types)
#define SIGSEGV
/// Each of the above macro constants expands to an integer constant expression with distinct values, which represent different signals sent to the program.
/// [cppreference](https://en.cppreference.com/w/cpp/utility/program/SIG_types)
#define SIGTERM
/// The SIG_DFL and SIG_IGN macros expand into integral expressions that are not equal to an address of any function. The macros define signal handling strategies for std::signal() function.
/// [cppreference](https://en.cppreference.com/w/cpp/utility/program/SIG_strategies)
#define SIG_DFL
/// A value of type void (*)(int). When returned by std::signal, indicates that an error has occurred.
/// [cppreference](https://en.cppreference.com/w/cpp/utility/program/SIG_ERR)
#define SIG_ERR
/// The SIG_DFL and SIG_IGN macros expand into integral expressions that are not equal to an address of any function. The macros define signal handling strategies for std::signal() function.
/// [cppreference](https://en.cppreference.com/w/cpp/utility/program/SIG_strategies)
#define SIG_IGN
/// Qualify names in `std` after including `<csignal>`.
namespace std {
  /// Sends signal sig to the program. The signal handler (specified using the std::signal() function) is invoked.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/program/raise)
  int raise(int sig);
  /// An integer type which can be accessed as an atomic entity even in the presence of asynchronous interrupts made by signals.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/program/sig_atomic_t)
  class sig_atomic_t {
  };
  /// Changes handling of the signal sig. Depending on handler, the signal can be ignored, set to default, or handled by a user-defined function.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/program/signal)
  /* signal-handler */* signal(int sig, /* signal-handler */* handler);
}
