import haxe.zip.Huffman;

/** Import `haxe.zip.Huffman` to access its members. */
enum Huffman {

  /** Construct a `Huffman` value with `Found(i:Int)`. */
  Found(i:Int);

  /** Construct a `Huffman` value with `NeedBit(left:Huffman, right:Huffman)`. */
  NeedBit(left:Huffman, right:Huffman);

  /** Construct a `Huffman` value with `NeedBits(n:Int, table:Array<Huffman>)`. */
  NeedBits(n:Int, table:Array<Huffman>);

}
