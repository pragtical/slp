use debug::image;

// Import `debug::image` to use these exported functions.
export namespace image {

  // Opens an `io::file` as a program image.
  export fn open(file: io::file) (image | io::error);

  // Closes a program `image`.
  export fn close(image: *image) void;

  // Returns a program section by name. Returns null if there is no such section,
  // or if the section names are not available in this image (e.g. because it was
  // stripped).
  export fn section_byname(image: *image, name: str) nullable *elf::section64;

  // Returns the name of this `elf::section64`, returning "" if the section
  // names are not available in this image (i.e. it has been stripped).
  export fn section_name(image: *image, sec: *elf::section64) const str;

  // Returns a slice of the data contained with a given section.
  export fn section_data(image: *image, sec: *elf::section64) []u8;

  // Returns a `memio::fixed` reader for the given section.
  export fn section_reader(image: *image, sec: *elf::section64) memio::stream;

  // Opens the executing process's binary image.
  export fn self() (image | io::error | fs::error);

}
