import "core:encoding/pem"


// Encodes and decodes PEM formatted data.
package pem

  // block_bytes returns a slice to the Block's data.
  block_bytes :: proc(blk: ^Block) -> []byte

  // block_delete frees a Block returned from decode.
  block_delete :: proc(blk: ^Block)

  // decode decodes the first encountered PEM block, returning the resulting block, remaining data, and nil if and only if (⟺) the process was successful.
  decode :: proc(data: []byte, allocator := context.allocator) -> (blk: ^Block, remaining: []byte, err: Error)

  // encode encodes the specified label and data into PEM format. It returns .Bad_Label if the label does not follow the RFC 7468 label grammar. With newline set (the default), the output ends with a newline after the END line, as the strict format requires.
  encode :: proc(label: string, data: []byte, newline := true, allocator := context.allocator) -> (res: []byte, err: Error)
