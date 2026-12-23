/// Qualify names in `std` after including `<fstream>`.
namespace std {
  /// std::basic_filebuf is a std::basic_streambuf whose associated character sequence is a file. Both the input sequence and the output sequence are associated with the same file, and a joint file position is maintained for both operations. The restrictions on reading and writing a sequence with std::basic_filebuf are the same as std::FILEs.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_filebuf)
  class basic_filebuf {
    /// If a put area exist (e.g. file was opened for writing), first calls overflow(Traits::eof()) to write all pending output to the file, including any unshift sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_filebuf/close)
    std::basic_filebuf<CharT, Traits>* close();
    /// Returns pointers defining the get area.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/gptr)
    char_type* eback();
    /// Returns pointers defining the get area.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/gptr)
    char_type* egptr();
    /// Returns pointers defining the put area.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pptr)
    protected: char_type* epptr();
    /// Skips count characters in the get area. This is done by adding count to the get pointer. No checks are done for underflow.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/gbump)
    protected: void gbump(int count);
    /// Returns the associated locale.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/getloc)
    std::locale getloc();
    /// Returns pointers defining the get area.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/gptr)
    char_type* gptr();
    /// Changes the associated locale.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pubimbue)
    protected: virtual void imbue(const std::locale& loc);
    /// Returns the number of characters available in the get area. If a read position is available, effectively returns egptr() - gptr(), the size of the get area. In this case, the number of bytes returned is the number of bytes that can be extracted from the buffer without calling underflow().
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/in_avail)
    std::streamsize in_avail();
    /// Returns true if the most recent call to open() succeeded and there has been no call to close() since then.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_filebuf/is_open)
    bool is_open();
    /// If the associated file was already open (is_open() != false), returns a null pointer right away.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_filebuf/open)
    basic_filebuf* open(const char* s, std::ios_base::openmode mode);
    /// If the associated file was already open (is_open() != false), returns a null pointer right away.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_filebuf/open)
    basic_filebuf* open(const std::string& str, std::ios_base::openmode mode);
    /// If the associated file was already open (is_open() != false), returns a null pointer right away.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_filebuf/open)
    basic_filebuf* open(const std::filesystem::path& p, std::ios_base::openmode mode);
    /// If the associated file was already open (is_open() != false), returns a null pointer right away.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_filebuf/open)
    basic_filebuf* open(const std::filesystem::path::value_type* s, std::ios_base::openmode mode);
    /// Ensures that there is space at the put area for at least one character by saving some initial subsequence of characters starting at pbase() to the output sequence and updating the pointers to the put area (if needed). 
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/overflow)
    protected: virtual int_type overflow(int_type ch = Traits::eof());
    /// This function can only be called if any of the following condition is satisfied:
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pbackfail)
    protected: virtual int_type pbackfail(int_type c = Traits::eof());
    /// Returns pointers defining the put area.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pptr)
    protected: char_type* pbase();
    /// Repositions the put pointer (pptr()) by count characters, where count may be positive or negative. No checks are done for moving the pointer outside the put area [pbase(), epptr()).
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pbump)
    protected: void pbump(int count);
    /// Returns pointers defining the put area.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pptr)
    protected: char_type* pptr();
    /// Changes the associated locale.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pubimbue)
    std::locale pubimbue(const std::locale& loc);
    /// Sets the position indicator of the input and/or output sequence relative to some other position.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pubseekoff)
    pos_type pubseekoff(off_type off, std::ios_base::seekdir dir, std::ios_base::openmode which = ios_base::in | ios_base::out);
    /// Sets the position indicator of the input and/or output sequence to an absolute position.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pubseekpos)
    pos_type pubseekpos(pos_type pos, std::ios_base::openmode which = std::ios_base::in | std::ios_base::out);
    /// Calls setbuf(s, n) of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pubsetbuf)
    public: basic_streambuf<CharT, Traits>* pubsetbuf(char_type* s, std::streamsize n);
    /// Synchronizes the controlled character sequence (the buffers) with the associated character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pubsync)
    int pubsync();
    /// Reads one character and advances the input sequence by one character.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/sbumpc)
    int_type sbumpc();
    /// Sets the position indicator of the input and/or output sequence relative to some other position.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pubseekoff)
    protected: virtual pos_type seekoff(off_type off, std::ios_base::seekdir dir, std::ios_base::openmode which = ios_base::in | ios_base::out);
    /// Sets the position indicator of the input and/or output sequence to an absolute position.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pubseekpos)
    protected: virtual pos_type seekpos(pos_type pos, std::ios_base::openmode which = std::ios_base::in | std::ios_base::out);
    /// Calls setbuf(s, n) of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pubsetbuf)
    protected: virtual basic_streambuf<CharT, Traits>* setbuf(char_type* s, std::streamsize n);
    /// Sets the values of the pointers defining the get area.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/setg)
    protected: void setg(char_type* gbeg, char_type* gcurr, char_type* gend);
    /// Sets the values of the pointers defining the put area.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/setp)
    protected: void setp(char_type* pbeg, char_type* pend);
    /// Reads one character from the input sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/sgetc)
    int_type sgetc();
    /// Calls xsgetn(s, count) of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/sgetn)
    std::streamsize sgetn(char_type* s, std::streamsize count);
    /// Estimates the number of characters available for input in the associated character sequence. underflow() is guaranteed not to return Traits::eof() or throw an exception until at least that many characters are extracted.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/showmanyc)
    protected: virtual std::streamsize showmanyc();
    /// Advances the input sequence by one character and reads one character.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/snextc)
    int_type snextc();
    /// Puts back a character back to the get area.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/sputbackc)
    int_type sputbackc(char_type c);
    /// Writes one character to the output sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/sputc)
    int_type sputc(char_type ch);
    /// Calls xsputn(s, count) of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/sputn)
    std::streamsize sputn(const char_type* s, std::streamsize count);
    /// If a putback position is available in the get area (gptr() > eback()), then decrements the next pointer (gptr()) and returns the character it now points to.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/sungetc)
    int_type sungetc();
    /// Exchanges the contents of the stream buffer with those of other.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/swap)
    void swap(basic_streambuf& other);
    /// Synchronizes the controlled character sequence (the buffers) with the associated character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pubsync)
    protected: virtual int sync();
    /// Ensures that at least one character is available in the input area by updating the pointers to the input area (if needed). On success returns the value of that character and advances the value of the get pointer by one character. On failure returns traits::eof().
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/uflow)
    protected: virtual int_type uflow();
    /// Ensures that at least one character is available in the input area by updating the pointers to the input area (if needed) and reading more data in from the input sequence (if applicable). Returns the value of that character (converted to int_type with Traits::to_int_type(c)) on success or Traits::eof() on failure.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/underflow)
    protected: virtual int_type underflow();
    /// Calls xsgetn(s, count) of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/sgetn)
    protected: virtual std::streamsize xsgetn(char_type* s, std::streamsize count);
    /// Calls xsputn(s, count) of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/sputn)
    protected: virtual std::streamsize xsputn(const char_type* s, std::streamsize count);
  };
  /// The class template basic_fstream implements high-level input/output operations on file based streams. It interfaces a file-based streambuffer (std::basic_filebuf) with the high-level interface of (std::basic_iostream).
  /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_fstream)
  class basic_fstream {
    /// Returns true if non-recoverable error has occurred on the associated stream. Specifically, returns true if badbit is set in rdstate().
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/bad)
    bool bad();
    /// Sets the stream error state flags by assigning them the value of state. By default, assigns std::ios_base::goodbit which has the effect of clearing all error state flags.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/clear)
    void clear(std::ios_base::iostate state = std::ios_base::goodbit);
    /// Closes the associated file.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_fstream/close)
    void close();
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
    /// Checks if the file stream has an associated file.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_fstream/is_open)
    bool is_open();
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
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_fstream/open)
    void open(const char* filename, std::ios_base::openmode mode = std::ios_base::in | std::ios_base::out);
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_fstream/open)
    void open(const std::filesystem::path::value_type* filename, std::ios_base::openmode mode = std::ios_base::in | std::ios_base::out);
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_fstream/open)
    void open(const std::string& filename, std::ios_base::openmode mode = std::ios_base::in | std::ios_base::out);
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_fstream/open)
    void open(const std::filesystem::path& filename, std::ios_base::openmode mode = std::ios_base::in | std::ios_base::out);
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
    /// Exchanges the state with another input/output stream object. Effectively calls basic_istream<CharT,Traits>::swap(other).
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_iostream/swap)
    protected: void swap(basic_iostream& other);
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
  /// The class template basic_ifstream implements high-level input operations on file-based streams. It interfaces a file-based streambuffer (std::basic_filebuf) with the high-level interface of (std::basic_istream).
  /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ifstream)
  class basic_ifstream {
    /// Returns true if non-recoverable error has occurred on the associated stream. Specifically, returns true if badbit is set in rdstate().
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/bad)
    bool bad();
    /// Sets the stream error state flags by assigning them the value of state. By default, assigns std::ios_base::goodbit which has the effect of clearing all error state flags.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/clear)
    void clear(std::ios_base::iostate state = std::ios_base::goodbit);
    /// Closes the associated file.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ifstream/close)
    void close();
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
    /// Checks if the file stream has an associated file.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ifstream/is_open)
    bool is_open();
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
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ifstream/open)
    void open(const char* filename, std::ios_base::openmode mode = std::ios_base::in);
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ifstream/open)
    void open(const std::filesystem::path::value_type* filename, std::ios_base::openmode mode = std::ios_base::in);
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ifstream/open)
    void open(const std::string& filename, std::ios_base::openmode mode = std::ios_base::in);
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ifstream/open)
    void open(const std::filesystem::path& filename, std::ios_base::openmode mode = std::ios_base::in);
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
  /// The class template basic_ofstream implements high-level output operations on file based streams. It interfaces a file-based streambuffer (std::basic_filebuf) with the high-level interface of (std::basic_ostream).
  /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ofstream)
  class basic_ofstream {
    /// Returns true if non-recoverable error has occurred on the associated stream. Specifically, returns true if badbit is set in rdstate().
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/bad)
    bool bad();
    /// Sets the stream error state flags by assigning them the value of state. By default, assigns std::ios_base::goodbit which has the effect of clearing all error state flags.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/clear)
    void clear(std::ios_base::iostate state = std::ios_base::goodbit);
    /// Closes the associated file.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ofstream/close)
    void close();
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
    /// Returns the current locale associated with the stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/getloc)
    std::locale getloc();
    /// Returns true if the most recent I/O operation on the stream completed successfully. Specifically, returns result of rdstate() == 0.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/good)
    bool good();
    /// Replaces the current locale. Effectively calls ios_base::imbue(loc) and if there is an associated stream buffer (rdbuf() != 0), then calls rdbuf()->pubimbue(loc).
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/imbue)
    std::locale imbue(const std::locale& loc);
    /// Sets the associated stream buffer to sb and initializes the internal state.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/init)
    protected: void init(std::basic_streambuf<CharT,Traits>* sb);
    /// Checks if the file stream has an associated file.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ofstream/is_open)
    bool is_open();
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
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ofstream/open)
    void open(const char* filename, std::ios_base::openmode mode = std::ios_base::out);
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ofstream/open)
    void open(const std::filesystem::path::value_type* filename, std::ios_base::openmode mode = std::ios_base::out);
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ofstream/open)
    void open(const std::string& filename, std::ios_base::openmode mode = std::ios_base::out);
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ofstream/open)
    void open(const std::filesystem::path& filename, std::ios_base::openmode mode = std::ios_base::out);
    /// Manages the precision (i.e. how many digits are generated) of floating point output performed by std::num_put::do_put.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/precision)
    streamsize precision();
    /// Manages the precision (i.e. how many digits are generated) of floating point output performed by std::num_put::do_put.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/precision)
    streamsize precision(streamsize new_precision);
    /// Behaves as an UnformattedOutputFunction. After constructing and checking the sentry object, writes the character ch to the output stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ostream/put)
    basic_ostream& put(char_type ch);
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
    /// Calls basic_ios::swap(rhs) to swap all data members of the base class, except for rdbuf(), between *this and rhs. This swap function is protected: it is called by the swap functions of the swappable output stream classes std::basic_ofstream and std::basic_ostringstream, which know how to correctly swap the associated streambuffers.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ostream/swap)
    protected: void swap(basic_ostream& rhs);
    /// Sets whether the standard C++ streams are synchronized to the standard C streams after each input/output operation.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/sync_with_stdio)
    static bool sync_with_stdio(bool sync = true);
    /// Returns the output position indicator of the current associated streambuf object.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ostream/tellp)
    pos_type tellp();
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
    /// Behaves as an UnformattedOutputFunction. After constructing and checking the sentry object, outputs the characters from successive locations in the character array whose first element is pointed to by s. Characters are inserted into the output sequence until one of the following occurs:
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ostream/write)
    basic_ostream& write(const char_type* s, std::streamsize count);
    /// Returns a unique (program-wide) index value that can be used to access one long and one void* elements in the private storage of std::ios_base by calling iword() and pword(). The call to xalloc does not allocate memory.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/xalloc)
    static int xalloc();
  };
  /// std::basic_filebuf is a std::basic_streambuf whose associated character sequence is a file. Both the input sequence and the output sequence are associated with the same file, and a joint file position is maintained for both operations. The restrictions on reading and writing a sequence with std::basic_filebuf are the same as std::FILEs.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_filebuf)
  class filebuf {
    /// If a put area exist (e.g. file was opened for writing), first calls overflow(Traits::eof()) to write all pending output to the file, including any unshift sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_filebuf/close)
    std::basic_filebuf<CharT, Traits>* close();
    /// Returns pointers defining the get area.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/gptr)
    char_type* eback();
    /// Returns pointers defining the get area.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/gptr)
    char_type* egptr();
    /// Returns pointers defining the put area.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pptr)
    protected: char_type* epptr();
    /// Skips count characters in the get area. This is done by adding count to the get pointer. No checks are done for underflow.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/gbump)
    protected: void gbump(int count);
    /// Returns the associated locale.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/getloc)
    std::locale getloc();
    /// Returns pointers defining the get area.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/gptr)
    char_type* gptr();
    /// Changes the associated locale.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pubimbue)
    protected: virtual void imbue(const std::locale& loc);
    /// Returns the number of characters available in the get area. If a read position is available, effectively returns egptr() - gptr(), the size of the get area. In this case, the number of bytes returned is the number of bytes that can be extracted from the buffer without calling underflow().
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/in_avail)
    std::streamsize in_avail();
    /// Returns true if the most recent call to open() succeeded and there has been no call to close() since then.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_filebuf/is_open)
    bool is_open();
    /// If the associated file was already open (is_open() != false), returns a null pointer right away.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_filebuf/open)
    basic_filebuf* open(const char* s, std::ios_base::openmode mode);
    /// If the associated file was already open (is_open() != false), returns a null pointer right away.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_filebuf/open)
    basic_filebuf* open(const std::string& str, std::ios_base::openmode mode);
    /// If the associated file was already open (is_open() != false), returns a null pointer right away.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_filebuf/open)
    basic_filebuf* open(const std::filesystem::path& p, std::ios_base::openmode mode);
    /// If the associated file was already open (is_open() != false), returns a null pointer right away.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_filebuf/open)
    basic_filebuf* open(const std::filesystem::path::value_type* s, std::ios_base::openmode mode);
    /// Ensures that there is space at the put area for at least one character by saving some initial subsequence of characters starting at pbase() to the output sequence and updating the pointers to the put area (if needed). 
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/overflow)
    protected: virtual int_type overflow(int_type ch = Traits::eof());
    /// This function can only be called if any of the following condition is satisfied:
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pbackfail)
    protected: virtual int_type pbackfail(int_type c = Traits::eof());
    /// Returns pointers defining the put area.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pptr)
    protected: char_type* pbase();
    /// Repositions the put pointer (pptr()) by count characters, where count may be positive or negative. No checks are done for moving the pointer outside the put area [pbase(), epptr()).
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pbump)
    protected: void pbump(int count);
    /// Returns pointers defining the put area.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pptr)
    protected: char_type* pptr();
    /// Changes the associated locale.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pubimbue)
    std::locale pubimbue(const std::locale& loc);
    /// Sets the position indicator of the input and/or output sequence relative to some other position.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pubseekoff)
    pos_type pubseekoff(off_type off, std::ios_base::seekdir dir, std::ios_base::openmode which = ios_base::in | ios_base::out);
    /// Sets the position indicator of the input and/or output sequence to an absolute position.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pubseekpos)
    pos_type pubseekpos(pos_type pos, std::ios_base::openmode which = std::ios_base::in | std::ios_base::out);
    /// Calls setbuf(s, n) of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pubsetbuf)
    public: basic_streambuf<CharT, Traits>* pubsetbuf(char_type* s, std::streamsize n);
    /// Synchronizes the controlled character sequence (the buffers) with the associated character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pubsync)
    int pubsync();
    /// Reads one character and advances the input sequence by one character.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/sbumpc)
    int_type sbumpc();
    /// Sets the position indicator of the input and/or output sequence relative to some other position.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pubseekoff)
    protected: virtual pos_type seekoff(off_type off, std::ios_base::seekdir dir, std::ios_base::openmode which = ios_base::in | ios_base::out);
    /// Sets the position indicator of the input and/or output sequence to an absolute position.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pubseekpos)
    protected: virtual pos_type seekpos(pos_type pos, std::ios_base::openmode which = std::ios_base::in | std::ios_base::out);
    /// Calls setbuf(s, n) of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pubsetbuf)
    protected: virtual basic_streambuf<CharT, Traits>* setbuf(char_type* s, std::streamsize n);
    /// Sets the values of the pointers defining the get area.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/setg)
    protected: void setg(char_type* gbeg, char_type* gcurr, char_type* gend);
    /// Sets the values of the pointers defining the put area.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/setp)
    protected: void setp(char_type* pbeg, char_type* pend);
    /// Reads one character from the input sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/sgetc)
    int_type sgetc();
    /// Calls xsgetn(s, count) of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/sgetn)
    std::streamsize sgetn(char_type* s, std::streamsize count);
    /// Estimates the number of characters available for input in the associated character sequence. underflow() is guaranteed not to return Traits::eof() or throw an exception until at least that many characters are extracted.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/showmanyc)
    protected: virtual std::streamsize showmanyc();
    /// Advances the input sequence by one character and reads one character.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/snextc)
    int_type snextc();
    /// Puts back a character back to the get area.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/sputbackc)
    int_type sputbackc(char_type c);
    /// Writes one character to the output sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/sputc)
    int_type sputc(char_type ch);
    /// Calls xsputn(s, count) of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/sputn)
    std::streamsize sputn(const char_type* s, std::streamsize count);
    /// If a putback position is available in the get area (gptr() > eback()), then decrements the next pointer (gptr()) and returns the character it now points to.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/sungetc)
    int_type sungetc();
    /// Exchanges the contents of the stream buffer with those of other.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/swap)
    void swap(basic_streambuf& other);
    /// Synchronizes the controlled character sequence (the buffers) with the associated character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pubsync)
    protected: virtual int sync();
    /// Ensures that at least one character is available in the input area by updating the pointers to the input area (if needed). On success returns the value of that character and advances the value of the get pointer by one character. On failure returns traits::eof().
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/uflow)
    protected: virtual int_type uflow();
    /// Ensures that at least one character is available in the input area by updating the pointers to the input area (if needed) and reading more data in from the input sequence (if applicable). Returns the value of that character (converted to int_type with Traits::to_int_type(c)) on success or Traits::eof() on failure.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/underflow)
    protected: virtual int_type underflow();
    /// Calls xsgetn(s, count) of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/sgetn)
    protected: virtual std::streamsize xsgetn(char_type* s, std::streamsize count);
    /// Calls xsputn(s, count) of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/sputn)
    protected: virtual std::streamsize xsputn(const char_type* s, std::streamsize count);
  };
  /// The class template basic_fstream implements high-level input/output operations on file based streams. It interfaces a file-based streambuffer (std::basic_filebuf) with the high-level interface of (std::basic_iostream).
  /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_fstream)
  class fstream {
    /// Returns true if non-recoverable error has occurred on the associated stream. Specifically, returns true if badbit is set in rdstate().
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/bad)
    bool bad();
    /// Sets the stream error state flags by assigning them the value of state. By default, assigns std::ios_base::goodbit which has the effect of clearing all error state flags.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/clear)
    void clear(std::ios_base::iostate state = std::ios_base::goodbit);
    /// Closes the associated file.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_fstream/close)
    void close();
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
    /// Checks if the file stream has an associated file.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_fstream/is_open)
    bool is_open();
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
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_fstream/open)
    void open(const char* filename, std::ios_base::openmode mode = std::ios_base::in | std::ios_base::out);
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_fstream/open)
    void open(const std::filesystem::path::value_type* filename, std::ios_base::openmode mode = std::ios_base::in | std::ios_base::out);
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_fstream/open)
    void open(const std::string& filename, std::ios_base::openmode mode = std::ios_base::in | std::ios_base::out);
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_fstream/open)
    void open(const std::filesystem::path& filename, std::ios_base::openmode mode = std::ios_base::in | std::ios_base::out);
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
    /// Exchanges the state with another input/output stream object. Effectively calls basic_istream<CharT,Traits>::swap(other).
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_iostream/swap)
    protected: void swap(basic_iostream& other);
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
  /// The class template basic_ifstream implements high-level input operations on file-based streams. It interfaces a file-based streambuffer (std::basic_filebuf) with the high-level interface of (std::basic_istream).
  /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ifstream)
  class ifstream {
    /// Returns true if non-recoverable error has occurred on the associated stream. Specifically, returns true if badbit is set in rdstate().
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/bad)
    bool bad();
    /// Sets the stream error state flags by assigning them the value of state. By default, assigns std::ios_base::goodbit which has the effect of clearing all error state flags.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/clear)
    void clear(std::ios_base::iostate state = std::ios_base::goodbit);
    /// Closes the associated file.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ifstream/close)
    void close();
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
    /// Checks if the file stream has an associated file.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ifstream/is_open)
    bool is_open();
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
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ifstream/open)
    void open(const char* filename, std::ios_base::openmode mode = std::ios_base::in);
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ifstream/open)
    void open(const std::filesystem::path::value_type* filename, std::ios_base::openmode mode = std::ios_base::in);
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ifstream/open)
    void open(const std::string& filename, std::ios_base::openmode mode = std::ios_base::in);
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ifstream/open)
    void open(const std::filesystem::path& filename, std::ios_base::openmode mode = std::ios_base::in);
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
  /// The class template basic_ofstream implements high-level output operations on file based streams. It interfaces a file-based streambuffer (std::basic_filebuf) with the high-level interface of (std::basic_ostream).
  /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ofstream)
  class ofstream {
    /// Returns true if non-recoverable error has occurred on the associated stream. Specifically, returns true if badbit is set in rdstate().
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/bad)
    bool bad();
    /// Sets the stream error state flags by assigning them the value of state. By default, assigns std::ios_base::goodbit which has the effect of clearing all error state flags.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/clear)
    void clear(std::ios_base::iostate state = std::ios_base::goodbit);
    /// Closes the associated file.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ofstream/close)
    void close();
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
    /// Returns the current locale associated with the stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/getloc)
    std::locale getloc();
    /// Returns true if the most recent I/O operation on the stream completed successfully. Specifically, returns result of rdstate() == 0.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/good)
    bool good();
    /// Replaces the current locale. Effectively calls ios_base::imbue(loc) and if there is an associated stream buffer (rdbuf() != 0), then calls rdbuf()->pubimbue(loc).
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/imbue)
    std::locale imbue(const std::locale& loc);
    /// Sets the associated stream buffer to sb and initializes the internal state.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/init)
    protected: void init(std::basic_streambuf<CharT,Traits>* sb);
    /// Checks if the file stream has an associated file.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ofstream/is_open)
    bool is_open();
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
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ofstream/open)
    void open(const char* filename, std::ios_base::openmode mode = std::ios_base::out);
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ofstream/open)
    void open(const std::filesystem::path::value_type* filename, std::ios_base::openmode mode = std::ios_base::out);
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ofstream/open)
    void open(const std::string& filename, std::ios_base::openmode mode = std::ios_base::out);
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ofstream/open)
    void open(const std::filesystem::path& filename, std::ios_base::openmode mode = std::ios_base::out);
    /// Manages the precision (i.e. how many digits are generated) of floating point output performed by std::num_put::do_put.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/precision)
    streamsize precision();
    /// Manages the precision (i.e. how many digits are generated) of floating point output performed by std::num_put::do_put.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/precision)
    streamsize precision(streamsize new_precision);
    /// Behaves as an UnformattedOutputFunction. After constructing and checking the sentry object, writes the character ch to the output stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ostream/put)
    basic_ostream& put(char_type ch);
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
    /// Calls basic_ios::swap(rhs) to swap all data members of the base class, except for rdbuf(), between *this and rhs. This swap function is protected: it is called by the swap functions of the swappable output stream classes std::basic_ofstream and std::basic_ostringstream, which know how to correctly swap the associated streambuffers.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ostream/swap)
    protected: void swap(basic_ostream& rhs);
    /// Sets whether the standard C++ streams are synchronized to the standard C streams after each input/output operation.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/sync_with_stdio)
    static bool sync_with_stdio(bool sync = true);
    /// Returns the output position indicator of the current associated streambuf object.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ostream/tellp)
    pos_type tellp();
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
    /// Behaves as an UnformattedOutputFunction. After constructing and checking the sentry object, outputs the characters from successive locations in the character array whose first element is pointed to by s. Characters are inserted into the output sequence until one of the following occurs:
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ostream/write)
    basic_ostream& write(const char_type* s, std::streamsize count);
    /// Returns a unique (program-wide) index value that can be used to access one long and one void* elements in the private storage of std::ios_base by calling iword() and pword(). The call to xalloc does not allocate memory.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/xalloc)
    static int xalloc();
  };
  /// std::basic_filebuf is a std::basic_streambuf whose associated character sequence is a file. Both the input sequence and the output sequence are associated with the same file, and a joint file position is maintained for both operations. The restrictions on reading and writing a sequence with std::basic_filebuf are the same as std::FILEs.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_filebuf)
  class wfilebuf {
    /// If a put area exist (e.g. file was opened for writing), first calls overflow(Traits::eof()) to write all pending output to the file, including any unshift sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_filebuf/close)
    std::basic_filebuf<CharT, Traits>* close();
    /// Returns pointers defining the get area.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/gptr)
    char_type* eback();
    /// Returns pointers defining the get area.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/gptr)
    char_type* egptr();
    /// Returns pointers defining the put area.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pptr)
    protected: char_type* epptr();
    /// Skips count characters in the get area. This is done by adding count to the get pointer. No checks are done for underflow.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/gbump)
    protected: void gbump(int count);
    /// Returns the associated locale.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/getloc)
    std::locale getloc();
    /// Returns pointers defining the get area.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/gptr)
    char_type* gptr();
    /// Changes the associated locale.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pubimbue)
    protected: virtual void imbue(const std::locale& loc);
    /// Returns the number of characters available in the get area. If a read position is available, effectively returns egptr() - gptr(), the size of the get area. In this case, the number of bytes returned is the number of bytes that can be extracted from the buffer without calling underflow().
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/in_avail)
    std::streamsize in_avail();
    /// Returns true if the most recent call to open() succeeded and there has been no call to close() since then.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_filebuf/is_open)
    bool is_open();
    /// If the associated file was already open (is_open() != false), returns a null pointer right away.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_filebuf/open)
    basic_filebuf* open(const char* s, std::ios_base::openmode mode);
    /// If the associated file was already open (is_open() != false), returns a null pointer right away.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_filebuf/open)
    basic_filebuf* open(const std::string& str, std::ios_base::openmode mode);
    /// If the associated file was already open (is_open() != false), returns a null pointer right away.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_filebuf/open)
    basic_filebuf* open(const std::filesystem::path& p, std::ios_base::openmode mode);
    /// If the associated file was already open (is_open() != false), returns a null pointer right away.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_filebuf/open)
    basic_filebuf* open(const std::filesystem::path::value_type* s, std::ios_base::openmode mode);
    /// Ensures that there is space at the put area for at least one character by saving some initial subsequence of characters starting at pbase() to the output sequence and updating the pointers to the put area (if needed). 
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/overflow)
    protected: virtual int_type overflow(int_type ch = Traits::eof());
    /// This function can only be called if any of the following condition is satisfied:
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pbackfail)
    protected: virtual int_type pbackfail(int_type c = Traits::eof());
    /// Returns pointers defining the put area.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pptr)
    protected: char_type* pbase();
    /// Repositions the put pointer (pptr()) by count characters, where count may be positive or negative. No checks are done for moving the pointer outside the put area [pbase(), epptr()).
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pbump)
    protected: void pbump(int count);
    /// Returns pointers defining the put area.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pptr)
    protected: char_type* pptr();
    /// Changes the associated locale.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pubimbue)
    std::locale pubimbue(const std::locale& loc);
    /// Sets the position indicator of the input and/or output sequence relative to some other position.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pubseekoff)
    pos_type pubseekoff(off_type off, std::ios_base::seekdir dir, std::ios_base::openmode which = ios_base::in | ios_base::out);
    /// Sets the position indicator of the input and/or output sequence to an absolute position.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pubseekpos)
    pos_type pubseekpos(pos_type pos, std::ios_base::openmode which = std::ios_base::in | std::ios_base::out);
    /// Calls setbuf(s, n) of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pubsetbuf)
    public: basic_streambuf<CharT, Traits>* pubsetbuf(char_type* s, std::streamsize n);
    /// Synchronizes the controlled character sequence (the buffers) with the associated character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pubsync)
    int pubsync();
    /// Reads one character and advances the input sequence by one character.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/sbumpc)
    int_type sbumpc();
    /// Sets the position indicator of the input and/or output sequence relative to some other position.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pubseekoff)
    protected: virtual pos_type seekoff(off_type off, std::ios_base::seekdir dir, std::ios_base::openmode which = ios_base::in | ios_base::out);
    /// Sets the position indicator of the input and/or output sequence to an absolute position.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pubseekpos)
    protected: virtual pos_type seekpos(pos_type pos, std::ios_base::openmode which = std::ios_base::in | std::ios_base::out);
    /// Calls setbuf(s, n) of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pubsetbuf)
    protected: virtual basic_streambuf<CharT, Traits>* setbuf(char_type* s, std::streamsize n);
    /// Sets the values of the pointers defining the get area.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/setg)
    protected: void setg(char_type* gbeg, char_type* gcurr, char_type* gend);
    /// Sets the values of the pointers defining the put area.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/setp)
    protected: void setp(char_type* pbeg, char_type* pend);
    /// Reads one character from the input sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/sgetc)
    int_type sgetc();
    /// Calls xsgetn(s, count) of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/sgetn)
    std::streamsize sgetn(char_type* s, std::streamsize count);
    /// Estimates the number of characters available for input in the associated character sequence. underflow() is guaranteed not to return Traits::eof() or throw an exception until at least that many characters are extracted.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/showmanyc)
    protected: virtual std::streamsize showmanyc();
    /// Advances the input sequence by one character and reads one character.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/snextc)
    int_type snextc();
    /// Puts back a character back to the get area.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/sputbackc)
    int_type sputbackc(char_type c);
    /// Writes one character to the output sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/sputc)
    int_type sputc(char_type ch);
    /// Calls xsputn(s, count) of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/sputn)
    std::streamsize sputn(const char_type* s, std::streamsize count);
    /// If a putback position is available in the get area (gptr() > eback()), then decrements the next pointer (gptr()) and returns the character it now points to.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/sungetc)
    int_type sungetc();
    /// Exchanges the contents of the stream buffer with those of other.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/swap)
    void swap(basic_streambuf& other);
    /// Synchronizes the controlled character sequence (the buffers) with the associated character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/pubsync)
    protected: virtual int sync();
    /// Ensures that at least one character is available in the input area by updating the pointers to the input area (if needed). On success returns the value of that character and advances the value of the get pointer by one character. On failure returns traits::eof().
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/uflow)
    protected: virtual int_type uflow();
    /// Ensures that at least one character is available in the input area by updating the pointers to the input area (if needed) and reading more data in from the input sequence (if applicable). Returns the value of that character (converted to int_type with Traits::to_int_type(c)) on success or Traits::eof() on failure.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/underflow)
    protected: virtual int_type underflow();
    /// Calls xsgetn(s, count) of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/sgetn)
    protected: virtual std::streamsize xsgetn(char_type* s, std::streamsize count);
    /// Calls xsputn(s, count) of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf/sputn)
    protected: virtual std::streamsize xsputn(const char_type* s, std::streamsize count);
  };
  /// The class template basic_fstream implements high-level input/output operations on file based streams. It interfaces a file-based streambuffer (std::basic_filebuf) with the high-level interface of (std::basic_iostream).
  /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_fstream)
  class wfstream {
    /// Returns true if non-recoverable error has occurred on the associated stream. Specifically, returns true if badbit is set in rdstate().
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/bad)
    bool bad();
    /// Sets the stream error state flags by assigning them the value of state. By default, assigns std::ios_base::goodbit which has the effect of clearing all error state flags.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/clear)
    void clear(std::ios_base::iostate state = std::ios_base::goodbit);
    /// Closes the associated file.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_fstream/close)
    void close();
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
    /// Checks if the file stream has an associated file.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_fstream/is_open)
    bool is_open();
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
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_fstream/open)
    void open(const char* filename, std::ios_base::openmode mode = std::ios_base::in | std::ios_base::out);
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_fstream/open)
    void open(const std::filesystem::path::value_type* filename, std::ios_base::openmode mode = std::ios_base::in | std::ios_base::out);
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_fstream/open)
    void open(const std::string& filename, std::ios_base::openmode mode = std::ios_base::in | std::ios_base::out);
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_fstream/open)
    void open(const std::filesystem::path& filename, std::ios_base::openmode mode = std::ios_base::in | std::ios_base::out);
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
    /// Exchanges the state with another input/output stream object. Effectively calls basic_istream<CharT,Traits>::swap(other).
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_iostream/swap)
    protected: void swap(basic_iostream& other);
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
  /// The class template basic_ifstream implements high-level input operations on file-based streams. It interfaces a file-based streambuffer (std::basic_filebuf) with the high-level interface of (std::basic_istream).
  /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ifstream)
  class wifstream {
    /// Returns true if non-recoverable error has occurred on the associated stream. Specifically, returns true if badbit is set in rdstate().
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/bad)
    bool bad();
    /// Sets the stream error state flags by assigning them the value of state. By default, assigns std::ios_base::goodbit which has the effect of clearing all error state flags.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/clear)
    void clear(std::ios_base::iostate state = std::ios_base::goodbit);
    /// Closes the associated file.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ifstream/close)
    void close();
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
    /// Checks if the file stream has an associated file.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ifstream/is_open)
    bool is_open();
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
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ifstream/open)
    void open(const char* filename, std::ios_base::openmode mode = std::ios_base::in);
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ifstream/open)
    void open(const std::filesystem::path::value_type* filename, std::ios_base::openmode mode = std::ios_base::in);
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ifstream/open)
    void open(const std::string& filename, std::ios_base::openmode mode = std::ios_base::in);
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ifstream/open)
    void open(const std::filesystem::path& filename, std::ios_base::openmode mode = std::ios_base::in);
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
  /// The class template basic_ofstream implements high-level output operations on file based streams. It interfaces a file-based streambuffer (std::basic_filebuf) with the high-level interface of (std::basic_ostream).
  /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ofstream)
  class wofstream {
    /// Returns true if non-recoverable error has occurred on the associated stream. Specifically, returns true if badbit is set in rdstate().
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/bad)
    bool bad();
    /// Sets the stream error state flags by assigning them the value of state. By default, assigns std::ios_base::goodbit which has the effect of clearing all error state flags.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/clear)
    void clear(std::ios_base::iostate state = std::ios_base::goodbit);
    /// Closes the associated file.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ofstream/close)
    void close();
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
    /// Returns the current locale associated with the stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/getloc)
    std::locale getloc();
    /// Returns true if the most recent I/O operation on the stream completed successfully. Specifically, returns result of rdstate() == 0.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/good)
    bool good();
    /// Replaces the current locale. Effectively calls ios_base::imbue(loc) and if there is an associated stream buffer (rdbuf() != 0), then calls rdbuf()->pubimbue(loc).
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/imbue)
    std::locale imbue(const std::locale& loc);
    /// Sets the associated stream buffer to sb and initializes the internal state.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ios/init)
    protected: void init(std::basic_streambuf<CharT,Traits>* sb);
    /// Checks if the file stream has an associated file.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ofstream/is_open)
    bool is_open();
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
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ofstream/open)
    void open(const char* filename, std::ios_base::openmode mode = std::ios_base::out);
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ofstream/open)
    void open(const std::filesystem::path::value_type* filename, std::ios_base::openmode mode = std::ios_base::out);
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ofstream/open)
    void open(const std::string& filename, std::ios_base::openmode mode = std::ios_base::out);
    /// Opens and associates the file with name filename with the file stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ofstream/open)
    void open(const std::filesystem::path& filename, std::ios_base::openmode mode = std::ios_base::out);
    /// Manages the precision (i.e. how many digits are generated) of floating point output performed by std::num_put::do_put.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/precision)
    streamsize precision();
    /// Manages the precision (i.e. how many digits are generated) of floating point output performed by std::num_put::do_put.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/precision)
    streamsize precision(streamsize new_precision);
    /// Behaves as an UnformattedOutputFunction. After constructing and checking the sentry object, writes the character ch to the output stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ostream/put)
    basic_ostream& put(char_type ch);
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
    /// Calls basic_ios::swap(rhs) to swap all data members of the base class, except for rdbuf(), between *this and rhs. This swap function is protected: it is called by the swap functions of the swappable output stream classes std::basic_ofstream and std::basic_ostringstream, which know how to correctly swap the associated streambuffers.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ostream/swap)
    protected: void swap(basic_ostream& rhs);
    /// Sets whether the standard C++ streams are synchronized to the standard C streams after each input/output operation.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/sync_with_stdio)
    static bool sync_with_stdio(bool sync = true);
    /// Returns the output position indicator of the current associated streambuf object.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ostream/tellp)
    pos_type tellp();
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
    /// Behaves as an UnformattedOutputFunction. After constructing and checking the sentry object, outputs the characters from successive locations in the character array whose first element is pointed to by s. Characters are inserted into the output sequence until one of the following occurs:
    /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ostream/write)
    basic_ostream& write(const char_type* s, std::streamsize count);
    /// Returns a unique (program-wide) index value that can be used to access one long and one void* elements in the private storage of std::ios_base by calling iword() and pword(). The call to xalloc does not allocate memory.
    /// [cppreference](https://en.cppreference.com/w/cpp/io/ios_base/xalloc)
    static int xalloc();
  };
}
