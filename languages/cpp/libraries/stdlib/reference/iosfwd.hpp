/// Qualify names in `std` after including `<iosfwd>`.
namespace std {
  /// Specializations of the class template std::fpos identify absolute positions in a stream or in a file. Each object of type fpos holds the byte position in the stream (typically as a private member of type std::streamoff) and the current shift state, a value of type State (typically std::mbstate_t).
  /// [cppreference](https://en.cppreference.com/w/cpp/io/fpos)
  class streampos {
    /// Manages the file position state.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/fpos/state)
    State state();
    /// Manages the file position state.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/fpos/state)
    void state(State st);
  };
  /// Specializations of the class template std::fpos identify absolute positions in a stream or in a file. Each object of type fpos holds the byte position in the stream (typically as a private member of type std::streamoff) and the current shift state, a value of type State (typically std::mbstate_t).
  /// [cppreference](https://en.cppreference.com/w/cpp/io/fpos)
  class u16streampos {
    /// Manages the file position state.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/fpos/state)
    State state();
    /// Manages the file position state.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/fpos/state)
    void state(State st);
  };
  /// Specializations of the class template std::fpos identify absolute positions in a stream or in a file. Each object of type fpos holds the byte position in the stream (typically as a private member of type std::streamoff) and the current shift state, a value of type State (typically std::mbstate_t).
  /// [cppreference](https://en.cppreference.com/w/cpp/io/fpos)
  class u32streampos {
    /// Manages the file position state.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/fpos/state)
    State state();
    /// Manages the file position state.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/fpos/state)
    void state(State st);
  };
  /// Specializations of the class template std::fpos identify absolute positions in a stream or in a file. Each object of type fpos holds the byte position in the stream (typically as a private member of type std::streamoff) and the current shift state, a value of type State (typically std::mbstate_t).
  /// [cppreference](https://en.cppreference.com/w/cpp/io/fpos)
  class u8streampos {
    /// Manages the file position state.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/fpos/state)
    State state();
    /// Manages the file position state.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/fpos/state)
    void state(State st);
  };
  /// Specializations of the class template std::fpos identify absolute positions in a stream or in a file. Each object of type fpos holds the byte position in the stream (typically as a private member of type std::streamoff) and the current shift state, a value of type State (typically std::mbstate_t).
  /// [cppreference](https://en.cppreference.com/w/cpp/io/fpos)
  class wstreampos {
    /// Manages the file position state.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/fpos/state)
    State state();
    /// Manages the file position state.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/fpos/state)
    void state(State st);
  };
}
