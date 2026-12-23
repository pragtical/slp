/// Qualify names in `std` after including `<iostream>`.
namespace std {
  /// The global objects std::cerr and std::wcerr control output to a stream buffer of implementation-defined type (derived from std::streambuf and std::wstreambuf, respectively), associated with the standard C error output stream stderr.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/cerr)
  class cerr {
  };
  /// The global objects std::cin and std::wcin control input from a stream buffer of implementation-defined type (derived from std::streambuf), associated with the standard C input stream stdin.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/cin)
  class cin {
  };
  /// The global objects std::clog and std::wclog control output to a stream buffer of implementation-defined type (derived from std::streambuf), associated with the standard C output stream stderr, but, unlike std::cerr/std::wcerr, these streams are not automatically flushed and cout is not automatically tie()'d with these streams.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/clog)
  class clog {
  };
  /// The global objects std::cout and std::wcout control output to a stream buffer of implementation-defined type (derived from std::streambuf), associated with the standard C output stream stdout.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/cout)
  class cout {
  };
  /// The global objects std::cerr and std::wcerr control output to a stream buffer of implementation-defined type (derived from std::streambuf and std::wstreambuf, respectively), associated with the standard C error output stream stderr.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/cerr)
  class wcerr {
  };
  /// The global objects std::cin and std::wcin control input from a stream buffer of implementation-defined type (derived from std::streambuf), associated with the standard C input stream stdin.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/cin)
  class wcin {
  };
  /// The global objects std::clog and std::wclog control output to a stream buffer of implementation-defined type (derived from std::streambuf), associated with the standard C output stream stderr, but, unlike std::cerr/std::wcerr, these streams are not automatically flushed and cout is not automatically tie()'d with these streams.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/clog)
  class wclog {
  };
  /// The global objects std::cout and std::wcout control output to a stream buffer of implementation-defined type (derived from std::streambuf), associated with the standard C output stream stdout.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/cout)
  class wcout {
  };
}
