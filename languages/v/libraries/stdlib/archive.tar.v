// `tar` is a module to access tar archives.
module tar
  // Select one of the block header alternatives in `archive.tar`. Use the named variants when matching a value.
  pub enum BlockHeader
  // Select one of the block special alternatives in `archive.tar`. Returned by `tar.Read.get_special()`.
  pub enum BlockSpecial

  // ReadResult is returned by ReadResultFn
  pub enum ReadResult

  // read_all decompresses the given `tar_gz` array with all the tar blocks.
  // Then calls untar method `read_all` to read all the blocks at once.
  // A read result is returned which can be of the type stop early or an error.
  pub fn (s Decompressor) read_all(tar_gz []u8) !ReadResult

  // read_chunks decompresses the given `tar_gz` array by chunks of
  // 32768 bytes which can hold up to 64 tar blocks of 512 bytes each.
  // Then calls untar method read_block with ChunksReader dispatcher.
  // A read result is returned which can be of the type stop early or an error.
  pub fn (s Decompressor) read_chunks(tar_gz []u8) !ReadResult

  // get_block_number returns the consecutive number of this read.
  pub fn (s Read) get_block_number() int

  // get_path returns the path of this read. The path is valid for blocks of types
  // directory, file and file data.
  pub fn (s Read) get_path() string

  // get_special returns the special type of the Read.
  pub fn (s Read) get_special() BlockSpecial

  // str returns a string representation with block number, path, special type and stop early.
  pub fn (s Read) str() string

  // read_all_blocks parses the data blocks of any decompressed *.tar.gz array.
  // The data blocks length must be divisible by 512.
  pub fn (s Untar) read_all_blocks(blocks []u8) !ReadResult

  // read_single_block parses one data block at a time.
  // The data block length must be 512. Two consecutive no data blocks
  // have 512 zeroes returns a .end_archive result.
  pub fn (s Untar) read_single_block(block []u8) !ReadResult

  // str returns a string representation with max_blocks and last read.
  pub fn (s Untar) str() string

  // new_debug_reader returns a DebugReader
  pub fn new_debug_reader() &DebugReader

  // new_decompressor returns a Decompressor to decompress a tar.gz file
  // A given Untar with a registered Reader will read the blocks.
  pub fn new_decompressor(untar &Untar) &Decompressor

  // new_untar builds a untar with a given Reader.
  pub fn new_untar(reader Reader) &Untar

  // read_tar_file reads a given local .tar file and parses all blocks with a
  // given reader.
  pub fn read_tar_file(path string, reader Reader) !

  // read_tar_gz_file decompresses a given local file and reads all the blocks
  // with a given reader.
  pub fn read_tar_gz_file(path string, reader Reader) !

  // Reader is used to read by Untar to parse the blocks.
  pub interface Reader

  // DebugReader implements a Reader and prints rows for blocks read
  // as directories, files, file data blocks and special blocks.
  pub struct DebugReader {
  }
  // Represents decompressor in `archive.tar`. Returned by `tar.new_decompressor()`.
  pub struct Decompressor {
  }

  // Read is used by Untar to call Reader implemented methods.
  // The implementor can read the block's `get_block_number()` and `get_path()`
  // and can set the field `stop_early` to true to suspend the reading.
  pub struct Read {
  pub:
    // Flag indicating stop early for `Read`. Used by `str()`.
    stop_early bool
  }

  // Untar uses a reader to parse the contents of a unix tar file.
  // Reuses a fixed array of 512 bytes to parse each TAR block.
  pub struct Untar {
  }
