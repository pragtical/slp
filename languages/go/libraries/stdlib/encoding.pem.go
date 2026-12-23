// Package pem implements the PEM data encoding, which originated in Privacy Enhanced Mail.
package pem // import "encoding/pem"

// A Block represents a PEM encoded structure.
type Block struct{}

  // The type, taken from the preamble (i.e. "RSA PRIVATE KEY").
  Type string

  // Optional headers.
  Headers map[string]string

  // The decoded bytes of the contents. Typically a DER encoded ASN.1 structure.
  Bytes []byte

// Decode will find the next PEM formatted block (certificate, private key etc) in the input. It returns that block and the remainder of the input. If no PEM data is found, p is nil and the whole of the input is returned in rest. Blocks must start at the beginning of a line and end at the end of a line.
func Decode(data []byte) (p *Block, rest []byte)

// Encode writes the PEM encoding of b to out.
func Encode(out io.Writer, b *Block) error

// EncodeToMemory returns the PEM encoding of b.
func EncodeToMemory(b *Block) []byte
