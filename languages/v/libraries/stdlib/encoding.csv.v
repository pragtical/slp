// Use `import encoding.csv` for CSV support. The module provides `ColumType`, `csv_reader`, `csv_reader_from_string` and `csv_sequential_reader`.
module csv

  // endline lengths
  pub const endline_cr_len

  // Use `csv.endline_crlf_len` for the declared value `2`.
  pub const endline_crlf_len

  // Use `csv.file_csv` for the declared value `0`.
  pub const file_csv

  // Type of read buffer
  pub const ram_csv
  // Select one of the colum type alternatives in `encoding.csv`. Use the named variants when matching a value.
  pub enum ColumType

  // build_header_dict infer the header, it use the first available row in not row number is passesd
  // it try to infer the type of column using the first available row after the header
  // By default all the column are of the string type
  pub fn (s RandomAccessReader) build_header_dict(cfg GetHeaderConf) !

  // copy_configuration copies the configuration from another csv RandomAccessReader
  // this function is a helper for using the RandomAccessReader in multi threaded applications
  // pay attention to the free process
  pub fn (s RandomAccessReader) copy_configuration(src_cr RandomAccessReader)

  // dispose_csv_reader release the resources used by the csv_reader
  pub fn (s RandomAccessReader) dispose_csv_reader()

  // get_cell read a single cel nd return a string
  pub fn (s RandomAccessReader) get_cell(cfg GetCellConfig) !string

  // get_cellt read a single cell and return a sum type CellValue
  pub fn (s RandomAccessReader) get_cellt(cfg GetCellConfig) !CellValue

  // get_row get a row from the CSV file as a string array
  pub fn (s RandomAccessReader) get_row(y int) ![]string

  // map_csv create an index of whole csv file to consent random access to every cell in the file
  pub fn (s RandomAccessReader) map_csv() !

  // rows_count count the rows in the csv between start_index and end_index
  pub fn (s RandomAccessReader) rows_count() !i64

  // read reads a row from the CSV data.
  // If successful, the result holds an array of each column's data.
  // A quote in an unquoted field returns an error. A closing quote must be
  // followed by the delimiter or the end of the record.
  // An unterminated quoted field returns a parse error rather than end of file.
  pub fn (s Reader) read() ![]string

  // dispose_csv_reader release the resources used by the csv_reader
  pub fn (s SequentialReader) dispose_csv_reader()

  // get_next_row get the next row from the CSV file as a string array
  pub fn (s SequentialReader) get_next_row() ![]string

  // has_data return the bytes available for future readings
  pub fn (s SequentialReader) has_data() i64

  // str returns the writer contents
  pub fn (s Writer) str() string

  // write writes a single record, preserving bare carriage returns in quoted fields.
  // With use_crlf, newlines become CRLF while existing CRLF pairs are preserved.
  pub fn (s Writer) write(record []string) !bool

  // csv_reader create a random access csv reader
  pub fn csv_reader(cfg RandomAccessReaderConfig) !&RandomAccessReader

  // csv_reader_from_string create a csv reader from a string
  pub fn csv_reader_from_string(in_str string) !&RandomAccessReader

  // csv_sequential_reader creates a sequential csv reader
  pub fn csv_sequential_reader(cfg SequentialReaderConfig) !&SequentialReader

  // decode csv to struct
  pub fn decode(data string) []T

  // new_reader initializes a Reader with string data to parse and,
  // optionally, a custom delimiter. The final record may omit its line ending.
  pub fn new_reader(data string, config ReaderConfig) &Reader

  // new_reader_from_file create a csv reader from a file
  pub fn new_reader_from_file(csv_file_path string, config ReaderConfig) !&Reader

  // new_writer returns a reference to a Writer
  pub fn new_writer(config WriterConfig) &Writer
  // Options for get cell in `encoding.csv`. Pass to `csv.RandomAccessReader.get_cell()` and `csv.RandomAccessReader.get_cellt()`.
  pub struct GetCellConfig {
  pub:
    // Set x when constructing `GetCellConfig`. Used by `get_cell()` and `get_cellt()`.
    x int
    // Set y when constructing `GetCellConfig`. Used by `get_cell()`.
    y int
  }
  // Represents get header conf in `encoding.csv`. Pass to `csv.RandomAccessReader.build_header_dict()`.
  pub struct GetHeaderConf {
  pub:

    // row where to inspect the header
    header_row int
  }
  // Represents header item in `encoding.csv`. Inspect `column`, `htype` and `label` on an instance.
  pub struct HeaderItem {
  pub:
    // Column of `HeaderItem`. Example initializer: `column: 0`.
    column int
    // Htype of `HeaderItem`. Defaults to `.string`.
    htype ColumType
    // Label of `HeaderItem`. Example initializer: `label: 'a'`.
    label string
  }
  // Represents random access reader in `encoding.csv`. Returned by `csv.csv_reader()` and `csv.csv_reader_from_string()`.
  pub struct RandomAccessReader {
  pub:

    // every line that start with the quote char is ignored
    comment u8

    // csv map for quick access
    // flag to enable the csv map creation
    create_map_csv bool
    // CSV map of `RandomAccessReader`. Used by `copy_configuration()` and `map_csv()`.
    csv_map [][]i64

    // return this string if out of the csv boundaries
    default_cell string

    // retunrn this if empty cell
    empty_cell string

    // Defaults to `-1` when omitted from the `RandomAccessReader` initializer.
    end_index i64
    // End line of `RandomAccessReader`. Used by `map_csv()` and `rows_count()`.
    end_line u8

    // size of the endline rune \n = 1, \r\n = 2
    end_line_len int
    // F of `RandomAccessReader`. Used by `dispose_csv_reader()` and `map_csv()`.
    f os.File
    // F length of `RandomAccessReader`. Used by `map_csv()` and `get_cell()`.
    f_len i64

    // list of the header item
    header_list []HeaderItem

    // map from header label to column index
    header_map map[string]int

    // header
    // row index of the header in the csv_map
    header_row int
    // Position of this `RandomAccessReader` entry in its containing sequence. Returned by `csv.csv_reader()` and `csv.csv_reader_from_string()`.
    index i64
    // Whether `RandomAccessReader` is bom present. Used by `map_csv()`.
    is_bom_present bool

    // buffer used to load chars from file
    mem_buf voidptr

    // end index in the file of the read buffer
    mem_buf_end i64

    // size of the buffer
    mem_buf_size i64

    // start index in the file of the read buffer
    mem_buf_start i64

    // ram buffer
    // buffer type 0=File,1=RAM
    mem_buf_type u32

    // double quote is the standard quote char
    quote u8

    // if true clear the cell from the quotes
    quote_remove bool

    // comma is the default separator
    separator u8

    // size of the separator rune
    separator_len int
    // Start index of `RandomAccessReader`. Used by `map_csv()` and `get_cell()`.
    start_index i64
  }
  // Options for random access reader in `encoding.csv`. Pass to `csv.csv_reader()`.
  pub struct RandomAccessReaderConfig {
  pub:

    // every line that start with the quote char is ignored
    comment u8

    // if true make the map of the csv file
    create_map_csv bool

    // return this string if out of the csv boundaries
    default_cell string

    // return this string if empty cell
    empty_cell string

    // Defaults to `-1` when omitted from the `RandomAccessReaderConfig` initializer.
    end_index i64

    // size of the endline rune
    end_line_len int
    // Set file path when constructing `RandomAccessReaderConfig`. Used by `csv_reader()`.
    file_path string

    // default buffer size 64KByte
    mem_buf_size int

    // double quote is the standard quote char
    quote u8

    // if true clear the cell from the quotes
    quote_remove bool

    // pointer to the buffer of data
    scr_buf voidptr

    // if > 0 use the RAM pointed from scr_buf as source of data
    scr_buf_len i64
    // Set separator when constructing `RandomAccessReaderConfig`. Used by `csv_reader()`.
    separator u8
    // Set start index when constructing `RandomAccessReaderConfig`. Used by `csv_reader()`.
    start_index i64
  }
  // Options for reader in `encoding.csv`. Pass to `csv.new_reader()` and `csv.new_reader_from_file()`.
  pub struct ReaderConfig {
  pub:
    // Set comment when constructing `ReaderConfig`. Used by `new_reader()`.
    comment u8
    // Set delimiter when constructing `ReaderConfig`. Used by `new_reader()`.
    delimiter u8
  }
  // Represents sequential reader in `encoding.csv`. Returned by `csv.csv_sequential_reader()`.
  pub struct SequentialReader {
  pub:
    // Ch buffer of `SequentialReader`. Defaults to `[]u8{cap: 1024}`. Used by `get_next_row()`.
    ch_buf []u8
    // Column count of `SequentialReader`. Used by `get_next_row()`.
    col_count i64

    // every line that start with the quote char is ignored
    comment u8

    // return this string if out of the csv boundaries
    default_cell string

    // retunrn this if empty cell
    empty_cell string

    // Defaults to `-1` when omitted from the `SequentialReader` initializer.
    end_index i64
    // End line of `SequentialReader`. Used by `get_next_row()`.
    end_line u8

    // size of the endline rune \n = 1, \r\n = 2
    end_line_len int
    // F of `SequentialReader`. Used by `dispose_csv_reader()`.
    f os.File
    // F length of `SequentialReader`. Returned by `csv.csv_sequential_reader()`.
    f_len i64
    // Position of this `SequentialReader` entry in its containing sequence. Returned by `csv.csv_sequential_reader()`.
    index i64
    // Whether `SequentialReader` is bom present. Returned by `csv.csv_sequential_reader()`.
    is_bom_present bool

    // buffer used to load chars from file
    mem_buf voidptr

    // end index in the file of the read buffer
    mem_buf_end i64

    // size of the buffer
    mem_buf_size i64

    // start index in the file of the read buffer
    mem_buf_start i64

    // ram buffer
    // buffer type 0=File,1=RAM
    mem_buf_type u32

    // double quote is the standard quote char
    quote u8

    // error management
    row_count i64

    // comma is the default separator
    separator u8

    // size of the separator rune
    separator_len int
    // Start index of `SequentialReader`. Used by `has_data()` and `get_next_row()`.
    start_index i64
  }
  // Options for sequential reader in `encoding.csv`. Pass to `csv.csv_sequential_reader()`.
  pub struct SequentialReaderConfig {
  pub:

    // every line that start with the comment char is ignored
    comment u8

    // return this string if out of the csv boundaries
    default_cell string

    // return this string if empty cell
    empty_cell string

    // Defaults to `-1` when omitted from the `SequentialReaderConfig` initializer.
    end_index i64

    // size of the endline rune
    end_line_len int
    // Set file path when constructing `SequentialReaderConfig`. Used by `csv_sequential_reader()`.
    file_path string

    // default buffer size 64KByte
    mem_buf_size int

    // double quote is the standard quote char
    quote u8

    // pointer to the buffer of data
    scr_buf voidptr

    // if > 0 use the RAM pointed by scr_buf as source of data
    scr_buf_len i64
    // Set separator when constructing `SequentialReaderConfig`. Used by `csv_sequential_reader()`.
    separator u8
    // Set start index when constructing `SequentialReaderConfig`. Used by `csv_sequential_reader()`.
    start_index i64
  }
  // Options for writer in `encoding.csv`. Pass to `csv.new_writer()`.
  pub struct WriterConfig {
  pub:
    // Set delimiter when constructing `WriterConfig`. Used by `new_writer()`.
    delimiter u8
    // Controls use crlf for `WriterConfig`. Used by `new_writer()`.
    use_crlf bool
  }
  // Represents cell value in `encoding.csv`. Returned by `csv.RandomAccessReader.get_cellt()`.
  pub type CellValue
