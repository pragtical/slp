// parses a string containing a data structure in lobster syntax (what you get if you convert an arbitrary data structure to a string) back into a data structure. supports int/float/string/vector and classes. classes will be forced to be compatible with their current definitions, i.e. too many elements will be truncated, missing elements will be set to 0/nil if possible. useful for simple file formats. returns the value and an error string as second return value (or nil if no error)
def parse_data(typeid: typeid, stringdata: string) -> any?, string?:

// turns any reference value into a flexbuffer. max_nesting defaults to 100. cycle_detection is by default off (expensive)
def flexbuffers_value_to_binary(val: any, max_nesting: int = 0, cycle_detection: bool = false) -> string:

// turns a flexbuffer into a value
def flexbuffers_binary_to_value(typeid: typeid, flex: string) -> any?, string?:

// turns a flexbuffer into a JSON string. If indent_string is empty, will be a single line string
def flexbuffers_binary_to_json(flex: string, field_quotes: bool, indent_string: string) -> string?, string?:

// turns a JSON string into a flexbuffer, second value is error, if any
def flexbuffers_json_to_binary(json: string, filename_for_errors: string = nil) -> string, string?:

// turns any reference value into a binary using a fast & compact Lobster native serialization format. this is intended for threads/networking, not for storage (since it is not readable by other languages). data structures participating must have been marked by attribute serializable. does not provide protection against cycles, use flexbuffers if that is a concern.
def lobster_value_to_binary(val: any) -> string:

// turns binary created by lobster_value_to_binary back into a value
def lobster_binary_to_value(typeid: typeid, bin: string) -> any?, string?:
