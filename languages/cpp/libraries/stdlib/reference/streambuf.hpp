/// Qualify names in `std` after including `<streambuf>`.
namespace std {
  /// The class basic_streambuf controls input and output to a character sequence. It includes and provides access to
  /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf)
  class basic_streambuf {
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
  /// The class basic_streambuf controls input and output to a character sequence. It includes and provides access to
  /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf)
  class streambuf {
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
  /// The class basic_streambuf controls input and output to a character sequence. It includes and provides access to
  /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_streambuf)
  class wstreambuf {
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
}
