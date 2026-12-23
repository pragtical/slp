/// Qualify names in `std` after including `<ios>`.
namespace std {
  /// The class std::basic_ios provides facilities for interfacing with objects that have std::basic_streambuf interface. Several std::basic_ios objects can refer to one actual std::basic_streambuf object.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios)
  class basic_ios {
    /// Returns true if non-recoverable error has occurred on the associated stream. Specifically, returns true if badbit is set in rdstate().
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/bad)
    bool bad();
    /// Sets the stream error state flags by assigning them the value of state. By default, assigns std::ios_base::goodbit which has the effect of clearing all error state flags.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/clear)
    void clear(std::ios_base::iostate state = std::ios_base::goodbit);
    /// If other refers to the same object as *this, has no effects. Otherwise, copies the state of the stream other into *this. This is done in the following sequence:
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/copyfmt)
    basic_ios& copyfmt(const basic_ios& other);
    /// Returns true if the associated stream has reached end-of-file. Specifically, returns true if eofbit is set in rdstate().
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/eof)
    bool eof();
    /// Gets and sets the exception mask of the stream. The exception mask determines which error states trigger exceptions of type failure.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/exceptions)
    std::ios_base::iostate exceptions();
    /// Gets and sets the exception mask of the stream. The exception mask determines which error states trigger exceptions of type failure.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/exceptions)
    void exceptions(std::ios_base::iostate except);
    /// Returns true if an error has occurred on the associated stream. Specifically, returns true if badbit or failbit is set in rdstate().
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/fail)
    bool fail();
    /// Manages the fill character used to pad the output conversions to the specified field width.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/fill)
    CharT fill();
    /// Manages the fill character used to pad the output conversions to the specified field width.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/fill)
    CharT fill(CharT ch);
    /// Manages format flags.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/flags)
    fmtflags flags();
    /// Manages format flags.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/flags)
    fmtflags flags(fmtflags flags);
    /// Returns the current locale associated with the stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/getloc)
    std::locale getloc();
    /// Returns true if the most recent I/O operation on the stream completed successfully. Specifically, returns result of rdstate() == 0.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/good)
    bool good();
    /// Sets the associated locale of the stream to loc. Before returning, each function, registered by register_callback() is called with imbue_event as a parameter.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/imbue)
    std::locale imbue(const std::locale& loc);
    /// Sets the associated stream buffer to sb and initializes the internal state.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/init)
    protected: void init(std::basic_streambuf<CharT,Traits>* sb);
    /// First, allocates or resizes the private storage (dynamic array of long or another indexable data structure) sufficiently to make index a valid index, then returns a reference to the long element of the private storage with the index index.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/iword)
    long& iword(int index);
    /// Replaces the current state with that of other, except for the associated rdbuf. other is in valid, but unspecified state after the call. After the call to this function, rdbuf() returns a null pointer, other.rdbuf() returns the same value as before the call, and other.tie() returns a null pointer.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/move)
    protected: void move(basic_ios& other);
    /// Replaces the current state with that of other, except for the associated rdbuf. other is in valid, but unspecified state after the call. After the call to this function, rdbuf() returns a null pointer, other.rdbuf() returns the same value as before the call, and other.tie() returns a null pointer.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/move)
    protected: void move(basic_ios&& other);
    /// Converts a current locale-specific character c to its standard equivalent. The result is converted from char_type to char if needed. If no conversion can be performed, the function returns dfault.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/narrow)
    char narrow(char_type c, char dfault);
    /// Manages the precision (i.e. how many digits are generated) of floating point output performed by std::num_put::do_put.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/precision)
    streamsize precision();
    /// Manages the precision (i.e. how many digits are generated) of floating point output performed by std::num_put::do_put.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/precision)
    streamsize precision(streamsize new_precision);
    /// First, allocates or resizes the private storage (dynamic array of void* or another indexable data structure) sufficiently to make index a valid index, then returns a reference to the void* element of the private storage with the index index.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/pword)
    void*& pword(int index);
    /// Manages the associated stream buffer.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/rdbuf)
    std::basic_streambuf<CharT, Traits>* rdbuf();
    /// Manages the associated stream buffer.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/rdbuf)
    std::basic_streambuf<CharT, Traits>* rdbuf(std::basic_streambuf<CharT, Traits>* sb);
    /// Returns the current stream error state.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/rdstate)
    iostate rdstate();
    /// Registers a user-defined function which will be called by imbue(), std::basic_ios::copyfmt() and ~ios_base(). Every registered callback is called every time: the event type (a value of type event) is passed as its first argument, and may be used to distinguish between the callers.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/register_callback)
    void register_callback(event_callback function, int index);
    /// Sets the associated stream buffer to sb without clearing the error state.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/set_rdbuf)
    protected: void set_rdbuf(std::basic_streambuf<CharT,Traits>* sb);
    /// Sets the formatting flags to specified settings.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/setf)
    fmtflags setf(fmtflags flags);
    /// Sets the formatting flags to specified settings.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/setf)
    fmtflags setf(fmtflags flags, fmtflags mask);
    /// Sets the stream error flags state in addition to currently set flags. Essentially calls clear(rdstate() | state). May throw an exception.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/setstate)
    void setstate(iostate state);
    /// Exchanges the states of *this and other, except for the associated rdbuf objects. rdbuf() and other.rdbuf() returns the same values as before the call.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/swap)
    protected: void swap(basic_ios& other);
    /// Sets whether the standard C++ streams are synchronized to the standard C streams after each input/output operation.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/sync_with_stdio)
    static bool sync_with_stdio(bool sync = true);
    /// Manages the tied stream. A tied stream is an output stream which is synchronized with the sequence controlled by the stream buffer (rdbuf()), that is, flush() is called on the tied stream before any input/output operation on *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/tie)
    std::basic_ostream<CharT, Traits>* tie();
    /// Manages the tied stream. A tied stream is an output stream which is synchronized with the sequence controlled by the stream buffer (rdbuf()), that is, flush() is called on the tied stream before any input/output operation on *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/tie)
    std::basic_ostream<CharT, Traits>* tie(std::basic_ostream<CharT, Traits>* str);
    /// Unsets the formatting flags identified by flags.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/unsetf)
    void unsetf(fmtflags flags);
    /// Converts a character c to its equivalent in the current locale. The result is converted from char to character type used within the stream if needed.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/widen)
    char_type widen(char c);
    /// Manages the minimum number of characters to generate on certain output operations and the maximum number of characters to generate on certain input operations.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/width)
    streamsize width();
    /// Manages the minimum number of characters to generate on certain output operations and the maximum number of characters to generate on certain input operations.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/width)
    streamsize width(streamsize new_width);
    /// Returns a unique (program-wide) index value that can be used to access one long and one void* elements in the private storage of std::ios_base by calling iword() and pword(). The call to xalloc does not allocate memory.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/xalloc)
    static int xalloc();
  };
  /// Enables the boolalpha flag in the stream str as if by calling str.setf(std::ios_base::boolalpha).
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/boolalpha)
  std::ios_base& boolalpha(std::ios_base& str);
  /// Modifies the default numeric base for integer I/O.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/hex)
  std::ios_base& dec(std::ios_base& str);
  /// Modifies the default formatting for floating-point output.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/fixed)
  std::ios_base& defaultfloat(std::ios_base& str);
  /// Modifies the default formatting for floating-point output.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/fixed)
  std::ios_base& fixed(std::ios_base& str);
  /// Specializations of the class template std::fpos identify absolute positions in a stream or in a file. Each object of type fpos holds the byte position in the stream (typically as a private member of type std::streamoff) and the current shift state, a value of type State (typically std::mbstate_t).
  /// [cppreference](https://en.cppreference.com/w/cpp/io/fpos)
  class fpos {
    /// Manages the file position state.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/fpos/state)
    State state();
    /// Manages the file position state.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/fpos/state)
    void state(State st);
  };
  /// Modifies the default numeric base for integer I/O.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/hex)
  std::ios_base& hex(std::ios_base& str);
  /// Modifies the default formatting for floating-point output.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/fixed)
  std::ios_base& hexfloat(std::ios_base& str);
  /// Modifies the positioning of the fill characters in an output stream. left and right apply to any type being output, internal applies to integer, floating-point, and monetary output. Has no effect on input.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/left)
  std::ios_base& internal(std::ios_base& str);
  /// The scoped enumeration std::io_errc defines the error codes reported by I/O streams in std::ios_base::failure exception objects. 
  /// [cppreference](https://en.cppreference.com/w/cpp/io/io_errc)
  class io_errc {
  };
  /// Include `<ios>` to use `std::io_state`.
  class io_state;
  /// The class std::basic_ios provides facilities for interfacing with objects that have std::basic_streambuf interface. Several std::basic_ios objects can refer to one actual std::basic_streambuf object.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios)
  class ios {
    /// Returns true if non-recoverable error has occurred on the associated stream. Specifically, returns true if badbit is set in rdstate().
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/bad)
    bool bad();
    /// Sets the stream error state flags by assigning them the value of state. By default, assigns std::ios_base::goodbit which has the effect of clearing all error state flags.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/clear)
    void clear(std::ios_base::iostate state = std::ios_base::goodbit);
    /// If other refers to the same object as *this, has no effects. Otherwise, copies the state of the stream other into *this. This is done in the following sequence:
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/copyfmt)
    basic_ios& copyfmt(const basic_ios& other);
    /// Returns true if the associated stream has reached end-of-file. Specifically, returns true if eofbit is set in rdstate().
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/eof)
    bool eof();
    /// Gets and sets the exception mask of the stream. The exception mask determines which error states trigger exceptions of type failure.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/exceptions)
    std::ios_base::iostate exceptions();
    /// Gets and sets the exception mask of the stream. The exception mask determines which error states trigger exceptions of type failure.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/exceptions)
    void exceptions(std::ios_base::iostate except);
    /// Returns true if an error has occurred on the associated stream. Specifically, returns true if badbit or failbit is set in rdstate().
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/fail)
    bool fail();
    /// Manages the fill character used to pad the output conversions to the specified field width.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/fill)
    CharT fill();
    /// Manages the fill character used to pad the output conversions to the specified field width.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/fill)
    CharT fill(CharT ch);
    /// Manages format flags.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/flags)
    fmtflags flags();
    /// Manages format flags.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/flags)
    fmtflags flags(fmtflags flags);
    /// Returns the current locale associated with the stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/getloc)
    std::locale getloc();
    /// Returns true if the most recent I/O operation on the stream completed successfully. Specifically, returns result of rdstate() == 0.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/good)
    bool good();
    /// Sets the associated locale of the stream to loc. Before returning, each function, registered by register_callback() is called with imbue_event as a parameter.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/imbue)
    std::locale imbue(const std::locale& loc);
    /// Sets the associated stream buffer to sb and initializes the internal state.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/init)
    protected: void init(std::basic_streambuf<CharT,Traits>* sb);
    /// First, allocates or resizes the private storage (dynamic array of long or another indexable data structure) sufficiently to make index a valid index, then returns a reference to the long element of the private storage with the index index.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/iword)
    long& iword(int index);
    /// Replaces the current state with that of other, except for the associated rdbuf. other is in valid, but unspecified state after the call. After the call to this function, rdbuf() returns a null pointer, other.rdbuf() returns the same value as before the call, and other.tie() returns a null pointer.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/move)
    protected: void move(basic_ios& other);
    /// Replaces the current state with that of other, except for the associated rdbuf. other is in valid, but unspecified state after the call. After the call to this function, rdbuf() returns a null pointer, other.rdbuf() returns the same value as before the call, and other.tie() returns a null pointer.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/move)
    protected: void move(basic_ios&& other);
    /// Converts a current locale-specific character c to its standard equivalent. The result is converted from char_type to char if needed. If no conversion can be performed, the function returns dfault.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/narrow)
    char narrow(char_type c, char dfault);
    /// Manages the precision (i.e. how many digits are generated) of floating point output performed by std::num_put::do_put.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/precision)
    streamsize precision();
    /// Manages the precision (i.e. how many digits are generated) of floating point output performed by std::num_put::do_put.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/precision)
    streamsize precision(streamsize new_precision);
    /// First, allocates or resizes the private storage (dynamic array of void* or another indexable data structure) sufficiently to make index a valid index, then returns a reference to the void* element of the private storage with the index index.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/pword)
    void*& pword(int index);
    /// Manages the associated stream buffer.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/rdbuf)
    std::basic_streambuf<CharT, Traits>* rdbuf();
    /// Manages the associated stream buffer.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/rdbuf)
    std::basic_streambuf<CharT, Traits>* rdbuf(std::basic_streambuf<CharT, Traits>* sb);
    /// Returns the current stream error state.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/rdstate)
    iostate rdstate();
    /// Registers a user-defined function which will be called by imbue(), std::basic_ios::copyfmt() and ~ios_base(). Every registered callback is called every time: the event type (a value of type event) is passed as its first argument, and may be used to distinguish between the callers.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/register_callback)
    void register_callback(event_callback function, int index);
    /// Sets the associated stream buffer to sb without clearing the error state.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/set_rdbuf)
    protected: void set_rdbuf(std::basic_streambuf<CharT,Traits>* sb);
    /// Sets the formatting flags to specified settings.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/setf)
    fmtflags setf(fmtflags flags);
    /// Sets the formatting flags to specified settings.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/setf)
    fmtflags setf(fmtflags flags, fmtflags mask);
    /// Sets the stream error flags state in addition to currently set flags. Essentially calls clear(rdstate() | state). May throw an exception.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/setstate)
    void setstate(iostate state);
    /// Exchanges the states of *this and other, except for the associated rdbuf objects. rdbuf() and other.rdbuf() returns the same values as before the call.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/swap)
    protected: void swap(basic_ios& other);
    /// Sets whether the standard C++ streams are synchronized to the standard C streams after each input/output operation.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/sync_with_stdio)
    static bool sync_with_stdio(bool sync = true);
    /// Manages the tied stream. A tied stream is an output stream which is synchronized with the sequence controlled by the stream buffer (rdbuf()), that is, flush() is called on the tied stream before any input/output operation on *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/tie)
    std::basic_ostream<CharT, Traits>* tie();
    /// Manages the tied stream. A tied stream is an output stream which is synchronized with the sequence controlled by the stream buffer (rdbuf()), that is, flush() is called on the tied stream before any input/output operation on *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/tie)
    std::basic_ostream<CharT, Traits>* tie(std::basic_ostream<CharT, Traits>* str);
    /// Unsets the formatting flags identified by flags.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/unsetf)
    void unsetf(fmtflags flags);
    /// Converts a character c to its equivalent in the current locale. The result is converted from char to character type used within the stream if needed.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/widen)
    char_type widen(char c);
    /// Manages the minimum number of characters to generate on certain output operations and the maximum number of characters to generate on certain input operations.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/width)
    streamsize width();
    /// Manages the minimum number of characters to generate on certain output operations and the maximum number of characters to generate on certain input operations.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/width)
    streamsize width(streamsize new_width);
    /// Returns a unique (program-wide) index value that can be used to access one long and one void* elements in the private storage of std::ios_base by calling iword() and pword(). The call to xalloc does not allocate memory.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/xalloc)
    static int xalloc();
  };
  /// The class ios_base is a multipurpose class that serves as the base class for all I/O stream classes. It maintains several kinds of data:
  /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base)
  class ios_base {
    /// Manages format flags.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/flags)
    fmtflags flags();
    /// Manages format flags.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/flags)
    fmtflags flags(fmtflags flags);
    /// Returns the current locale associated with the stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/getloc)
    std::locale getloc();
    /// Sets the associated locale of the stream to loc. Before returning, each function, registered by register_callback() is called with imbue_event as a parameter.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/imbue)
    std::locale imbue(const std::locale& loc);
    /// First, allocates or resizes the private storage (dynamic array of long or another indexable data structure) sufficiently to make index a valid index, then returns a reference to the long element of the private storage with the index index.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/iword)
    long& iword(int index);
    /// Manages the precision (i.e. how many digits are generated) of floating point output performed by std::num_put::do_put.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/precision)
    streamsize precision();
    /// Manages the precision (i.e. how many digits are generated) of floating point output performed by std::num_put::do_put.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/precision)
    streamsize precision(streamsize new_precision);
    /// First, allocates or resizes the private storage (dynamic array of void* or another indexable data structure) sufficiently to make index a valid index, then returns a reference to the void* element of the private storage with the index index.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/pword)
    void*& pword(int index);
    /// Registers a user-defined function which will be called by imbue(), std::basic_ios::copyfmt() and ~ios_base(). Every registered callback is called every time: the event type (a value of type event) is passed as its first argument, and may be used to distinguish between the callers.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/register_callback)
    void register_callback(event_callback function, int index);
    /// Sets the formatting flags to specified settings.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/setf)
    fmtflags setf(fmtflags flags);
    /// Sets the formatting flags to specified settings.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/setf)
    fmtflags setf(fmtflags flags, fmtflags mask);
    /// Sets whether the standard C++ streams are synchronized to the standard C streams after each input/output operation.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/sync_with_stdio)
    static bool sync_with_stdio(bool sync = true);
    /// Unsets the formatting flags identified by flags.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/unsetf)
    void unsetf(fmtflags flags);
    /// Manages the minimum number of characters to generate on certain output operations and the maximum number of characters to generate on certain input operations.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/width)
    streamsize width();
    /// Manages the minimum number of characters to generate on certain output operations and the maximum number of characters to generate on certain input operations.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/width)
    streamsize width(streamsize new_width);
    /// Returns a unique (program-wide) index value that can be used to access one long and one void* elements in the private storage of std::ios_base by calling iword() and pword(). The call to xalloc does not allocate memory.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/xalloc)
    static int xalloc();
  };
  /// Obtains a reference to the static error category object for iostream errors. The object is required to override the virtual function error_category::name() to return a pointer to the string "iostream". It is used to identify error codes provided in the exceptions of type std::ios_base::failure.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/iostream_category)
  const std::error_category& iostream_category();
  /// Modifies the positioning of the fill characters in an output stream. left and right apply to any type being output, internal applies to integer, floating-point, and monetary output. Has no effect on input.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/left)
  std::ios_base& left(std::ios_base& str);
  /// Enables the boolalpha flag in the stream str as if by calling str.setf(std::ios_base::boolalpha).
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/boolalpha)
  std::ios_base& noboolalpha(std::ios_base& str);
  /// Enables the showbase flag in the stream str as if by calling str.setf(std::ios_base::showbase).
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/showbase)
  std::ios_base& noshowbase(std::ios_base& str);
  /// Enables or disables the unconditional inclusion of the decimal point character in floating-point output. Has no effect on input.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/showpoint)
  std::ios_base& noshowpoint(std::ios_base& str);
  /// Enables or disables the display of the plus sign '+' in non-negative integer output. Has no effect on input.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/showpos)
  std::ios_base& noshowpos(std::ios_base& str);
  /// Enables or disables skipping of leading whitespace by the formatted input functions (enabled by default). Has no effect on output.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/skipws)
  std::ios_base& noskipws(std::ios_base& str);
  /// Enables or disables automatic flushing of the output stream after any output operation. Has no effect on input.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/unitbuf)
  std::ios_base& nounitbuf(std::ios_base& str);
  /// Enables the use of uppercase characters in floating-point and hexadecimal integer output. Has no effect on input.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/uppercase)
  std::ios_base& nouppercase(std::ios_base& str);
  /// Modifies the default numeric base for integer I/O.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/hex)
  std::ios_base& oct(std::ios_base& str);
  /// Include `<ios>` to use `std::open_mode`.
  class open_mode;
  /// Modifies the positioning of the fill characters in an output stream. left and right apply to any type being output, internal applies to integer, floating-point, and monetary output. Has no effect on input.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/left)
  std::ios_base& right(std::ios_base& str);
  /// Modifies the default formatting for floating-point output.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/fixed)
  std::ios_base& scientific(std::ios_base& str);
  /// Include `<ios>` to use `std::seek_dir`.
  class seek_dir;
  /// Enables the showbase flag in the stream str as if by calling str.setf(std::ios_base::showbase).
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/showbase)
  std::ios_base& showbase(std::ios_base& str);
  /// Enables or disables the unconditional inclusion of the decimal point character in floating-point output. Has no effect on input.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/showpoint)
  std::ios_base& showpoint(std::ios_base& str);
  /// Enables or disables the display of the plus sign '+' in non-negative integer output. Has no effect on input.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/showpos)
  std::ios_base& showpos(std::ios_base& str);
  /// Enables or disables skipping of leading whitespace by the formatted input functions (enabled by default). Has no effect on output.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/skipws)
  std::ios_base& skipws(std::ios_base& str);
  /// The type std::streamoff is an implementation-defined signed integral(since C++11) type of sufficient size to represent the maximum possible file size supported by the operating system. Typically, this is an alias for long long.(since C++11)
  /// [cppreference](https://en.cppreference.com/w/cpp/io/streamoff)
  class streamoff {
  };
  /// The type std::streamsize is a signed integral type used to represent the number of characters transferred in an I/O operation or the size of an I/O buffer. It is used as a signed counterpart of std::size_t, similar to the POSIX type ssize_t.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/streamsize)
  class streamsize {
  };
  /// Enables or disables automatic flushing of the output stream after any output operation. Has no effect on input.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/unitbuf)
  std::ios_base& unitbuf(std::ios_base& str);
  /// Enables the use of uppercase characters in floating-point and hexadecimal integer output. Has no effect on input.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/uppercase)
  std::ios_base& uppercase(std::ios_base& str);
  /// The class std::basic_ios provides facilities for interfacing with objects that have std::basic_streambuf interface. Several std::basic_ios objects can refer to one actual std::basic_streambuf object.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios)
  class wios {
    /// Returns true if non-recoverable error has occurred on the associated stream. Specifically, returns true if badbit is set in rdstate().
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/bad)
    bool bad();
    /// Sets the stream error state flags by assigning them the value of state. By default, assigns std::ios_base::goodbit which has the effect of clearing all error state flags.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/clear)
    void clear(std::ios_base::iostate state = std::ios_base::goodbit);
    /// If other refers to the same object as *this, has no effects. Otherwise, copies the state of the stream other into *this. This is done in the following sequence:
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/copyfmt)
    basic_ios& copyfmt(const basic_ios& other);
    /// Returns true if the associated stream has reached end-of-file. Specifically, returns true if eofbit is set in rdstate().
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/eof)
    bool eof();
    /// Gets and sets the exception mask of the stream. The exception mask determines which error states trigger exceptions of type failure.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/exceptions)
    std::ios_base::iostate exceptions();
    /// Gets and sets the exception mask of the stream. The exception mask determines which error states trigger exceptions of type failure.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/exceptions)
    void exceptions(std::ios_base::iostate except);
    /// Returns true if an error has occurred on the associated stream. Specifically, returns true if badbit or failbit is set in rdstate().
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/fail)
    bool fail();
    /// Manages the fill character used to pad the output conversions to the specified field width.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/fill)
    CharT fill();
    /// Manages the fill character used to pad the output conversions to the specified field width.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/fill)
    CharT fill(CharT ch);
    /// Manages format flags.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/flags)
    fmtflags flags();
    /// Manages format flags.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/flags)
    fmtflags flags(fmtflags flags);
    /// Returns the current locale associated with the stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/getloc)
    std::locale getloc();
    /// Returns true if the most recent I/O operation on the stream completed successfully. Specifically, returns result of rdstate() == 0.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/good)
    bool good();
    /// Sets the associated locale of the stream to loc. Before returning, each function, registered by register_callback() is called with imbue_event as a parameter.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/imbue)
    std::locale imbue(const std::locale& loc);
    /// Sets the associated stream buffer to sb and initializes the internal state.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/init)
    protected: void init(std::basic_streambuf<CharT,Traits>* sb);
    /// First, allocates or resizes the private storage (dynamic array of long or another indexable data structure) sufficiently to make index a valid index, then returns a reference to the long element of the private storage with the index index.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/iword)
    long& iword(int index);
    /// Replaces the current state with that of other, except for the associated rdbuf. other is in valid, but unspecified state after the call. After the call to this function, rdbuf() returns a null pointer, other.rdbuf() returns the same value as before the call, and other.tie() returns a null pointer.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/move)
    protected: void move(basic_ios& other);
    /// Replaces the current state with that of other, except for the associated rdbuf. other is in valid, but unspecified state after the call. After the call to this function, rdbuf() returns a null pointer, other.rdbuf() returns the same value as before the call, and other.tie() returns a null pointer.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/move)
    protected: void move(basic_ios&& other);
    /// Converts a current locale-specific character c to its standard equivalent. The result is converted from char_type to char if needed. If no conversion can be performed, the function returns dfault.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/narrow)
    char narrow(char_type c, char dfault);
    /// Manages the precision (i.e. how many digits are generated) of floating point output performed by std::num_put::do_put.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/precision)
    streamsize precision();
    /// Manages the precision (i.e. how many digits are generated) of floating point output performed by std::num_put::do_put.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/precision)
    streamsize precision(streamsize new_precision);
    /// First, allocates or resizes the private storage (dynamic array of void* or another indexable data structure) sufficiently to make index a valid index, then returns a reference to the void* element of the private storage with the index index.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/pword)
    void*& pword(int index);
    /// Manages the associated stream buffer.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/rdbuf)
    std::basic_streambuf<CharT, Traits>* rdbuf();
    /// Manages the associated stream buffer.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/rdbuf)
    std::basic_streambuf<CharT, Traits>* rdbuf(std::basic_streambuf<CharT, Traits>* sb);
    /// Returns the current stream error state.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/rdstate)
    iostate rdstate();
    /// Registers a user-defined function which will be called by imbue(), std::basic_ios::copyfmt() and ~ios_base(). Every registered callback is called every time: the event type (a value of type event) is passed as its first argument, and may be used to distinguish between the callers.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/register_callback)
    void register_callback(event_callback function, int index);
    /// Sets the associated stream buffer to sb without clearing the error state.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/set_rdbuf)
    protected: void set_rdbuf(std::basic_streambuf<CharT,Traits>* sb);
    /// Sets the formatting flags to specified settings.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/setf)
    fmtflags setf(fmtflags flags);
    /// Sets the formatting flags to specified settings.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/setf)
    fmtflags setf(fmtflags flags, fmtflags mask);
    /// Sets the stream error flags state in addition to currently set flags. Essentially calls clear(rdstate() | state). May throw an exception.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/setstate)
    void setstate(iostate state);
    /// Exchanges the states of *this and other, except for the associated rdbuf objects. rdbuf() and other.rdbuf() returns the same values as before the call.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/swap)
    protected: void swap(basic_ios& other);
    /// Sets whether the standard C++ streams are synchronized to the standard C streams after each input/output operation.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/sync_with_stdio)
    static bool sync_with_stdio(bool sync = true);
    /// Manages the tied stream. A tied stream is an output stream which is synchronized with the sequence controlled by the stream buffer (rdbuf()), that is, flush() is called on the tied stream before any input/output operation on *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/tie)
    std::basic_ostream<CharT, Traits>* tie();
    /// Manages the tied stream. A tied stream is an output stream which is synchronized with the sequence controlled by the stream buffer (rdbuf()), that is, flush() is called on the tied stream before any input/output operation on *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/tie)
    std::basic_ostream<CharT, Traits>* tie(std::basic_ostream<CharT, Traits>* str);
    /// Unsets the formatting flags identified by flags.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/unsetf)
    void unsetf(fmtflags flags);
    /// Converts a character c to its equivalent in the current locale. The result is converted from char to character type used within the stream if needed.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/widen)
    char_type widen(char c);
    /// Manages the minimum number of characters to generate on certain output operations and the maximum number of characters to generate on certain input operations.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/width)
    streamsize width();
    /// Manages the minimum number of characters to generate on certain output operations and the maximum number of characters to generate on certain input operations.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/width)
    streamsize width(streamsize new_width);
    /// Returns a unique (program-wide) index value that can be used to access one long and one void* elements in the private storage of std::ios_base by calling iword() and pword(). The call to xalloc does not allocate memory.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/xalloc)
    static int xalloc();
  };
}
