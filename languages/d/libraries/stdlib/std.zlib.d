import std.zlib;

/// `Compute the Adler-32 checksum of a buffer's worth of data.`
uint adler32(uint adler, const(void)[] buf);

/// `Compute the CRC32 checksum of a buffer's worth of data.`
uint crc32(uint crc, const(void)[] buf);

/// `Compress data`
ubyte[] compress(const(void)[] srcbuf, int level);

/// `Compress data`
ubyte[] compress(const(void)[] srcbuf);

/// Decompresses the data in srcbuf[]. Params: srcbuf = buffer containing the compressed data. destlen = size of the uncompressed data. It need not be accurate, but the decompression will be faster if the exact size is supplied. winbits = the base two logarithm of the maximum window size. Returns: the decompressed data.
void[] uncompress(const(void)[] srcbuf, size_t destlen = 0u, int winbits = 15);
/// Write the array elements using the current output and formatting settings.
void arrayPrint(ubyte[] array);
