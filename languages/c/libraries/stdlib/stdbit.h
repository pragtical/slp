/// **C23** Test the revision after including `<stdbit.h>`. C23 sets this macro
/// to `202311L`.
#define __STDC_VERSION_STDBIT_H__

/// **C23** Compare this constant with `__STDC_ENDIAN_NATIVE__` to detect
/// least-significant byte first storage.
#define __STDC_ENDIAN_LITTLE__

/// **C23** Compare this constant with `__STDC_ENDIAN_NATIVE__` to detect
/// most-significant byte first storage.
#define __STDC_ENDIAN_BIG__

/// **C23** Describes native byte order. Mixed-endian targets can differ from
/// both `__STDC_ENDIAN_LITTLE__` and `__STDC_ENDIAN_BIG__`.
#define __STDC_ENDIAN_NATIVE__

/// **C23** Count consecutive zero bits from the most significant end. Zero
/// gives the full width. Pass an unsigned integer other than bool. Try
/// `stdc_leading_zeros(12u)`.
generic_return_type stdc_leading_zeros(generic_value_type value);

/// **C23** Count consecutive zero bits from the most significant end. Zero
/// gives the full width. Try `stdc_leading_zeros_uc(12u)`.
unsigned int stdc_leading_zeros_uc(unsigned char value);

/// **C23** Count consecutive zero bits from the most significant end. Zero
/// gives the full width. Try `stdc_leading_zeros_us(12u)`.
unsigned int stdc_leading_zeros_us(unsigned short value);

/// **C23** Count consecutive zero bits from the most significant end. Zero
/// gives the full width. Try `stdc_leading_zeros_ui(12u)`.
unsigned int stdc_leading_zeros_ui(unsigned int value);

/// **C23** Count consecutive zero bits from the most significant end. Zero
/// gives the full width. Try `stdc_leading_zeros_ul(12u)`.
unsigned int stdc_leading_zeros_ul(unsigned long value);

/// **C23** Count consecutive zero bits from the most significant end. Zero
/// gives the full width. Try `stdc_leading_zeros_ull(12u)`.
unsigned int stdc_leading_zeros_ull(unsigned long long value);

/// **C23** Count consecutive one bits from the most significant end. All ones
/// gives the full width. Pass an unsigned integer other than bool. Try
/// `stdc_leading_ones(12u)`.
generic_return_type stdc_leading_ones(generic_value_type value);

/// **C23** Count consecutive one bits from the most significant end. All ones
/// gives the full width. Try `stdc_leading_ones_uc(12u)`.
unsigned int stdc_leading_ones_uc(unsigned char value);

/// **C23** Count consecutive one bits from the most significant end. All ones
/// gives the full width. Try `stdc_leading_ones_us(12u)`.
unsigned int stdc_leading_ones_us(unsigned short value);

/// **C23** Count consecutive one bits from the most significant end. All ones
/// gives the full width. Try `stdc_leading_ones_ui(12u)`.
unsigned int stdc_leading_ones_ui(unsigned int value);

/// **C23** Count consecutive one bits from the most significant end. All ones
/// gives the full width. Try `stdc_leading_ones_ul(12u)`.
unsigned int stdc_leading_ones_ul(unsigned long value);

/// **C23** Count consecutive one bits from the most significant end. All ones
/// gives the full width. Try `stdc_leading_ones_ull(12u)`.
unsigned int stdc_leading_ones_ull(unsigned long long value);

/// **C23** Count consecutive zero bits from the least significant end. Zero
/// gives the full width. Pass an unsigned integer other than bool. Try
/// `stdc_trailing_zeros(12u)`.
generic_return_type stdc_trailing_zeros(generic_value_type value);

/// **C23** Count consecutive zero bits from the least significant end. Zero
/// gives the full width. Try `stdc_trailing_zeros_uc(12u)`.
unsigned int stdc_trailing_zeros_uc(unsigned char value);

/// **C23** Count consecutive zero bits from the least significant end. Zero
/// gives the full width. Try `stdc_trailing_zeros_us(12u)`.
unsigned int stdc_trailing_zeros_us(unsigned short value);

/// **C23** Count consecutive zero bits from the least significant end. Zero
/// gives the full width. Try `stdc_trailing_zeros_ui(12u)`.
unsigned int stdc_trailing_zeros_ui(unsigned int value);

/// **C23** Count consecutive zero bits from the least significant end. Zero
/// gives the full width. Try `stdc_trailing_zeros_ul(12u)`.
unsigned int stdc_trailing_zeros_ul(unsigned long value);

/// **C23** Count consecutive zero bits from the least significant end. Zero
/// gives the full width. Try `stdc_trailing_zeros_ull(12u)`.
unsigned int stdc_trailing_zeros_ull(unsigned long long value);

/// **C23** Count consecutive one bits from the least significant end. All ones
/// gives the full width. Pass an unsigned integer other than bool. Try
/// `stdc_trailing_ones(12u)`.
generic_return_type stdc_trailing_ones(generic_value_type value);

/// **C23** Count consecutive one bits from the least significant end. All ones
/// gives the full width. Try `stdc_trailing_ones_uc(12u)`.
unsigned int stdc_trailing_ones_uc(unsigned char value);

/// **C23** Count consecutive one bits from the least significant end. All ones
/// gives the full width. Try `stdc_trailing_ones_us(12u)`.
unsigned int stdc_trailing_ones_us(unsigned short value);

/// **C23** Count consecutive one bits from the least significant end. All ones
/// gives the full width. Try `stdc_trailing_ones_ui(12u)`.
unsigned int stdc_trailing_ones_ui(unsigned int value);

/// **C23** Count consecutive one bits from the least significant end. All ones
/// gives the full width. Try `stdc_trailing_ones_ul(12u)`.
unsigned int stdc_trailing_ones_ul(unsigned long value);

/// **C23** Count consecutive one bits from the least significant end. All ones
/// gives the full width. Try `stdc_trailing_ones_ull(12u)`.
unsigned int stdc_trailing_ones_ull(unsigned long long value);

/// **C23** Find the first zero counting from 1 at the most significant bit.
/// Return 0 if absent. Pass an unsigned integer other than bool. Try
/// `stdc_first_leading_zero(12u)`.
generic_return_type stdc_first_leading_zero(generic_value_type value);

/// **C23** Find the first zero counting from 1 at the most significant bit.
/// Return 0 if absent. Try `stdc_first_leading_zero_uc(12u)`.
unsigned int stdc_first_leading_zero_uc(unsigned char value);

/// **C23** Find the first zero counting from 1 at the most significant bit.
/// Return 0 if absent. Try `stdc_first_leading_zero_us(12u)`.
unsigned int stdc_first_leading_zero_us(unsigned short value);

/// **C23** Find the first zero counting from 1 at the most significant bit.
/// Return 0 if absent. Try `stdc_first_leading_zero_ui(12u)`.
unsigned int stdc_first_leading_zero_ui(unsigned int value);

/// **C23** Find the first zero counting from 1 at the most significant bit.
/// Return 0 if absent. Try `stdc_first_leading_zero_ul(12u)`.
unsigned int stdc_first_leading_zero_ul(unsigned long value);

/// **C23** Find the first zero counting from 1 at the most significant bit.
/// Return 0 if absent. Try `stdc_first_leading_zero_ull(12u)`.
unsigned int stdc_first_leading_zero_ull(unsigned long long value);

/// **C23** Find the first one counting from 1 at the most significant bit.
/// Return 0 for zero. Pass an unsigned integer other than bool. Try
/// `stdc_first_leading_one(12u)`.
generic_return_type stdc_first_leading_one(generic_value_type value);

/// **C23** Find the first one counting from 1 at the most significant bit.
/// Return 0 for zero. Try `stdc_first_leading_one_uc(12u)`.
unsigned int stdc_first_leading_one_uc(unsigned char value);

/// **C23** Find the first one counting from 1 at the most significant bit.
/// Return 0 for zero. Try `stdc_first_leading_one_us(12u)`.
unsigned int stdc_first_leading_one_us(unsigned short value);

/// **C23** Find the first one counting from 1 at the most significant bit.
/// Return 0 for zero. Try `stdc_first_leading_one_ui(12u)`.
unsigned int stdc_first_leading_one_ui(unsigned int value);

/// **C23** Find the first one counting from 1 at the most significant bit.
/// Return 0 for zero. Try `stdc_first_leading_one_ul(12u)`.
unsigned int stdc_first_leading_one_ul(unsigned long value);

/// **C23** Find the first one counting from 1 at the most significant bit.
/// Return 0 for zero. Try `stdc_first_leading_one_ull(12u)`.
unsigned int stdc_first_leading_one_ull(unsigned long long value);

/// **C23** Find the first zero counting from 1 at the least significant bit.
/// Return 0 if absent. Pass an unsigned integer other than bool. Try
/// `stdc_first_trailing_zero(12u)`.
generic_return_type stdc_first_trailing_zero(generic_value_type value);

/// **C23** Find the first zero counting from 1 at the least significant bit.
/// Return 0 if absent. Try `stdc_first_trailing_zero_uc(12u)`.
unsigned int stdc_first_trailing_zero_uc(unsigned char value);

/// **C23** Find the first zero counting from 1 at the least significant bit.
/// Return 0 if absent. Try `stdc_first_trailing_zero_us(12u)`.
unsigned int stdc_first_trailing_zero_us(unsigned short value);

/// **C23** Find the first zero counting from 1 at the least significant bit.
/// Return 0 if absent. Try `stdc_first_trailing_zero_ui(12u)`.
unsigned int stdc_first_trailing_zero_ui(unsigned int value);

/// **C23** Find the first zero counting from 1 at the least significant bit.
/// Return 0 if absent. Try `stdc_first_trailing_zero_ul(12u)`.
unsigned int stdc_first_trailing_zero_ul(unsigned long value);

/// **C23** Find the first zero counting from 1 at the least significant bit.
/// Return 0 if absent. Try `stdc_first_trailing_zero_ull(12u)`.
unsigned int stdc_first_trailing_zero_ull(unsigned long long value);

/// **C23** Find the first one counting from 1 at the least significant bit.
/// Return 0 for zero. Pass an unsigned integer other than bool. Try
/// `stdc_first_trailing_one(12u)`.
generic_return_type stdc_first_trailing_one(generic_value_type value);

/// **C23** Find the first one counting from 1 at the least significant bit.
/// Return 0 for zero. Try `stdc_first_trailing_one_uc(12u)`.
unsigned int stdc_first_trailing_one_uc(unsigned char value);

/// **C23** Find the first one counting from 1 at the least significant bit.
/// Return 0 for zero. Try `stdc_first_trailing_one_us(12u)`.
unsigned int stdc_first_trailing_one_us(unsigned short value);

/// **C23** Find the first one counting from 1 at the least significant bit.
/// Return 0 for zero. Try `stdc_first_trailing_one_ui(12u)`.
unsigned int stdc_first_trailing_one_ui(unsigned int value);

/// **C23** Find the first one counting from 1 at the least significant bit.
/// Return 0 for zero. Try `stdc_first_trailing_one_ul(12u)`.
unsigned int stdc_first_trailing_one_ul(unsigned long value);

/// **C23** Find the first one counting from 1 at the least significant bit.
/// Return 0 for zero. Try `stdc_first_trailing_one_ull(12u)`.
unsigned int stdc_first_trailing_one_ull(unsigned long long value);

/// **C23** Count the zero value bits. The width of the argument affects the
/// result. Pass an unsigned integer other than bool. Try
/// `stdc_count_zeros(12u)`.
generic_return_type stdc_count_zeros(generic_value_type value);

/// **C23** Count the zero value bits. The width of the argument affects the
/// result. Try `stdc_count_zeros_uc(12u)`.
unsigned int stdc_count_zeros_uc(unsigned char value);

/// **C23** Count the zero value bits. The width of the argument affects the
/// result. Try `stdc_count_zeros_us(12u)`.
unsigned int stdc_count_zeros_us(unsigned short value);

/// **C23** Count the zero value bits. The width of the argument affects the
/// result. Try `stdc_count_zeros_ui(12u)`.
unsigned int stdc_count_zeros_ui(unsigned int value);

/// **C23** Count the zero value bits. The width of the argument affects the
/// result. Try `stdc_count_zeros_ul(12u)`.
unsigned int stdc_count_zeros_ul(unsigned long value);

/// **C23** Count the zero value bits. The width of the argument affects the
/// result. Try `stdc_count_zeros_ull(12u)`.
unsigned int stdc_count_zeros_ull(unsigned long long value);

/// **C23** Count the set bits. Use this to measure how many flags are active.
/// Pass an unsigned integer other than bool. Try `stdc_count_ones(12u)`.
generic_return_type stdc_count_ones(generic_value_type value);

/// **C23** Count the set bits. Use this to measure how many flags are active.
/// Try `stdc_count_ones_uc(12u)`.
unsigned int stdc_count_ones_uc(unsigned char value);

/// **C23** Count the set bits. Use this to measure how many flags are active.
/// Try `stdc_count_ones_us(12u)`.
unsigned int stdc_count_ones_us(unsigned short value);

/// **C23** Count the set bits. Use this to measure how many flags are active.
/// Try `stdc_count_ones_ui(12u)`.
unsigned int stdc_count_ones_ui(unsigned int value);

/// **C23** Count the set bits. Use this to measure how many flags are active.
/// Try `stdc_count_ones_ul(12u)`.
unsigned int stdc_count_ones_ul(unsigned long value);

/// **C23** Count the set bits. Use this to measure how many flags are active.
/// Try `stdc_count_ones_ull(12u)`.
unsigned int stdc_count_ones_ull(unsigned long long value);

/// **C23** Test whether the value is a power of two. Zero returns false. Pass
/// an unsigned integer other than bool. Try `stdc_has_single_bit(12u)`.
bool stdc_has_single_bit(generic_value_type value);

/// **C23** Test whether the value is a power of two. Zero returns false. Try
/// `stdc_has_single_bit_uc(12u)`.
bool stdc_has_single_bit_uc(unsigned char value);

/// **C23** Test whether the value is a power of two. Zero returns false. Try
/// `stdc_has_single_bit_us(12u)`.
bool stdc_has_single_bit_us(unsigned short value);

/// **C23** Test whether the value is a power of two. Zero returns false. Try
/// `stdc_has_single_bit_ui(12u)`.
bool stdc_has_single_bit_ui(unsigned int value);

/// **C23** Test whether the value is a power of two. Zero returns false. Try
/// `stdc_has_single_bit_ul(12u)`.
bool stdc_has_single_bit_ul(unsigned long value);

/// **C23** Test whether the value is a power of two. Zero returns false. Try
/// `stdc_has_single_bit_ull(12u)`.
bool stdc_has_single_bit_ull(unsigned long long value);

/// **C23** Count the bits needed to represent the value without leading zeros.
/// Zero needs no bits. Pass an unsigned integer other than bool. Try
/// `stdc_bit_width(12u)`.
generic_return_type stdc_bit_width(generic_value_type value);

/// **C23** Count the bits needed to represent the value without leading zeros.
/// Zero needs no bits. Try `stdc_bit_width_uc(12u)`.
unsigned int stdc_bit_width_uc(unsigned char value);

/// **C23** Count the bits needed to represent the value without leading zeros.
/// Zero needs no bits. Try `stdc_bit_width_us(12u)`.
unsigned int stdc_bit_width_us(unsigned short value);

/// **C23** Count the bits needed to represent the value without leading zeros.
/// Zero needs no bits. Try `stdc_bit_width_ui(12u)`.
unsigned int stdc_bit_width_ui(unsigned int value);

/// **C23** Count the bits needed to represent the value without leading zeros.
/// Zero needs no bits. Try `stdc_bit_width_ul(12u)`.
unsigned int stdc_bit_width_ul(unsigned long value);

/// **C23** Count the bits needed to represent the value without leading zeros.
/// Zero needs no bits. Try `stdc_bit_width_ull(12u)`.
unsigned int stdc_bit_width_ull(unsigned long long value);

/// **C23** Round down to a power of two. Zero yields zero. Pass an unsigned
/// integer other than bool. Try `stdc_bit_floor(12u)`.
generic_value_type stdc_bit_floor(generic_value_type value);

/// **C23** Round down to a power of two. Zero yields zero. Try
/// `stdc_bit_floor_uc(12u)`.
unsigned char stdc_bit_floor_uc(unsigned char value);

/// **C23** Round down to a power of two. Zero yields zero. Try
/// `stdc_bit_floor_us(12u)`.
unsigned short stdc_bit_floor_us(unsigned short value);

/// **C23** Round down to a power of two. Zero yields zero. Try
/// `stdc_bit_floor_ui(12u)`.
unsigned int stdc_bit_floor_ui(unsigned int value);

/// **C23** Round down to a power of two. Zero yields zero. Try
/// `stdc_bit_floor_ul(12u)`.
unsigned long stdc_bit_floor_ul(unsigned long value);

/// **C23** Round down to a power of two. Zero yields zero. Try
/// `stdc_bit_floor_ull(12u)`.
unsigned long long stdc_bit_floor_ull(unsigned long long value);

/// **C23** Round up to a power of two. Zero yields one. An unrepresentable
/// result yields zero. Pass an unsigned integer other than bool. Try
/// `stdc_bit_ceil(12u)`.
generic_value_type stdc_bit_ceil(generic_value_type value);

/// **C23** Round up to a power of two. Zero yields one. An unrepresentable
/// result yields zero. Try `stdc_bit_ceil_uc(12u)`.
unsigned char stdc_bit_ceil_uc(unsigned char value);

/// **C23** Round up to a power of two. Zero yields one. An unrepresentable
/// result yields zero. Try `stdc_bit_ceil_us(12u)`.
unsigned short stdc_bit_ceil_us(unsigned short value);

/// **C23** Round up to a power of two. Zero yields one. An unrepresentable
/// result yields zero. Try `stdc_bit_ceil_ui(12u)`.
unsigned int stdc_bit_ceil_ui(unsigned int value);

/// **C23** Round up to a power of two. Zero yields one. An unrepresentable
/// result yields zero. Try `stdc_bit_ceil_ul(12u)`.
unsigned long stdc_bit_ceil_ul(unsigned long value);

/// **C23** Round up to a power of two. Zero yields one. An unrepresentable
/// result yields zero. Try `stdc_bit_ceil_ull(12u)`.
unsigned long long stdc_bit_ceil_ull(unsigned long long value);
