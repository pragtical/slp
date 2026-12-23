/// Qualify names in `std` after including `<istream>`.
namespace std {
  /// The class template basic_iostream provides support for high level input/output operations on streams. The supported operations include sequential reading or writing and formatting. This functionality is implemented over the interface provided by the std::basic_streambuf class. It is accessed through std::basic_ios class.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_iostream)
  class basic_iostream {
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
    /// Writes uncommitted changes to the underlying output sequence. Behaves as an UnformattedOutputFunction.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ostream/flush)
    basic_ostream& flush();
    /// Returns the number of characters extracted by the last unformatted input operation, or the maximum representable value of std::streamsize if the number is not representable.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/gcount)
    std::streamsize gcount();
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    int_type get();
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    basic_istream& get(char_type& ch);
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    basic_istream& get(char_type* s, std::streamsize count);
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    basic_istream& get(char_type* s, std::streamsize count, char_type delim);
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    basic_istream& get(basic_streambuf& strbuf);
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    basic_istream& get(basic_streambuf& strbuf, char_type delim);
    /// Extracts characters from stream until end of line or the specified delimiter delim.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/getline)
    basic_istream& getline(char_type* s, std::streamsize count);
    /// Extracts characters from stream until end of line or the specified delimiter delim.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/getline)
    basic_istream& getline(char_type* s, std::streamsize count, char_type delim);
    /// Returns the current locale associated with the stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/getloc)
    std::locale getloc();
    /// Returns true if the most recent I/O operation on the stream completed successfully. Specifically, returns result of rdstate() == 0.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/good)
    bool good();
    /// Extracts and discards characters from the input stream until and including delim.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/ignore)
    basic_istream& ignore(std::streamsize count = 1, int_type delim = Traits::eof());
    /// Replaces the current locale. Effectively calls ios_base::imbue(loc) and if there is an associated stream buffer (rdbuf() != 0), then calls rdbuf()->pubimbue(loc).
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/imbue)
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
    /// Behaves as UnformattedInputFunction. After constructing and testing the sentry object, reads the next character from the input stream without extracting it.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/peek)
    int_type peek();
    /// Manages the precision (i.e. how many digits are generated) of floating point output performed by std::num_put::do_put.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/precision)
    streamsize precision();
    /// Manages the precision (i.e. how many digits are generated) of floating point output performed by std::num_put::do_put.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/precision)
    streamsize precision(streamsize new_precision);
    /// Behaves as an UnformattedOutputFunction. After constructing and checking the sentry object, writes the character ch to the output stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ostream/put)
    basic_ostream& put(char_type ch);
    /// Puts the character ch back to the input stream so the next extracted character will be ch.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/putback)
    basic_istream& putback(char_type ch);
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
    /// Extracts characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/read)
    basic_istream& read(char_type* s, std::streamsize count);
    /// Extracts up to count immediately available characters from the input stream. The extracted characters are stored into the character array pointed to by s.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/readsome)
    std::streamsize readsome(char_type* s, std::streamsize count);
    /// Registers a user-defined function which will be called by imbue(), std::basic_ios::copyfmt() and ~ios_base(). Every registered callback is called every time: the event type (a value of type event) is passed as its first argument, and may be used to distinguish between the callers.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/register_callback)
    void register_callback(event_callback function, int index);
    /// Sets input position indicator of the current associated streambuf object.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/seekg)
    basic_istream& seekg(pos_type pos);
    /// Sets input position indicator of the current associated streambuf object.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/seekg)
    basic_istream& seekg(off_type off, std::ios_base::seekdir dir);
    /// Sets the output position indicator of the current associated streambuf object.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ostream/seekp)
    basic_ostream& seekp(pos_type pos);
    /// Sets the output position indicator of the current associated streambuf object.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ostream/seekp)
    basic_ostream& seekp(off_type off, std::ios_base::seekdir dir);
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
    /// Calls basic_ios::swap(rhs) to swap all data members of the base class except for rdbuf(), and swaps the values of the gcount() counters between *this and rhs. 
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/swap)
    protected: void swap(basic_istream& rhs);
    /// Synchronizes the input buffer with the associated data source.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/sync)
    int sync();
    /// Sets whether the standard C++ streams are synchronized to the standard C streams after each input/output operation.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/sync_with_stdio)
    static bool sync_with_stdio(bool sync = true);
    /// Returns input position indicator of the current associated streambuf object.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/tellg)
    pos_type tellg();
    /// Returns the output position indicator of the current associated streambuf object.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ostream/tellp)
    pos_type tellp();
    /// Manages the tied stream. A tied stream is an output stream which is synchronized with the sequence controlled by the stream buffer (rdbuf()), that is, flush() is called on the tied stream before any input/output operation on *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/tie)
    std::basic_ostream<CharT, Traits>* tie();
    /// Manages the tied stream. A tied stream is an output stream which is synchronized with the sequence controlled by the stream buffer (rdbuf()), that is, flush() is called on the tied stream before any input/output operation on *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/tie)
    std::basic_ostream<CharT, Traits>* tie(std::basic_ostream<CharT, Traits>* str);
    /// Makes the most recently extracted character available again.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/unget)
    basic_istream& unget();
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
    /// Behaves as an UnformattedOutputFunction. After constructing and checking the sentry object, outputs the characters from successive locations in the character array whose first element is pointed to by s. Characters are inserted into the output sequence until one of the following occurs:
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ostream/write)
    basic_ostream& write(const char_type* s, std::streamsize count);
    /// Returns a unique (program-wide) index value that can be used to access one long and one void* elements in the private storage of std::ios_base by calling iword() and pword(). The call to xalloc does not allocate memory.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/xalloc)
    static int xalloc();
  };
  /// The class template basic_istream provides support for high level input operations on character streams. 
  /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream)
  class basic_istream {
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
    /// Returns the number of characters extracted by the last unformatted input operation, or the maximum representable value of std::streamsize if the number is not representable.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/gcount)
    std::streamsize gcount();
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    int_type get();
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    basic_istream& get(char_type& ch);
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    basic_istream& get(char_type* s, std::streamsize count);
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    basic_istream& get(char_type* s, std::streamsize count, char_type delim);
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    basic_istream& get(basic_streambuf& strbuf);
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    basic_istream& get(basic_streambuf& strbuf, char_type delim);
    /// Extracts characters from stream until end of line or the specified delimiter delim.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/getline)
    basic_istream& getline(char_type* s, std::streamsize count);
    /// Extracts characters from stream until end of line or the specified delimiter delim.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/getline)
    basic_istream& getline(char_type* s, std::streamsize count, char_type delim);
    /// Returns the current locale associated with the stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/getloc)
    std::locale getloc();
    /// Returns true if the most recent I/O operation on the stream completed successfully. Specifically, returns result of rdstate() == 0.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/good)
    bool good();
    /// Extracts and discards characters from the input stream until and including delim.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/ignore)
    basic_istream& ignore(std::streamsize count = 1, int_type delim = Traits::eof());
    /// Replaces the current locale. Effectively calls ios_base::imbue(loc) and if there is an associated stream buffer (rdbuf() != 0), then calls rdbuf()->pubimbue(loc).
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/imbue)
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
    /// Behaves as UnformattedInputFunction. After constructing and testing the sentry object, reads the next character from the input stream without extracting it.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/peek)
    int_type peek();
    /// Manages the precision (i.e. how many digits are generated) of floating point output performed by std::num_put::do_put.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/precision)
    streamsize precision();
    /// Manages the precision (i.e. how many digits are generated) of floating point output performed by std::num_put::do_put.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/precision)
    streamsize precision(streamsize new_precision);
    /// Puts the character ch back to the input stream so the next extracted character will be ch.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/putback)
    basic_istream& putback(char_type ch);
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
    /// Extracts characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/read)
    basic_istream& read(char_type* s, std::streamsize count);
    /// Extracts up to count immediately available characters from the input stream. The extracted characters are stored into the character array pointed to by s.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/readsome)
    std::streamsize readsome(char_type* s, std::streamsize count);
    /// Registers a user-defined function which will be called by imbue(), std::basic_ios::copyfmt() and ~ios_base(). Every registered callback is called every time: the event type (a value of type event) is passed as its first argument, and may be used to distinguish between the callers.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/register_callback)
    void register_callback(event_callback function, int index);
    /// Sets input position indicator of the current associated streambuf object.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/seekg)
    basic_istream& seekg(pos_type pos);
    /// Sets input position indicator of the current associated streambuf object.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/seekg)
    basic_istream& seekg(off_type off, std::ios_base::seekdir dir);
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
    /// Synchronizes the input buffer with the associated data source.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/sync)
    int sync();
    /// Sets whether the standard C++ streams are synchronized to the standard C streams after each input/output operation.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/sync_with_stdio)
    static bool sync_with_stdio(bool sync = true);
    /// Returns input position indicator of the current associated streambuf object.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/tellg)
    pos_type tellg();
    /// Manages the tied stream. A tied stream is an output stream which is synchronized with the sequence controlled by the stream buffer (rdbuf()), that is, flush() is called on the tied stream before any input/output operation on *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/tie)
    std::basic_ostream<CharT, Traits>* tie();
    /// Manages the tied stream. A tied stream is an output stream which is synchronized with the sequence controlled by the stream buffer (rdbuf()), that is, flush() is called on the tied stream before any input/output operation on *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/tie)
    std::basic_ostream<CharT, Traits>* tie(std::basic_ostream<CharT, Traits>* str);
    /// Makes the most recently extracted character available again.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/unget)
    basic_istream& unget();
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
  /// The class template basic_iostream provides support for high level input/output operations on streams. The supported operations include sequential reading or writing and formatting. This functionality is implemented over the interface provided by the std::basic_streambuf class. It is accessed through std::basic_ios class.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_iostream)
  class iostream {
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
    /// Writes uncommitted changes to the underlying output sequence. Behaves as an UnformattedOutputFunction.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ostream/flush)
    basic_ostream& flush();
    /// Returns the number of characters extracted by the last unformatted input operation, or the maximum representable value of std::streamsize if the number is not representable.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/gcount)
    std::streamsize gcount();
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    int_type get();
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    basic_istream& get(char_type& ch);
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    basic_istream& get(char_type* s, std::streamsize count);
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    basic_istream& get(char_type* s, std::streamsize count, char_type delim);
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    basic_istream& get(basic_streambuf& strbuf);
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    basic_istream& get(basic_streambuf& strbuf, char_type delim);
    /// Extracts characters from stream until end of line or the specified delimiter delim.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/getline)
    basic_istream& getline(char_type* s, std::streamsize count);
    /// Extracts characters from stream until end of line or the specified delimiter delim.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/getline)
    basic_istream& getline(char_type* s, std::streamsize count, char_type delim);
    /// Returns the current locale associated with the stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/getloc)
    std::locale getloc();
    /// Returns true if the most recent I/O operation on the stream completed successfully. Specifically, returns result of rdstate() == 0.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/good)
    bool good();
    /// Extracts and discards characters from the input stream until and including delim.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/ignore)
    basic_istream& ignore(std::streamsize count = 1, int_type delim = Traits::eof());
    /// Replaces the current locale. Effectively calls ios_base::imbue(loc) and if there is an associated stream buffer (rdbuf() != 0), then calls rdbuf()->pubimbue(loc).
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/imbue)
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
    /// Behaves as UnformattedInputFunction. After constructing and testing the sentry object, reads the next character from the input stream without extracting it.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/peek)
    int_type peek();
    /// Manages the precision (i.e. how many digits are generated) of floating point output performed by std::num_put::do_put.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/precision)
    streamsize precision();
    /// Manages the precision (i.e. how many digits are generated) of floating point output performed by std::num_put::do_put.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/precision)
    streamsize precision(streamsize new_precision);
    /// Behaves as an UnformattedOutputFunction. After constructing and checking the sentry object, writes the character ch to the output stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ostream/put)
    basic_ostream& put(char_type ch);
    /// Puts the character ch back to the input stream so the next extracted character will be ch.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/putback)
    basic_istream& putback(char_type ch);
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
    /// Extracts characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/read)
    basic_istream& read(char_type* s, std::streamsize count);
    /// Extracts up to count immediately available characters from the input stream. The extracted characters are stored into the character array pointed to by s.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/readsome)
    std::streamsize readsome(char_type* s, std::streamsize count);
    /// Registers a user-defined function which will be called by imbue(), std::basic_ios::copyfmt() and ~ios_base(). Every registered callback is called every time: the event type (a value of type event) is passed as its first argument, and may be used to distinguish between the callers.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/register_callback)
    void register_callback(event_callback function, int index);
    /// Sets input position indicator of the current associated streambuf object.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/seekg)
    basic_istream& seekg(pos_type pos);
    /// Sets input position indicator of the current associated streambuf object.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/seekg)
    basic_istream& seekg(off_type off, std::ios_base::seekdir dir);
    /// Sets the output position indicator of the current associated streambuf object.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ostream/seekp)
    basic_ostream& seekp(pos_type pos);
    /// Sets the output position indicator of the current associated streambuf object.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ostream/seekp)
    basic_ostream& seekp(off_type off, std::ios_base::seekdir dir);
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
    /// Calls basic_ios::swap(rhs) to swap all data members of the base class except for rdbuf(), and swaps the values of the gcount() counters between *this and rhs. 
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/swap)
    protected: void swap(basic_istream& rhs);
    /// Synchronizes the input buffer with the associated data source.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/sync)
    int sync();
    /// Sets whether the standard C++ streams are synchronized to the standard C streams after each input/output operation.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/sync_with_stdio)
    static bool sync_with_stdio(bool sync = true);
    /// Returns input position indicator of the current associated streambuf object.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/tellg)
    pos_type tellg();
    /// Returns the output position indicator of the current associated streambuf object.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ostream/tellp)
    pos_type tellp();
    /// Manages the tied stream. A tied stream is an output stream which is synchronized with the sequence controlled by the stream buffer (rdbuf()), that is, flush() is called on the tied stream before any input/output operation on *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/tie)
    std::basic_ostream<CharT, Traits>* tie();
    /// Manages the tied stream. A tied stream is an output stream which is synchronized with the sequence controlled by the stream buffer (rdbuf()), that is, flush() is called on the tied stream before any input/output operation on *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/tie)
    std::basic_ostream<CharT, Traits>* tie(std::basic_ostream<CharT, Traits>* str);
    /// Makes the most recently extracted character available again.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/unget)
    basic_istream& unget();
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
    /// Behaves as an UnformattedOutputFunction. After constructing and checking the sentry object, outputs the characters from successive locations in the character array whose first element is pointed to by s. Characters are inserted into the output sequence until one of the following occurs:
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ostream/write)
    basic_ostream& write(const char_type* s, std::streamsize count);
    /// Returns a unique (program-wide) index value that can be used to access one long and one void* elements in the private storage of std::ios_base by calling iword() and pword(). The call to xalloc does not allocate memory.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/xalloc)
    static int xalloc();
  };
  /// The class template basic_istream provides support for high level input operations on character streams. 
  /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream)
  class istream {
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
    /// Returns the number of characters extracted by the last unformatted input operation, or the maximum representable value of std::streamsize if the number is not representable.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/gcount)
    std::streamsize gcount();
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    int_type get();
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    basic_istream& get(char_type& ch);
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    basic_istream& get(char_type* s, std::streamsize count);
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    basic_istream& get(char_type* s, std::streamsize count, char_type delim);
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    basic_istream& get(basic_streambuf& strbuf);
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    basic_istream& get(basic_streambuf& strbuf, char_type delim);
    /// Extracts characters from stream until end of line or the specified delimiter delim.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/getline)
    basic_istream& getline(char_type* s, std::streamsize count);
    /// Extracts characters from stream until end of line or the specified delimiter delim.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/getline)
    basic_istream& getline(char_type* s, std::streamsize count, char_type delim);
    /// Returns the current locale associated with the stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/getloc)
    std::locale getloc();
    /// Returns true if the most recent I/O operation on the stream completed successfully. Specifically, returns result of rdstate() == 0.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/good)
    bool good();
    /// Extracts and discards characters from the input stream until and including delim.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/ignore)
    basic_istream& ignore(std::streamsize count = 1, int_type delim = Traits::eof());
    /// Replaces the current locale. Effectively calls ios_base::imbue(loc) and if there is an associated stream buffer (rdbuf() != 0), then calls rdbuf()->pubimbue(loc).
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/imbue)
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
    /// Behaves as UnformattedInputFunction. After constructing and testing the sentry object, reads the next character from the input stream without extracting it.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/peek)
    int_type peek();
    /// Manages the precision (i.e. how many digits are generated) of floating point output performed by std::num_put::do_put.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/precision)
    streamsize precision();
    /// Manages the precision (i.e. how many digits are generated) of floating point output performed by std::num_put::do_put.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/precision)
    streamsize precision(streamsize new_precision);
    /// Puts the character ch back to the input stream so the next extracted character will be ch.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/putback)
    basic_istream& putback(char_type ch);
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
    /// Extracts characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/read)
    basic_istream& read(char_type* s, std::streamsize count);
    /// Extracts up to count immediately available characters from the input stream. The extracted characters are stored into the character array pointed to by s.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/readsome)
    std::streamsize readsome(char_type* s, std::streamsize count);
    /// Registers a user-defined function which will be called by imbue(), std::basic_ios::copyfmt() and ~ios_base(). Every registered callback is called every time: the event type (a value of type event) is passed as its first argument, and may be used to distinguish between the callers.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/register_callback)
    void register_callback(event_callback function, int index);
    /// Sets input position indicator of the current associated streambuf object.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/seekg)
    basic_istream& seekg(pos_type pos);
    /// Sets input position indicator of the current associated streambuf object.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/seekg)
    basic_istream& seekg(off_type off, std::ios_base::seekdir dir);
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
    /// Synchronizes the input buffer with the associated data source.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/sync)
    int sync();
    /// Sets whether the standard C++ streams are synchronized to the standard C streams after each input/output operation.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/sync_with_stdio)
    static bool sync_with_stdio(bool sync = true);
    /// Returns input position indicator of the current associated streambuf object.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/tellg)
    pos_type tellg();
    /// Manages the tied stream. A tied stream is an output stream which is synchronized with the sequence controlled by the stream buffer (rdbuf()), that is, flush() is called on the tied stream before any input/output operation on *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/tie)
    std::basic_ostream<CharT, Traits>* tie();
    /// Manages the tied stream. A tied stream is an output stream which is synchronized with the sequence controlled by the stream buffer (rdbuf()), that is, flush() is called on the tied stream before any input/output operation on *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/tie)
    std::basic_ostream<CharT, Traits>* tie(std::basic_ostream<CharT, Traits>* str);
    /// Makes the most recently extracted character available again.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/unget)
    basic_istream& unget();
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
  /// The class template basic_iostream provides support for high level input/output operations on streams. The supported operations include sequential reading or writing and formatting. This functionality is implemented over the interface provided by the std::basic_streambuf class. It is accessed through std::basic_ios class.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_iostream)
  class wiostream {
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
    /// Writes uncommitted changes to the underlying output sequence. Behaves as an UnformattedOutputFunction.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ostream/flush)
    basic_ostream& flush();
    /// Returns the number of characters extracted by the last unformatted input operation, or the maximum representable value of std::streamsize if the number is not representable.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/gcount)
    std::streamsize gcount();
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    int_type get();
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    basic_istream& get(char_type& ch);
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    basic_istream& get(char_type* s, std::streamsize count);
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    basic_istream& get(char_type* s, std::streamsize count, char_type delim);
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    basic_istream& get(basic_streambuf& strbuf);
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    basic_istream& get(basic_streambuf& strbuf, char_type delim);
    /// Extracts characters from stream until end of line or the specified delimiter delim.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/getline)
    basic_istream& getline(char_type* s, std::streamsize count);
    /// Extracts characters from stream until end of line or the specified delimiter delim.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/getline)
    basic_istream& getline(char_type* s, std::streamsize count, char_type delim);
    /// Returns the current locale associated with the stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/getloc)
    std::locale getloc();
    /// Returns true if the most recent I/O operation on the stream completed successfully. Specifically, returns result of rdstate() == 0.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/good)
    bool good();
    /// Extracts and discards characters from the input stream until and including delim.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/ignore)
    basic_istream& ignore(std::streamsize count = 1, int_type delim = Traits::eof());
    /// Replaces the current locale. Effectively calls ios_base::imbue(loc) and if there is an associated stream buffer (rdbuf() != 0), then calls rdbuf()->pubimbue(loc).
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/imbue)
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
    /// Behaves as UnformattedInputFunction. After constructing and testing the sentry object, reads the next character from the input stream without extracting it.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/peek)
    int_type peek();
    /// Manages the precision (i.e. how many digits are generated) of floating point output performed by std::num_put::do_put.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/precision)
    streamsize precision();
    /// Manages the precision (i.e. how many digits are generated) of floating point output performed by std::num_put::do_put.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/precision)
    streamsize precision(streamsize new_precision);
    /// Behaves as an UnformattedOutputFunction. After constructing and checking the sentry object, writes the character ch to the output stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ostream/put)
    basic_ostream& put(char_type ch);
    /// Puts the character ch back to the input stream so the next extracted character will be ch.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/putback)
    basic_istream& putback(char_type ch);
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
    /// Extracts characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/read)
    basic_istream& read(char_type* s, std::streamsize count);
    /// Extracts up to count immediately available characters from the input stream. The extracted characters are stored into the character array pointed to by s.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/readsome)
    std::streamsize readsome(char_type* s, std::streamsize count);
    /// Registers a user-defined function which will be called by imbue(), std::basic_ios::copyfmt() and ~ios_base(). Every registered callback is called every time: the event type (a value of type event) is passed as its first argument, and may be used to distinguish between the callers.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/register_callback)
    void register_callback(event_callback function, int index);
    /// Sets input position indicator of the current associated streambuf object.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/seekg)
    basic_istream& seekg(pos_type pos);
    /// Sets input position indicator of the current associated streambuf object.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/seekg)
    basic_istream& seekg(off_type off, std::ios_base::seekdir dir);
    /// Sets the output position indicator of the current associated streambuf object.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ostream/seekp)
    basic_ostream& seekp(pos_type pos);
    /// Sets the output position indicator of the current associated streambuf object.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ostream/seekp)
    basic_ostream& seekp(off_type off, std::ios_base::seekdir dir);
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
    /// Calls basic_ios::swap(rhs) to swap all data members of the base class except for rdbuf(), and swaps the values of the gcount() counters between *this and rhs. 
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/swap)
    protected: void swap(basic_istream& rhs);
    /// Synchronizes the input buffer with the associated data source.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/sync)
    int sync();
    /// Sets whether the standard C++ streams are synchronized to the standard C streams after each input/output operation.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/sync_with_stdio)
    static bool sync_with_stdio(bool sync = true);
    /// Returns input position indicator of the current associated streambuf object.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/tellg)
    pos_type tellg();
    /// Returns the output position indicator of the current associated streambuf object.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ostream/tellp)
    pos_type tellp();
    /// Manages the tied stream. A tied stream is an output stream which is synchronized with the sequence controlled by the stream buffer (rdbuf()), that is, flush() is called on the tied stream before any input/output operation on *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/tie)
    std::basic_ostream<CharT, Traits>* tie();
    /// Manages the tied stream. A tied stream is an output stream which is synchronized with the sequence controlled by the stream buffer (rdbuf()), that is, flush() is called on the tied stream before any input/output operation on *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/tie)
    std::basic_ostream<CharT, Traits>* tie(std::basic_ostream<CharT, Traits>* str);
    /// Makes the most recently extracted character available again.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/unget)
    basic_istream& unget();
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
    /// Behaves as an UnformattedOutputFunction. After constructing and checking the sentry object, outputs the characters from successive locations in the character array whose first element is pointed to by s. Characters are inserted into the output sequence until one of the following occurs:
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ostream/write)
    basic_ostream& write(const char_type* s, std::streamsize count);
    /// Returns a unique (program-wide) index value that can be used to access one long and one void* elements in the private storage of std::ios_base by calling iword() and pword(). The call to xalloc does not allocate memory.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/xalloc)
    static int xalloc();
  };
  /// The class template basic_istream provides support for high level input operations on character streams. 
  /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream)
  class wistream {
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
    /// Returns the number of characters extracted by the last unformatted input operation, or the maximum representable value of std::streamsize if the number is not representable.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/gcount)
    std::streamsize gcount();
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    int_type get();
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    basic_istream& get(char_type& ch);
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    basic_istream& get(char_type* s, std::streamsize count);
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    basic_istream& get(char_type* s, std::streamsize count, char_type delim);
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    basic_istream& get(basic_streambuf& strbuf);
    /// Extracts character or characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/get)
    basic_istream& get(basic_streambuf& strbuf, char_type delim);
    /// Extracts characters from stream until end of line or the specified delimiter delim.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/getline)
    basic_istream& getline(char_type* s, std::streamsize count);
    /// Extracts characters from stream until end of line or the specified delimiter delim.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/getline)
    basic_istream& getline(char_type* s, std::streamsize count, char_type delim);
    /// Returns the current locale associated with the stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/getloc)
    std::locale getloc();
    /// Returns true if the most recent I/O operation on the stream completed successfully. Specifically, returns result of rdstate() == 0.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/good)
    bool good();
    /// Extracts and discards characters from the input stream until and including delim.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/ignore)
    basic_istream& ignore(std::streamsize count = 1, int_type delim = Traits::eof());
    /// Replaces the current locale. Effectively calls ios_base::imbue(loc) and if there is an associated stream buffer (rdbuf() != 0), then calls rdbuf()->pubimbue(loc).
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/imbue)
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
    /// Behaves as UnformattedInputFunction. After constructing and testing the sentry object, reads the next character from the input stream without extracting it.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/peek)
    int_type peek();
    /// Manages the precision (i.e. how many digits are generated) of floating point output performed by std::num_put::do_put.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/precision)
    streamsize precision();
    /// Manages the precision (i.e. how many digits are generated) of floating point output performed by std::num_put::do_put.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/precision)
    streamsize precision(streamsize new_precision);
    /// Puts the character ch back to the input stream so the next extracted character will be ch.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/putback)
    basic_istream& putback(char_type ch);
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
    /// Extracts characters from stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/read)
    basic_istream& read(char_type* s, std::streamsize count);
    /// Extracts up to count immediately available characters from the input stream. The extracted characters are stored into the character array pointed to by s.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/readsome)
    std::streamsize readsome(char_type* s, std::streamsize count);
    /// Registers a user-defined function which will be called by imbue(), std::basic_ios::copyfmt() and ~ios_base(). Every registered callback is called every time: the event type (a value of type event) is passed as its first argument, and may be used to distinguish between the callers.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/register_callback)
    void register_callback(event_callback function, int index);
    /// Sets input position indicator of the current associated streambuf object.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/seekg)
    basic_istream& seekg(pos_type pos);
    /// Sets input position indicator of the current associated streambuf object.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/seekg)
    basic_istream& seekg(off_type off, std::ios_base::seekdir dir);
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
    /// Synchronizes the input buffer with the associated data source.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/sync)
    int sync();
    /// Sets whether the standard C++ streams are synchronized to the standard C streams after each input/output operation.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/sync_with_stdio)
    static bool sync_with_stdio(bool sync = true);
    /// Returns input position indicator of the current associated streambuf object.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/tellg)
    pos_type tellg();
    /// Manages the tied stream. A tied stream is an output stream which is synchronized with the sequence controlled by the stream buffer (rdbuf()), that is, flush() is called on the tied stream before any input/output operation on *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/tie)
    std::basic_ostream<CharT, Traits>* tie();
    /// Manages the tied stream. A tied stream is an output stream which is synchronized with the sequence controlled by the stream buffer (rdbuf()), that is, flush() is called on the tied stream before any input/output operation on *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/tie)
    std::basic_ostream<CharT, Traits>* tie(std::basic_ostream<CharT, Traits>* str);
    /// Makes the most recently extracted character available again.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_istream/unget)
    basic_istream& unget();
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
  /// Discards leading whitespace from an input stream.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/ws)
  std::basic_istream<CharT, Traits>& ws(std::basic_istream<CharT, Traits>& is);
}
