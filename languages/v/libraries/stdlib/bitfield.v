// `bitfield` is a module for manipulating arrays of bits, i.e. a series of zeroes and ones spread across an array of storage units.
module bitfield

  // all test if *all* of the bits are set.
  // Example: mut bf := bitfield.from_str('111111100000000'); assert !bf.all(1,3,5,7)
  pub fn (s BitField) all(a ...int) bool

  // bytes converts the bit array into an array of bytes.
  pub fn (s BitField) bytes() []u8

  // clear_all sets all bits in the bitfield to 0.
  pub fn (s BitField) clear_all()

  // clear_bit sets bit number `bitnr` to 0 (count from 0).
  pub fn (s BitField) clear_bit(bitnr int)

  // clear_bits sets multiple bits in the bitfield to 0.
  // Example: mut bf := bitfield.from_str('1111111111111'); bf.clear_bits(1,2,5,6,7); assert bf.str() == '1001100011111'
  pub fn (s BitField) clear_bits(a ...int)

  // clone creates a copy of a bit array.
  pub fn (s BitField) clone() BitField

  // extract returns the value converted from a slice of bit numbers from `start` to length of `len`.
  // For example 0101 . extract(1, 2) => 0b10
  pub fn (s BitField) extract(start int, len int) u64

  // extract_lowest_bits_first returns the value converted from a slice of bit numbers from `start` to length of `len`.
  // For example 0101.extract_lowest_bits_first(1, 2) => 0b01
  pub fn (s BitField) extract_lowest_bits_first(start int, len int) u64

  // free frees the memory allocated for a bitfield.
  pub fn (s BitField) free()

  // get_bit returns the value (0 or 1) of bit number `bitnr` (count from 0).
  pub fn (s BitField) get_bit(bitnr int) int

  // get_size returns the number of bits the array can hold.
  pub fn (s BitField) get_size() int

  // has test if *at least one* of the bits is set.
  // Example: mut bf := bitfield.from_str('111111100000000'); assert bf.has(1,3,5,7)
  pub fn (s BitField) has(a ...int) bool

  // insert sets bit numbers from `start` to `len` length with the value converted from the number `_value`.
  // For example 0000.insert(1, 2, 0b10) => 0100
  pub fn (s BitField) insert(start int, len int, _value T)

  // insert_lowest_bits_first sets bit numbers from `start` to `len` length with the value converted from the number `_value`.
  // For example 0000.insert_lowest_bits_first(1, 2, 0b10) => 0010
  pub fn (s BitField) insert_lowest_bits_first(start int, len int, _value T)

  // pop_count returns the number of set bits (ones) in the array.
  pub fn (s BitField) pop_count() int

  // pos checks if the bitfield contains a sub-array `needle`.
  // It returns its position if it does, -1 if it does not, and -2 on error.
  pub fn (s BitField) pos(needle BitField) int

  // resize changes the size of the bit array to `new_size`.
  pub fn (s BitField) resize(new_size int)

  // reverse reverses the order of bits in the bitfield (swap the first with the last, the second with the last but one and so on).
  pub fn (s BitField) reverse() BitField

  // rotate performs a circular-shift on the bits by `offset` positions (move `offset` bit to 0, `offset+1` bit to 1, and so on).
  pub fn (s BitField) rotate(offset int) BitField

  // set_all sets all bits in the bitfield to 1.
  pub fn (s BitField) set_all()

  // set_bit sets bit number `bitnr` to 1 (count from 0).
  pub fn (s BitField) set_bit(bitnr int)

  // set_bits sets multiple bits in the bitfield to 1.
  // Example: mut bf := bitfield.new(10); bf.set_bits(1,3,5,7); assert bf.str() == '0101010100'
  pub fn (s BitField) set_bits(a ...int)

  // set_if sets bit number `bitnr` to 1 (count from 0) if `cond` is true else clears the bit.
  pub fn (s BitField) set_if(cond bool, bitnr int)

  // shift_left shift-left the bits by `count` positions.
  pub fn (s BitField) shift_left(count int) BitField

  // shift_right shift-right the bits by `count` positions.
  pub fn (s BitField) shift_right(count int) BitField

  // slice returns a sub-array of bits between `_start` (included) and `_end` (excluded).
  // A negative start is clamped to zero, and an end beyond the size is clamped to the size.
  pub fn (s BitField) slice(_start int, _end int) BitField

  // str converts the bit array to a string of characters (`0` and `1`).
  pub fn (s BitField) str() string

  // toggle_bit changes the value (from 0 to 1 or from 1 to 0) of bit number `bitnr`.
  pub fn (s BitField) toggle_bit(bitnr int)

  // toggle_bits changes the value (from 0 to 1 or from 1 to 0) of bits.
  // Example: mut bf := bitfield.new(10); bf.toggle_bits(1,3,5,7); assert bf.str() == '0101010100'
  pub fn (s BitField) toggle_bits(a ...int)

  // bf_and performs logical AND operation on every pair of bits from `input1` and `input2`.
  // It returns the result as a new bitfield. If inputs differ in size, the tail of the longer one is ignored.
  pub fn bf_and(input1 BitField, input2 BitField) BitField

  // bf_not toggles all bits in a bitfield and returns the result as a new bitfield.
  pub fn bf_not(bf BitField) BitField

  // bf_or performs logical OR operation on every pair of bits from `input1` and `input2`.
  // It returns the result as a new bitfield. If inputs differ in size, the tail of the longer one is ignored.
  pub fn bf_or(input1 BitField, input2 BitField) BitField

  // bf_xor perform logical XOR operation on every pair of bits from `input1` and `input2`.
  // It returns the result as a new bitfield. If inputs differ in size, the tail of the longer one is ignored.
  pub fn bf_xor(input1 BitField, input2 BitField) BitField

  // from_bytes converts a byte array into a bitfield.
  // [0x0F, 0x01] => 0000 1111 0000 0001
  // Each byte is bit-reversed via a 256-entry LUT (bits.reverse_8).
  pub fn from_bytes(bytes []u8) BitField

  // from_bytes_lowest_bits_first converts a byte array into a bitfield.
  // For example: [0x0F, 0x01] => 1111 0000 1000 0000
  pub fn from_bytes_lowest_bits_first(bytes []u8) BitField

  // from_str converts a string of characters (`0` and `1`) to a bitfield.
  // Any character different from `0` is treated as `1`.
  pub fn from_str(str string) BitField

  // hamming computes the Hamming distance between two bit arrays.
  pub fn hamming(input1 BitField, input2 BitField) int

  // join concatenates two bitfields and returns the result as a new bitfield.
  pub fn join(input1 BitField, input2 BitField) BitField

  // new creates an empty bit array capable of storing `size` bits.
  pub fn new(size int) BitField
  // Represents bit field in `bitfield`. Pass to `bitfield.bf_and()` and `bitfield.bf_not()`.
  pub struct BitField {
  }
