import std.net.curl;

/// HTTP/FTP download to local file system.
void download(Conn = AutoProtocol)(const(char)[] url, string saveToPath, Conn conn = Conn());

/// Upload file from local files system using the HTTP or FTP protocol.
void upload(Conn = AutoProtocol)(string loadFromPath, const(char)[] url, Conn conn = Conn());

/// HTTP/FTP get content.
T[] get(Conn = AutoProtocol, T = char)(const(char)[] url, Conn conn = Conn());

/// HTTP post content.
T[] post(T = char, PostUnit)(const(char)[] url, const(PostUnit)[] postData, HTTP conn = HTTP());

/// HTTP post content.
T[] post(T = char)(const(char)[] url, string[string] postDict, HTTP conn = HTTP());

/// HTTP/FTP put content.
T[] put(Conn = AutoProtocol, T = char, PutUnit);

/// HTTP/FTP delete content.
void del(Conn = AutoProtocol)(const(char)[] url, Conn conn = Conn());

/// HTTP options request.
T[] options(T = char)(const(char)[] url, HTTP conn = HTTP());

/// HTTP trace request.
T[] trace(T = char)(const(char)[] url, HTTP conn = HTTP());

/// HTTP connect request.
T[] connect(T = char)(const(char)[] url, HTTP conn = HTTP());

/// HTTP patch content.
T[] patch(T = char, PatchUnit);
/// Reuse an input buffer while iterating over lines. Copy a line before advancing if its contents must survive the next read.
struct ByLineBuffer(Char);

/// HTTP/FTP fetch content as a range of lines.
auto byLine(Conn = AutoProtocol, Terminator = char, Char = char);

/// HTTP/FTP fetch content as a range of chunks.
auto byChunk(Conn = AutoProtocol);

/// HTTP/FTP fetch content as a range of lines asynchronously.
auto byLineAsync(Conn = AutoProtocol, Terminator = char, Char = char, PostUnit);

/// HTTP/FTP fetch content as a range of lines asynchronously.
auto byLineAsync(Conn = AutoProtocol, Terminator = char, Char = char);

/// HTTP/FTP fetch content as a range of chunks asynchronously.
auto byChunkAsync(Conn = AutoProtocol, PostUnit);

/// HTTP/FTP fetch content as a range of chunks asynchronously.
auto byChunkAsync(Conn = AutoProtocol);
