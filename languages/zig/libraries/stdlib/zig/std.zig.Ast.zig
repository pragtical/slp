const std = @import("std");

/// Abstract Syntax Tree for Zig source code.
/// For Zig syntax, the root node is at nodes[0] and contains the list of
/// sub-nodes.
/// For Zon syntax, the root node is at nodes[0] and contains lhs as the node
/// index of the main expression.
pub const Ast = struct {

  /// Use `std.zig.Ast.ByteOffset` from `std.zig.Ast`. Defined as `u32`.
  pub const ByteOffset = u32;

  /// The `std.zig.Ast.TokenList` struct in `std.zig.Ast`.
  pub const TokenList = struct {

    /// Field of `std.zig.Ast.TokenList` with type `Token.Tag`.
    tag: Token.Tag,

    /// Field of `std.zig.Ast.TokenList` with type `ByteOffset`.
    start: ByteOffset,
  };

  /// Use `std.zig.Ast.NodeList` from `std.zig.Ast`. Defined as `std.MultiArrayList(Node)`.
  pub const NodeList = std.MultiArrayList(Node);

  /// Index into `tokens`.
  pub const TokenIndex = u32;

  /// Index into `tokens`, or null.
  pub const OptionalTokenIndex = enum {

    /// Use `.none` when a `std.zig.Ast.OptionalTokenIndex` value is expected.
    none,

    /// Call `std.zig.Ast.OptionalTokenIndex.unwrap(oti: OptionalTokenIndex)`. The result type is `?TokenIndex`.
    pub fn unwrap(oti: OptionalTokenIndex) ?TokenIndex { unreachable; }

    /// Call `std.zig.Ast.OptionalTokenIndex.fromToken(ti: TokenIndex)`. The result type is `OptionalTokenIndex`.
    pub fn fromToken(ti: TokenIndex) OptionalTokenIndex { unreachable; }

    /// Call `std.zig.Ast.OptionalTokenIndex.fromOptional(oti: ?TokenIndex)`. The result type is `OptionalTokenIndex`.
    pub fn fromOptional(oti: ?TokenIndex) OptionalTokenIndex { unreachable; }
  };

  /// A relative token index.
  pub const TokenOffset = enum {

    /// Use `.zero` when a `std.zig.Ast.TokenOffset` value is expected.
    zero,

    /// Call `std.zig.Ast.TokenOffset.init(base: TokenIndex, destination: TokenIndex)`. The result type is `TokenOffset`.
    pub fn init(base: TokenIndex, destination: TokenIndex) TokenOffset { unreachable; }

    /// Call `std.zig.Ast.TokenOffset.toOptional(to: TokenOffset)`. The result type is `OptionalTokenOffset`.
    pub fn toOptional(to: TokenOffset) OptionalTokenOffset { unreachable; }

    /// Call `std.zig.Ast.TokenOffset.toAbsolute(offset: TokenOffset, base: TokenIndex)`. The result type is `TokenIndex`.
    pub fn toAbsolute(offset: TokenOffset, base: TokenIndex) TokenIndex { unreachable; }
  };

  /// A relative token index, or null.
  pub const OptionalTokenOffset = enum {

    /// Use `.none` when a `std.zig.Ast.OptionalTokenOffset` value is expected.
    none,

    /// Call `std.zig.Ast.OptionalTokenOffset.unwrap(oto: OptionalTokenOffset)`. The result type is `?TokenOffset`.
    pub fn unwrap(oto: OptionalTokenOffset) ?TokenOffset { unreachable; }
  };

  /// Call `std.zig.Ast.tokenTag(tree: *const Ast, token_index: TokenIndex)`. The result type is `Token.Tag`.
  pub fn tokenTag(tree: *const Ast, token_index: TokenIndex) Token.Tag { unreachable; }

  /// Call `std.zig.Ast.tokenStart(tree: *const Ast, token_index: TokenIndex)`. The result type is `ByteOffset`.
  pub fn tokenStart(tree: *const Ast, token_index: TokenIndex) ByteOffset { unreachable; }

  /// Call `std.zig.Ast.nodeTag(tree: *const Ast, node: Node.Index)`. The result type is `Node.Tag`.
  pub fn nodeTag(tree: *const Ast, node: Node.Index) Node.Tag { unreachable; }

  /// Call `std.zig.Ast.nodeMainToken(tree: *const Ast, node: Node.Index)`. The result type is `TokenIndex`.
  pub fn nodeMainToken(tree: *const Ast, node: Node.Index) TokenIndex { unreachable; }

  /// Call `std.zig.Ast.nodeData(tree: *const Ast, node: Node.Index)`. The result type is `Node.Data`.
  pub fn nodeData(tree: *const Ast, node: Node.Index) Node.Data { unreachable; }

  /// Call `std.zig.Ast.isTokenPrecededByTags(tree: *const Ast, ti: TokenIndex, expected_token_tags: []const Token.Tag)`. The result type is `bool`.
  pub fn isTokenPrecededByTags(tree: *const Ast, ti: TokenIndex, expected_token_tags: []const Token.Tag) bool { unreachable; }

  /// The `std.zig.Ast.Location` struct in `std.zig.Ast`.
  pub const Location = struct {

    /// Field of `std.zig.Ast.Location` with type `usize`.
    line: usize,

    /// Field of `std.zig.Ast.Location` with type `usize`.
    column: usize,

    /// Field of `std.zig.Ast.Location` with type `usize`.
    line_start: usize,

    /// Field of `std.zig.Ast.Location` with type `usize`.
    line_end: usize,
  };

  /// The `std.zig.Ast.Span` struct in `std.zig.Ast`.
  pub const Span = struct {

    /// Field of `std.zig.Ast.Span` with type `u32`.
    start: u32,

    /// Field of `std.zig.Ast.Span` with type `u32`.
    end: u32,

    /// Field of `std.zig.Ast.Span` with type `u32`.
    main: u32,
  };

  /// Call `std.zig.Ast.deinit(tree: *Ast, gpa: Allocator)`. The result type is `void`.
  pub fn deinit(tree: *Ast, gpa: Allocator) void { unreachable; }

  /// Use `std.zig.Ast.Mode` from `std.zig.Ast`. Defined as `enum { zig, zon }`.
  pub const Mode = enum { zig, zon };

  /// The `std.zig.Ast.ParseOptions` struct in `std.zig.Ast`.
  pub const ParseOptions = struct {

    /// Field of `std.zig.Ast.ParseOptions` with type `bool`. Defaults to `true`.
    recover: bool,

    /// Field of `std.zig.Ast.ParseOptions` with type `Mode`. Defaults to `.zig`.
    mode: Mode,
  };

  /// Result should be freed with tree.deinit() when there are
  /// no more references to any of the tokens or nodes.
  pub fn parse(gpa: Allocator, source: [:0]const u8, options: ParseOptions) Allocator.Error!Ast { unreachable; }

  /// Call `std.zig.Ast.parseTokens(gpa: Allocator, source: [:0]const u8, tokens: Ast.TokenList.Slice, options: ParseOptions)`. The result type is `Allocator.Error!Ast`.
  pub fn parseTokens(gpa: Allocator, source: [:0]const u8, tokens: Ast.TokenList.Slice, options: ParseOptions) Allocator.Error!Ast { unreachable; }

  /// `gpa` is used for allocating the resulting formatted source code.
  /// Caller owns the returned slice of bytes, allocated with `gpa`.
  pub fn renderAlloc(tree: Ast, gpa: Allocator) error{OutOfMemory}![]u8 { unreachable; }

  /// Call `std.zig.Ast.render(tree: Ast, gpa: Allocator, w: *Writer, fixups: Render.Fixups)`. The result type is `Render.Error!void`.
  pub fn render(tree: Ast, gpa: Allocator, w: *Writer, fixups: Render.Fixups) Render.Error!void { unreachable; }

  /// Returns an extra offset for column and byte offset of errors that
  /// should point after the token in the error message.
  pub fn errorOffset(tree: Ast, parse_error: Error) u32 { unreachable; }

  /// Call `std.zig.Ast.tokenLocation(self: Ast, start_offset: ByteOffset, token_index: TokenIndex)`. The result type is `Location`.
  pub fn tokenLocation(self: Ast, start_offset: ByteOffset, token_index: TokenIndex) Location { unreachable; }

  /// Call `std.zig.Ast.tokenSlice(tree: Ast, token_index: TokenIndex)`. The result type is `[]const u8`.
  pub fn tokenSlice(tree: Ast, token_index: TokenIndex) []const u8 { unreachable; }

  /// Call `std.zig.Ast.extraDataSlice(tree: Ast, range: Node.SubRange, comptime T: type)`. The result type is `[]const T`.
  pub fn extraDataSlice(tree: Ast, range: Node.SubRange, comptime T: type) []const T { unreachable; }

  /// Call `std.zig.Ast.extraDataSliceWithLen(tree: Ast, start: ExtraIndex, len: u32, comptime T: type)`. The result type is `[]const T`.
  pub fn extraDataSliceWithLen(tree: Ast, start: ExtraIndex, len: u32, comptime T: type) []const T { unreachable; }

  /// Call `std.zig.Ast.extraData(tree: Ast, index: ExtraIndex, comptime T: type)`. The result type is `T`.
  pub fn extraData(tree: Ast, index: ExtraIndex, comptime T: type) T { unreachable; }

  /// Call `std.zig.Ast.rootDecls(tree: Ast)`. The result type is `[]const Node.Index`.
  pub fn rootDecls(tree: Ast) []const Node.Index { unreachable; }

  /// Call `std.zig.Ast.renderError(tree: Ast, parse_error: Error, w: *Writer)`. The result type is `Writer.Error!void`.
  pub fn renderError(tree: Ast, parse_error: Error, w: *Writer) Writer.Error!void { unreachable; }

  /// Call `std.zig.Ast.firstToken(tree: Ast, node: Node.Index)`. The result type is `TokenIndex`.
  pub fn firstToken(tree: Ast, node: Node.Index) TokenIndex { unreachable; }

  /// Call `std.zig.Ast.lastToken(tree: Ast, node: Node.Index)`. The result type is `TokenIndex`.
  pub fn lastToken(tree: Ast, node: Node.Index) TokenIndex { unreachable; }

  /// Call `std.zig.Ast.tokensOnSameLine(tree: Ast, token1: TokenIndex, token2: TokenIndex)`. The result type is `bool`.
  pub fn tokensOnSameLine(tree: Ast, token1: TokenIndex, token2: TokenIndex) bool { unreachable; }

  /// Call `std.zig.Ast.getNodeSource(tree: Ast, node: Node.Index)`. The result type is `[]const u8`.
  pub fn getNodeSource(tree: Ast, node: Node.Index) []const u8 { unreachable; }

  /// Call `std.zig.Ast.globalVarDecl(tree: Ast, node: Node.Index)`. The result type is `full.VarDecl`.
  pub fn globalVarDecl(tree: Ast, node: Node.Index) full.VarDecl { unreachable; }

  /// Call `std.zig.Ast.localVarDecl(tree: Ast, node: Node.Index)`. The result type is `full.VarDecl`.
  pub fn localVarDecl(tree: Ast, node: Node.Index) full.VarDecl { unreachable; }

  /// Call `std.zig.Ast.simpleVarDecl(tree: Ast, node: Node.Index)`. The result type is `full.VarDecl`.
  pub fn simpleVarDecl(tree: Ast, node: Node.Index) full.VarDecl { unreachable; }

  /// Call `std.zig.Ast.alignedVarDecl(tree: Ast, node: Node.Index)`. The result type is `full.VarDecl`.
  pub fn alignedVarDecl(tree: Ast, node: Node.Index) full.VarDecl { unreachable; }

  /// Call `std.zig.Ast.assignDestructure(tree: Ast, node: Node.Index)`. The result type is `full.AssignDestructure`.
  pub fn assignDestructure(tree: Ast, node: Node.Index) full.AssignDestructure { unreachable; }

  /// Call `std.zig.Ast.ifSimple(tree: Ast, node: Node.Index)`. The result type is `full.If`.
  pub fn ifSimple(tree: Ast, node: Node.Index) full.If { unreachable; }

  /// Call `std.zig.Ast.ifFull(tree: Ast, node: Node.Index)`. The result type is `full.If`.
  pub fn ifFull(tree: Ast, node: Node.Index) full.If { unreachable; }

  /// Call `std.zig.Ast.containerField(tree: Ast, node: Node.Index)`. The result type is `full.ContainerField`.
  pub fn containerField(tree: Ast, node: Node.Index) full.ContainerField { unreachable; }

  /// Call `std.zig.Ast.containerFieldInit(tree: Ast, node: Node.Index)`. The result type is `full.ContainerField`.
  pub fn containerFieldInit(tree: Ast, node: Node.Index) full.ContainerField { unreachable; }

  /// Call `std.zig.Ast.containerFieldAlign(tree: Ast, node: Node.Index)`. The result type is `full.ContainerField`.
  pub fn containerFieldAlign(tree: Ast, node: Node.Index) full.ContainerField { unreachable; }

  /// Call `std.zig.Ast.fnProtoSimple(tree: Ast, buffer: *[1]Node.Index, node: Node.Index)`. The result type is `full.FnProto`.
  pub fn fnProtoSimple(tree: Ast, buffer: *[1]Node.Index, node: Node.Index) full.FnProto { unreachable; }

  /// Call `std.zig.Ast.fnProtoMulti(tree: Ast, node: Node.Index)`. The result type is `full.FnProto`.
  pub fn fnProtoMulti(tree: Ast, node: Node.Index) full.FnProto { unreachable; }

  /// Call `std.zig.Ast.fnProtoOne(tree: Ast, buffer: *[1]Node.Index, node: Node.Index)`. The result type is `full.FnProto`.
  pub fn fnProtoOne(tree: Ast, buffer: *[1]Node.Index, node: Node.Index) full.FnProto { unreachable; }

  /// Call `std.zig.Ast.fnProto(tree: Ast, node: Node.Index)`. The result type is `full.FnProto`.
  pub fn fnProto(tree: Ast, node: Node.Index) full.FnProto { unreachable; }

  /// Call `std.zig.Ast.structInitOne(tree: Ast, buffer: *[1]Node.Index, node: Node.Index)`. The result type is `full.StructInit`.
  pub fn structInitOne(tree: Ast, buffer: *[1]Node.Index, node: Node.Index) full.StructInit { unreachable; }

  /// Call `std.zig.Ast.structInitDotTwo(tree: Ast, buffer: *[2]Node.Index, node: Node.Index)`. The result type is `full.StructInit`.
  pub fn structInitDotTwo(tree: Ast, buffer: *[2]Node.Index, node: Node.Index) full.StructInit { unreachable; }

  /// Call `std.zig.Ast.structInitDot(tree: Ast, node: Node.Index)`. The result type is `full.StructInit`.
  pub fn structInitDot(tree: Ast, node: Node.Index) full.StructInit { unreachable; }

  /// Call `std.zig.Ast.structInit(tree: Ast, node: Node.Index)`. The result type is `full.StructInit`.
  pub fn structInit(tree: Ast, node: Node.Index) full.StructInit { unreachable; }

  /// Call `std.zig.Ast.arrayInitOne(tree: Ast, buffer: *[1]Node.Index, node: Node.Index)`. The result type is `full.ArrayInit`.
  pub fn arrayInitOne(tree: Ast, buffer: *[1]Node.Index, node: Node.Index) full.ArrayInit { unreachable; }

  /// Call `std.zig.Ast.arrayInitDotTwo(tree: Ast, buffer: *[2]Node.Index, node: Node.Index)`. The result type is `full.ArrayInit`.
  pub fn arrayInitDotTwo(tree: Ast, buffer: *[2]Node.Index, node: Node.Index) full.ArrayInit { unreachable; }

  /// Call `std.zig.Ast.arrayInitDot(tree: Ast, node: Node.Index)`. The result type is `full.ArrayInit`.
  pub fn arrayInitDot(tree: Ast, node: Node.Index) full.ArrayInit { unreachable; }

  /// Call `std.zig.Ast.arrayInit(tree: Ast, node: Node.Index)`. The result type is `full.ArrayInit`.
  pub fn arrayInit(tree: Ast, node: Node.Index) full.ArrayInit { unreachable; }

  /// Call `std.zig.Ast.arrayType(tree: Ast, node: Node.Index)`. The result type is `full.ArrayType`.
  pub fn arrayType(tree: Ast, node: Node.Index) full.ArrayType { unreachable; }

  /// Call `std.zig.Ast.arrayTypeSentinel(tree: Ast, node: Node.Index)`. The result type is `full.ArrayType`.
  pub fn arrayTypeSentinel(tree: Ast, node: Node.Index) full.ArrayType { unreachable; }

  /// Call `std.zig.Ast.ptrTypeAligned(tree: Ast, node: Node.Index)`. The result type is `full.PtrType`.
  pub fn ptrTypeAligned(tree: Ast, node: Node.Index) full.PtrType { unreachable; }

  /// Call `std.zig.Ast.ptrTypeSentinel(tree: Ast, node: Node.Index)`. The result type is `full.PtrType`.
  pub fn ptrTypeSentinel(tree: Ast, node: Node.Index) full.PtrType { unreachable; }

  /// Call `std.zig.Ast.ptrType(tree: Ast, node: Node.Index)`. The result type is `full.PtrType`.
  pub fn ptrType(tree: Ast, node: Node.Index) full.PtrType { unreachable; }

  /// Call `std.zig.Ast.ptrTypeBitRange(tree: Ast, node: Node.Index)`. The result type is `full.PtrType`.
  pub fn ptrTypeBitRange(tree: Ast, node: Node.Index) full.PtrType { unreachable; }

  /// Call `std.zig.Ast.sliceOpen(tree: Ast, node: Node.Index)`. The result type is `full.Slice`.
  pub fn sliceOpen(tree: Ast, node: Node.Index) full.Slice { unreachable; }

  /// Call `std.zig.Ast.slice(tree: Ast, node: Node.Index)`. The result type is `full.Slice`.
  pub fn slice(tree: Ast, node: Node.Index) full.Slice { unreachable; }

  /// Call `std.zig.Ast.sliceSentinel(tree: Ast, node: Node.Index)`. The result type is `full.Slice`.
  pub fn sliceSentinel(tree: Ast, node: Node.Index) full.Slice { unreachable; }

  /// Call `std.zig.Ast.containerDeclTwo(tree: Ast, buffer: *[2]Node.Index, node: Node.Index)`. The result type is `full.ContainerDecl`.
  pub fn containerDeclTwo(tree: Ast, buffer: *[2]Node.Index, node: Node.Index) full.ContainerDecl { unreachable; }

  /// Call `std.zig.Ast.containerDecl(tree: Ast, node: Node.Index)`. The result type is `full.ContainerDecl`.
  pub fn containerDecl(tree: Ast, node: Node.Index) full.ContainerDecl { unreachable; }

  /// Call `std.zig.Ast.containerDeclArg(tree: Ast, node: Node.Index)`. The result type is `full.ContainerDecl`.
  pub fn containerDeclArg(tree: Ast, node: Node.Index) full.ContainerDecl { unreachable; }

  /// Call `std.zig.Ast.containerDeclRoot(tree: Ast)`. The result type is `full.ContainerDecl`.
  pub fn containerDeclRoot(tree: Ast) full.ContainerDecl { unreachable; }

  /// Call `std.zig.Ast.taggedUnionTwo(tree: Ast, buffer: *[2]Node.Index, node: Node.Index)`. The result type is `full.ContainerDecl`.
  pub fn taggedUnionTwo(tree: Ast, buffer: *[2]Node.Index, node: Node.Index) full.ContainerDecl { unreachable; }

  /// Call `std.zig.Ast.taggedUnion(tree: Ast, node: Node.Index)`. The result type is `full.ContainerDecl`.
  pub fn taggedUnion(tree: Ast, node: Node.Index) full.ContainerDecl { unreachable; }

  /// Call `std.zig.Ast.taggedUnionEnumTag(tree: Ast, node: Node.Index)`. The result type is `full.ContainerDecl`.
  pub fn taggedUnionEnumTag(tree: Ast, node: Node.Index) full.ContainerDecl { unreachable; }

  /// Call `std.zig.Ast.switchFull(tree: Ast, node: Node.Index)`. The result type is `full.Switch`.
  pub fn switchFull(tree: Ast, node: Node.Index) full.Switch { unreachable; }

  /// Call `std.zig.Ast.switchCaseOne(tree: Ast, node: Node.Index)`. The result type is `full.SwitchCase`.
  pub fn switchCaseOne(tree: Ast, node: Node.Index) full.SwitchCase { unreachable; }

  /// Call `std.zig.Ast.switchCase(tree: Ast, node: Node.Index)`. The result type is `full.SwitchCase`.
  pub fn switchCase(tree: Ast, node: Node.Index) full.SwitchCase { unreachable; }

  /// Call `std.zig.Ast.asmSimple(tree: Ast, node: Node.Index)`. The result type is `full.Asm`.
  pub fn asmSimple(tree: Ast, node: Node.Index) full.Asm { unreachable; }

  /// Call `std.zig.Ast.asmFull(tree: Ast, node: Node.Index)`. The result type is `full.Asm`.
  pub fn asmFull(tree: Ast, node: Node.Index) full.Asm { unreachable; }

  /// Call `std.zig.Ast.whileSimple(tree: Ast, node: Node.Index)`. The result type is `full.While`.
  pub fn whileSimple(tree: Ast, node: Node.Index) full.While { unreachable; }

  /// Call `std.zig.Ast.whileCont(tree: Ast, node: Node.Index)`. The result type is `full.While`.
  pub fn whileCont(tree: Ast, node: Node.Index) full.While { unreachable; }

  /// Call `std.zig.Ast.whileFull(tree: Ast, node: Node.Index)`. The result type is `full.While`.
  pub fn whileFull(tree: Ast, node: Node.Index) full.While { unreachable; }

  /// Call `std.zig.Ast.forSimple(tree: Ast, node: Node.Index)`. The result type is `full.For`.
  pub fn forSimple(tree: Ast, node: Node.Index) full.For { unreachable; }

  /// Call `std.zig.Ast.forFull(tree: Ast, node: Node.Index)`. The result type is `full.For`.
  pub fn forFull(tree: Ast, node: Node.Index) full.For { unreachable; }

  /// Call `std.zig.Ast.callOne(tree: Ast, buffer: *[1]Node.Index, node: Node.Index)`. The result type is `full.Call`.
  pub fn callOne(tree: Ast, buffer: *[1]Node.Index, node: Node.Index) full.Call { unreachable; }

  /// Call `std.zig.Ast.callFull(tree: Ast, node: Node.Index)`. The result type is `full.Call`.
  pub fn callFull(tree: Ast, node: Node.Index) full.Call { unreachable; }

  /// Call `std.zig.Ast.fullVarDecl(tree: Ast, node: Node.Index)`. The result type is `?full.VarDecl`.
  pub fn fullVarDecl(tree: Ast, node: Node.Index) ?full.VarDecl { unreachable; }

  /// Call `std.zig.Ast.fullIf(tree: Ast, node: Node.Index)`. The result type is `?full.If`.
  pub fn fullIf(tree: Ast, node: Node.Index) ?full.If { unreachable; }

  /// Call `std.zig.Ast.fullWhile(tree: Ast, node: Node.Index)`. The result type is `?full.While`.
  pub fn fullWhile(tree: Ast, node: Node.Index) ?full.While { unreachable; }

  /// Call `std.zig.Ast.fullFor(tree: Ast, node: Node.Index)`. The result type is `?full.For`.
  pub fn fullFor(tree: Ast, node: Node.Index) ?full.For { unreachable; }

  /// Call `std.zig.Ast.fullContainerField(tree: Ast, node: Node.Index)`. The result type is `?full.ContainerField`.
  pub fn fullContainerField(tree: Ast, node: Node.Index) ?full.ContainerField { unreachable; }

  /// Call `std.zig.Ast.fullFnProto(tree: Ast, buffer: *[1]Ast.Node.Index, node: Node.Index)`. The result type is `?full.FnProto`.
  pub fn fullFnProto(tree: Ast, buffer: *[1]Ast.Node.Index, node: Node.Index) ?full.FnProto { unreachable; }

  /// Call `std.zig.Ast.fullStructInit(tree: Ast, buffer: *[2]Ast.Node.Index, node: Node.Index)`. The result type is `?full.StructInit`.
  pub fn fullStructInit(tree: Ast, buffer: *[2]Ast.Node.Index, node: Node.Index) ?full.StructInit { unreachable; }

  /// Call `std.zig.Ast.fullArrayInit(tree: Ast, buffer: *[2]Node.Index, node: Node.Index)`. The result type is `?full.ArrayInit`.
  pub fn fullArrayInit(tree: Ast, buffer: *[2]Node.Index, node: Node.Index) ?full.ArrayInit { unreachable; }

  /// Call `std.zig.Ast.fullArrayType(tree: Ast, node: Node.Index)`. The result type is `?full.ArrayType`.
  pub fn fullArrayType(tree: Ast, node: Node.Index) ?full.ArrayType { unreachable; }

  /// Call `std.zig.Ast.fullPtrType(tree: Ast, node: Node.Index)`. The result type is `?full.PtrType`.
  pub fn fullPtrType(tree: Ast, node: Node.Index) ?full.PtrType { unreachable; }

  /// Call `std.zig.Ast.fullSlice(tree: Ast, node: Node.Index)`. The result type is `?full.Slice`.
  pub fn fullSlice(tree: Ast, node: Node.Index) ?full.Slice { unreachable; }

  /// Call `std.zig.Ast.fullContainerDecl(tree: Ast, buffer: *[2]Ast.Node.Index, node: Node.Index)`. The result type is `?full.ContainerDecl`.
  pub fn fullContainerDecl(tree: Ast, buffer: *[2]Ast.Node.Index, node: Node.Index) ?full.ContainerDecl { unreachable; }

  /// Call `std.zig.Ast.fullSwitch(tree: Ast, node: Node.Index)`. The result type is `?full.Switch`.
  pub fn fullSwitch(tree: Ast, node: Node.Index) ?full.Switch { unreachable; }

  /// Call `std.zig.Ast.fullSwitchCase(tree: Ast, node: Node.Index)`. The result type is `?full.SwitchCase`.
  pub fn fullSwitchCase(tree: Ast, node: Node.Index) ?full.SwitchCase { unreachable; }

  /// Call `std.zig.Ast.fullAsm(tree: Ast, node: Node.Index)`. The result type is `?full.Asm`.
  pub fn fullAsm(tree: Ast, node: Node.Index) ?full.Asm { unreachable; }

  /// Call `std.zig.Ast.fullCall(tree: Ast, buffer: *[1]Ast.Node.Index, node: Node.Index)`. The result type is `?full.Call`.
  pub fn fullCall(tree: Ast, buffer: *[1]Ast.Node.Index, node: Node.Index) ?full.Call { unreachable; }

  /// Call `std.zig.Ast.builtinCallParams(tree: Ast, buffer: *[2]Ast.Node.Index, node: Ast.Node.Index)`. The result type is `?[]const Node.Index`.
  pub fn builtinCallParams(tree: Ast, buffer: *[2]Ast.Node.Index, node: Ast.Node.Index) ?[]const Node.Index { unreachable; }

  /// Call `std.zig.Ast.blockStatements(tree: Ast, buffer: *[2]Ast.Node.Index, node: Ast.Node.Index)`. The result type is `?[]const Node.Index`.
  pub fn blockStatements(tree: Ast, buffer: *[2]Ast.Node.Index, node: Ast.Node.Index) ?[]const Node.Index { unreachable; }

  /// Fully assembled AST node information.
  pub const full = struct {

    /// The `std.zig.Ast.full.VarDecl` struct in `std.zig.Ast.full`.
    pub const VarDecl = struct {

      /// Field of `std.zig.Ast.full.VarDecl` with type `?TokenIndex`.
      visib_token: ?TokenIndex,

      /// Field of `std.zig.Ast.full.VarDecl` with type `?TokenIndex`.
      extern_export_token: ?TokenIndex,

      /// Field of `std.zig.Ast.full.VarDecl` with type `?TokenIndex`.
      lib_name: ?TokenIndex,

      /// Field of `std.zig.Ast.full.VarDecl` with type `?TokenIndex`.
      threadlocal_token: ?TokenIndex,

      /// Field of `std.zig.Ast.full.VarDecl` with type `?TokenIndex`.
      comptime_token: ?TokenIndex,

      /// Field of `std.zig.Ast.full.VarDecl` with type `Components`.
      ast: Components,

      /// The `std.zig.Ast.full.VarDecl.Components` struct in `std.zig.Ast.full.VarDecl`.
      pub const Components = struct {

        /// Field of `std.zig.Ast.full.VarDecl.Components` with type `TokenIndex`.
        mut_token: TokenIndex,

        /// Field of `std.zig.Ast.full.VarDecl.Components` with type `Node.OptionalIndex`.
        type_node: Node.OptionalIndex,

        /// Field of `std.zig.Ast.full.VarDecl.Components` with type `Node.OptionalIndex`.
        align_node: Node.OptionalIndex,

        /// Field of `std.zig.Ast.full.VarDecl.Components` with type `Node.OptionalIndex`.
        addrspace_node: Node.OptionalIndex,

        /// Field of `std.zig.Ast.full.VarDecl.Components` with type `Node.OptionalIndex`.
        section_node: Node.OptionalIndex,

        /// Field of `std.zig.Ast.full.VarDecl.Components` with type `Node.OptionalIndex`.
        init_node: Node.OptionalIndex,
      };

      /// Call `std.zig.Ast.full.VarDecl.firstToken(var_decl: VarDecl)`. The result type is `TokenIndex`.
      pub fn firstToken(var_decl: VarDecl) TokenIndex { unreachable; }
    };

    /// The `std.zig.Ast.full.AssignDestructure` struct in `std.zig.Ast.full`.
    pub const AssignDestructure = struct {

      /// Field of `std.zig.Ast.full.AssignDestructure` with type `?TokenIndex`.
      comptime_token: ?TokenIndex,

      /// Field of `std.zig.Ast.full.AssignDestructure` with type `Components`.
      ast: Components,

      /// The `std.zig.Ast.full.AssignDestructure.Components` struct in `std.zig.Ast.full.AssignDestructure`.
      pub const Components = struct {

        /// Field of `std.zig.Ast.full.AssignDestructure.Components` with type `[]const Node.Index`.
        variables: []const Node.Index,

        /// Field of `std.zig.Ast.full.AssignDestructure.Components` with type `TokenIndex`.
        equal_token: TokenIndex,

        /// Field of `std.zig.Ast.full.AssignDestructure.Components` with type `Node.Index`.
        value_expr: Node.Index,
      };
    };

    /// The `std.zig.Ast.full.If` struct in `std.zig.Ast.full`.
    pub const If = struct {

      /// Points to the first token after the `|`. Will either be an identifier or
      /// a `*` (with an identifier immediately after it).
      payload_token: ?TokenIndex,

      /// Points to the identifier after the `|`.
      error_token: ?TokenIndex,

      /// Populated only if else_expr != .none.
      else_token: TokenIndex,

      /// Field of `std.zig.Ast.full.If` with type `Components`.
      ast: Components,

      /// The `std.zig.Ast.full.If.Components` struct in `std.zig.Ast.full.If`.
      pub const Components = struct {

        /// Field of `std.zig.Ast.full.If.Components` with type `TokenIndex`.
        if_token: TokenIndex,

        /// Field of `std.zig.Ast.full.If.Components` with type `Node.Index`.
        cond_expr: Node.Index,

        /// Field of `std.zig.Ast.full.If.Components` with type `Node.Index`.
        then_expr: Node.Index,

        /// Field of `std.zig.Ast.full.If.Components` with type `Node.OptionalIndex`.
        else_expr: Node.OptionalIndex,
      };
    };

    /// The `std.zig.Ast.full.While` struct in `std.zig.Ast.full`.
    pub const While = struct {

      /// Field of `std.zig.Ast.full.While` with type `Components`.
      ast: Components,

      /// Field of `std.zig.Ast.full.While` with type `?TokenIndex`.
      inline_token: ?TokenIndex,

      /// Field of `std.zig.Ast.full.While` with type `?TokenIndex`.
      label_token: ?TokenIndex,

      /// Field of `std.zig.Ast.full.While` with type `?TokenIndex`.
      payload_token: ?TokenIndex,

      /// Field of `std.zig.Ast.full.While` with type `?TokenIndex`.
      error_token: ?TokenIndex,

      /// Populated only if else_expr != none.
      else_token: TokenIndex,

      /// The `std.zig.Ast.full.While.Components` struct in `std.zig.Ast.full.While`.
      pub const Components = struct {

        /// Field of `std.zig.Ast.full.While.Components` with type `TokenIndex`.
        while_token: TokenIndex,

        /// Field of `std.zig.Ast.full.While.Components` with type `Node.Index`.
        cond_expr: Node.Index,

        /// Field of `std.zig.Ast.full.While.Components` with type `Node.OptionalIndex`.
        cont_expr: Node.OptionalIndex,

        /// Field of `std.zig.Ast.full.While.Components` with type `Node.Index`.
        then_expr: Node.Index,

        /// Field of `std.zig.Ast.full.While.Components` with type `Node.OptionalIndex`.
        else_expr: Node.OptionalIndex,
      };
    };

    /// The `std.zig.Ast.full.For` struct in `std.zig.Ast.full`.
    pub const For = struct {

      /// Field of `std.zig.Ast.full.For` with type `Components`.
      ast: Components,

      /// Field of `std.zig.Ast.full.For` with type `?TokenIndex`.
      inline_token: ?TokenIndex,

      /// Field of `std.zig.Ast.full.For` with type `?TokenIndex`.
      label_token: ?TokenIndex,

      /// Field of `std.zig.Ast.full.For` with type `TokenIndex`.
      payload_token: TokenIndex,

      /// Populated only if else_expr != .none.
      else_token: ?TokenIndex,

      /// The `std.zig.Ast.full.For.Components` struct in `std.zig.Ast.full.For`.
      pub const Components = struct {

        /// Field of `std.zig.Ast.full.For.Components` with type `TokenIndex`.
        for_token: TokenIndex,

        /// Field of `std.zig.Ast.full.For.Components` with type `[]const Node.Index`.
        inputs: []const Node.Index,

        /// Field of `std.zig.Ast.full.For.Components` with type `Node.Index`.
        then_expr: Node.Index,

        /// Field of `std.zig.Ast.full.For.Components` with type `Node.OptionalIndex`.
        else_expr: Node.OptionalIndex,
      };
    };

    /// The `std.zig.Ast.full.ContainerField` struct in `std.zig.Ast.full`.
    pub const ContainerField = struct {

      /// Field of `std.zig.Ast.full.ContainerField` with type `?TokenIndex`.
      comptime_token: ?TokenIndex,

      /// Field of `std.zig.Ast.full.ContainerField` with type `Components`.
      ast: Components,

      /// The `std.zig.Ast.full.ContainerField.Components` struct in `std.zig.Ast.full.ContainerField`.
      pub const Components = struct {

        /// Field of `std.zig.Ast.full.ContainerField.Components` with type `TokenIndex`.
        main_token: TokenIndex,

        /// Can only be `.none` after calling `convertToNonTupleLike`.
        type_expr: Node.OptionalIndex,

        /// Field of `std.zig.Ast.full.ContainerField.Components` with type `Node.OptionalIndex`.
        align_expr: Node.OptionalIndex,

        /// Field of `std.zig.Ast.full.ContainerField.Components` with type `Node.OptionalIndex`.
        value_expr: Node.OptionalIndex,

        /// Field of `std.zig.Ast.full.ContainerField.Components` with type `bool`.
        tuple_like: bool,
      };

      /// Call `std.zig.Ast.full.ContainerField.firstToken(cf: ContainerField)`. The result type is `TokenIndex`.
      pub fn firstToken(cf: ContainerField) TokenIndex { unreachable; }

      /// Call `std.zig.Ast.full.ContainerField.convertToNonTupleLike(cf: *ContainerField, tree: *const Ast)`. The result type is `void`.
      pub fn convertToNonTupleLike(cf: *ContainerField, tree: *const Ast) void { unreachable; }
    };

    /// The `std.zig.Ast.full.FnProto` struct in `std.zig.Ast.full`.
    pub const FnProto = struct {

      /// Field of `std.zig.Ast.full.FnProto` with type `?TokenIndex`.
      visib_token: ?TokenIndex,

      /// Field of `std.zig.Ast.full.FnProto` with type `?TokenIndex`.
      extern_export_inline_token: ?TokenIndex,

      /// Field of `std.zig.Ast.full.FnProto` with type `?TokenIndex`.
      lib_name: ?TokenIndex,

      /// Field of `std.zig.Ast.full.FnProto` with type `?TokenIndex`.
      name_token: ?TokenIndex,

      /// Field of `std.zig.Ast.full.FnProto` with type `TokenIndex`.
      lparen: TokenIndex,

      /// Field of `std.zig.Ast.full.FnProto` with type `Components`.
      ast: Components,

      /// The `std.zig.Ast.full.FnProto.Components` struct in `std.zig.Ast.full.FnProto`.
      pub const Components = struct {

        /// Field of `std.zig.Ast.full.FnProto.Components` with type `Node.Index`.
        proto_node: Node.Index,

        /// Field of `std.zig.Ast.full.FnProto.Components` with type `TokenIndex`.
        fn_token: TokenIndex,

        /// Field of `std.zig.Ast.full.FnProto.Components` with type `Node.OptionalIndex`.
        return_type: Node.OptionalIndex,

        /// Field of `std.zig.Ast.full.FnProto.Components` with type `[]const Node.Index`.
        params: []const Node.Index,

        /// Field of `std.zig.Ast.full.FnProto.Components` with type `Node.OptionalIndex`.
        align_expr: Node.OptionalIndex,

        /// Field of `std.zig.Ast.full.FnProto.Components` with type `Node.OptionalIndex`.
        addrspace_expr: Node.OptionalIndex,

        /// Field of `std.zig.Ast.full.FnProto.Components` with type `Node.OptionalIndex`.
        section_expr: Node.OptionalIndex,

        /// Field of `std.zig.Ast.full.FnProto.Components` with type `Node.OptionalIndex`.
        callconv_expr: Node.OptionalIndex,
      };

      /// The `std.zig.Ast.full.FnProto.Param` struct in `std.zig.Ast.full.FnProto`.
      pub const Param = struct {

        /// Field of `std.zig.Ast.full.FnProto.Param` with type `?TokenIndex`.
        first_doc_comment: ?TokenIndex,

        /// Field of `std.zig.Ast.full.FnProto.Param` with type `?TokenIndex`.
        name_token: ?TokenIndex,

        /// Field of `std.zig.Ast.full.FnProto.Param` with type `?TokenIndex`.
        comptime_noalias: ?TokenIndex,

        /// Field of `std.zig.Ast.full.FnProto.Param` with type `?TokenIndex`.
        anytype_ellipsis3: ?TokenIndex,

        /// Field of `std.zig.Ast.full.FnProto.Param` with type `?Node.Index`.
        type_expr: ?Node.Index,
      };

      /// Call `std.zig.Ast.full.FnProto.firstToken(fn_proto: FnProto)`. The result type is `TokenIndex`.
      pub fn firstToken(fn_proto: FnProto) TokenIndex { unreachable; }

      /// Abstracts over the fact that anytype and ... are not included
      /// in the params slice, since they are simple identifiers and
      /// not sub-expressions.
      pub const Iterator = struct {

        /// Field of `std.zig.Ast.full.FnProto.Iterator` with type `*const Ast`.
        tree: *const Ast,

        /// Field of `std.zig.Ast.full.FnProto.Iterator` with type `*const FnProto`.
        fn_proto: *const FnProto,

        /// Field of `std.zig.Ast.full.FnProto.Iterator` with type `usize`.
        param_i: usize,

        /// Field of `std.zig.Ast.full.FnProto.Iterator` with type `TokenIndex`.
        tok_i: TokenIndex,

        /// Field of `std.zig.Ast.full.FnProto.Iterator` with type `bool`.
        tok_flag: bool,

        /// Call `std.zig.Ast.full.FnProto.Iterator.next(it: *Iterator)`. The result type is `?Param`.
        pub fn next(it: *Iterator) ?Param { unreachable; }
      };

      /// Call `std.zig.Ast.full.FnProto.iterate(fn_proto: *const FnProto, tree: *const Ast)`. The result type is `Iterator`.
      pub fn iterate(fn_proto: *const FnProto, tree: *const Ast) Iterator { unreachable; }
    };

    /// The `std.zig.Ast.full.StructInit` struct in `std.zig.Ast.full`.
    pub const StructInit = struct {

      /// Field of `std.zig.Ast.full.StructInit` with type `Components`.
      ast: Components,

      /// The `std.zig.Ast.full.StructInit.Components` struct in `std.zig.Ast.full.StructInit`.
      pub const Components = struct {

        /// Field of `std.zig.Ast.full.StructInit.Components` with type `TokenIndex`.
        lbrace: TokenIndex,

        /// Field of `std.zig.Ast.full.StructInit.Components` with type `[]const Node.Index`.
        fields: []const Node.Index,

        /// Field of `std.zig.Ast.full.StructInit.Components` with type `Node.OptionalIndex`.
        type_expr: Node.OptionalIndex,
      };
    };

    /// The `std.zig.Ast.full.ArrayInit` struct in `std.zig.Ast.full`.
    pub const ArrayInit = struct {

      /// Field of `std.zig.Ast.full.ArrayInit` with type `Components`.
      ast: Components,

      /// The `std.zig.Ast.full.ArrayInit.Components` struct in `std.zig.Ast.full.ArrayInit`.
      pub const Components = struct {

        /// Field of `std.zig.Ast.full.ArrayInit.Components` with type `TokenIndex`.
        lbrace: TokenIndex,

        /// Field of `std.zig.Ast.full.ArrayInit.Components` with type `[]const Node.Index`.
        elements: []const Node.Index,

        /// Field of `std.zig.Ast.full.ArrayInit.Components` with type `Node.OptionalIndex`.
        type_expr: Node.OptionalIndex,
      };
    };

    /// The `std.zig.Ast.full.ArrayType` struct in `std.zig.Ast.full`.
    pub const ArrayType = struct {

      /// Field of `std.zig.Ast.full.ArrayType` with type `Components`.
      ast: Components,

      /// The `std.zig.Ast.full.ArrayType.Components` struct in `std.zig.Ast.full.ArrayType`.
      pub const Components = struct {

        /// Field of `std.zig.Ast.full.ArrayType.Components` with type `TokenIndex`.
        lbracket: TokenIndex,

        /// Field of `std.zig.Ast.full.ArrayType.Components` with type `Node.Index`.
        elem_count: Node.Index,

        /// Field of `std.zig.Ast.full.ArrayType.Components` with type `Node.OptionalIndex`.
        sentinel: Node.OptionalIndex,

        /// Field of `std.zig.Ast.full.ArrayType.Components` with type `Node.Index`.
        elem_type: Node.Index,
      };
    };

    /// The `std.zig.Ast.full.PtrType` struct in `std.zig.Ast.full`.
    pub const PtrType = struct {

      /// Field of `std.zig.Ast.full.PtrType` with type `std.lang.Type.Pointer.Size`.
      size: std.lang.Type.Pointer.Size,

      /// Field of `std.zig.Ast.full.PtrType` with type `?TokenIndex`.
      allowzero_token: ?TokenIndex,

      /// Field of `std.zig.Ast.full.PtrType` with type `?TokenIndex`.
      const_token: ?TokenIndex,

      /// Field of `std.zig.Ast.full.PtrType` with type `?TokenIndex`.
      volatile_token: ?TokenIndex,

      /// Field of `std.zig.Ast.full.PtrType` with type `?TokenIndex`.
      duplicate_token: ?TokenIndex,

      /// Field of `std.zig.Ast.full.PtrType` with type `Components`.
      ast: Components,

      /// The `std.zig.Ast.full.PtrType.Components` struct in `std.zig.Ast.full.PtrType`.
      pub const Components = struct {

        /// Field of `std.zig.Ast.full.PtrType.Components` with type `TokenIndex`.
        main_token: TokenIndex,

        /// Field of `std.zig.Ast.full.PtrType.Components` with type `Node.OptionalIndex`.
        align_node: Node.OptionalIndex,

        /// Field of `std.zig.Ast.full.PtrType.Components` with type `Node.OptionalIndex`.
        addrspace_node: Node.OptionalIndex,

        /// Field of `std.zig.Ast.full.PtrType.Components` with type `Node.OptionalIndex`.
        sentinel: Node.OptionalIndex,

        /// Field of `std.zig.Ast.full.PtrType.Components` with type `Node.OptionalIndex`.
        bit_range_start: Node.OptionalIndex,

        /// Field of `std.zig.Ast.full.PtrType.Components` with type `Node.OptionalIndex`.
        bit_range_end: Node.OptionalIndex,

        /// Field of `std.zig.Ast.full.PtrType.Components` with type `Node.Index`.
        child_type: Node.Index,
      };
    };

    /// The `std.zig.Ast.full.Slice` struct in `std.zig.Ast.full`.
    pub const Slice = struct {

      /// Field of `std.zig.Ast.full.Slice` with type `Components`.
      ast: Components,

      /// The `std.zig.Ast.full.Slice.Components` struct in `std.zig.Ast.full.Slice`.
      pub const Components = struct {

        /// Field of `std.zig.Ast.full.Slice.Components` with type `Node.Index`.
        sliced: Node.Index,

        /// Field of `std.zig.Ast.full.Slice.Components` with type `TokenIndex`.
        lbracket: TokenIndex,

        /// Field of `std.zig.Ast.full.Slice.Components` with type `Node.Index`.
        start: Node.Index,

        /// Field of `std.zig.Ast.full.Slice.Components` with type `Node.OptionalIndex`.
        end: Node.OptionalIndex,

        /// Field of `std.zig.Ast.full.Slice.Components` with type `Node.OptionalIndex`.
        sentinel: Node.OptionalIndex,
      };
    };

    /// The `std.zig.Ast.full.ContainerDecl` struct in `std.zig.Ast.full`.
    pub const ContainerDecl = struct {

      /// Field of `std.zig.Ast.full.ContainerDecl` with type `?TokenIndex`.
      layout_token: ?TokenIndex,

      /// Field of `std.zig.Ast.full.ContainerDecl` with type `Components`.
      ast: Components,

      /// The `std.zig.Ast.full.ContainerDecl.Components` struct in `std.zig.Ast.full.ContainerDecl`.
      pub const Components = struct {

        /// Field of `std.zig.Ast.full.ContainerDecl.Components` with type `TokenIndex`.
        main_token: TokenIndex,

        /// Populated when main_token is Keyword_union.
        enum_token: ?TokenIndex,

        /// Field of `std.zig.Ast.full.ContainerDecl.Components` with type `[]const Node.Index`.
        members: []const Node.Index,

        /// Field of `std.zig.Ast.full.ContainerDecl.Components` with type `Node.OptionalIndex`.
        arg: Node.OptionalIndex,
      };
    };

    /// The `std.zig.Ast.full.Switch` struct in `std.zig.Ast.full`.
    pub const Switch = struct {

      /// Field of `std.zig.Ast.full.Switch` with type `Components`.
      ast: Components,

      /// Field of `std.zig.Ast.full.Switch` with type `?TokenIndex`.
      label_token: ?TokenIndex,

      /// The `std.zig.Ast.full.Switch.Components` struct in `std.zig.Ast.full.Switch`.
      pub const Components = struct {

        /// Field of `std.zig.Ast.full.Switch.Components` with type `TokenIndex`.
        switch_token: TokenIndex,

        /// Field of `std.zig.Ast.full.Switch.Components` with type `Node.Index`.
        condition: Node.Index,

        /// Field of `std.zig.Ast.full.Switch.Components` with type `[]const Node.Index`.
        cases: []const Node.Index,
      };
    };

    /// The `std.zig.Ast.full.SwitchCase` struct in `std.zig.Ast.full`.
    pub const SwitchCase = struct {

      /// Field of `std.zig.Ast.full.SwitchCase` with type `?TokenIndex`.
      inline_token: ?TokenIndex,

      /// Points to the first token after the `|`. Will either be an identifier or
      /// a `*` (with an identifier immediately after it).
      payload_token: ?TokenIndex,

      /// Field of `std.zig.Ast.full.SwitchCase` with type `Components`.
      ast: Components,

      /// The `std.zig.Ast.full.SwitchCase.Components` struct in `std.zig.Ast.full.SwitchCase`.
      pub const Components = struct {

        /// If empty, this is an else case
        values: []const Node.Index,

        /// Field of `std.zig.Ast.full.SwitchCase.Components` with type `TokenIndex`.
        arrow_token: TokenIndex,

        /// Field of `std.zig.Ast.full.SwitchCase.Components` with type `Node.Index`.
        target_expr: Node.Index,
      };
    };

    /// The `std.zig.Ast.full.Asm` struct in `std.zig.Ast.full`.
    pub const Asm = struct {

      /// Field of `std.zig.Ast.full.Asm` with type `Components`.
      ast: Components,

      /// Field of `std.zig.Ast.full.Asm` with type `?TokenIndex`.
      volatile_token: ?TokenIndex,

      /// Field of `std.zig.Ast.full.Asm` with type `[]const Node.Index`.
      outputs: []const Node.Index,

      /// Field of `std.zig.Ast.full.Asm` with type `[]const Node.Index`.
      inputs: []const Node.Index,

      /// The `std.zig.Ast.full.Asm.Components` struct in `std.zig.Ast.full.Asm`.
      pub const Components = struct {

        /// Field of `std.zig.Ast.full.Asm.Components` with type `TokenIndex`.
        asm_token: TokenIndex,

        /// Field of `std.zig.Ast.full.Asm.Components` with type `Node.Index`.
        template: Node.Index,

        /// Field of `std.zig.Ast.full.Asm.Components` with type `[]const Node.Index`.
        items: []const Node.Index,

        /// Field of `std.zig.Ast.full.Asm.Components` with type `Node.OptionalIndex`.
        clobbers: Node.OptionalIndex,

        /// Field of `std.zig.Ast.full.Asm.Components` with type `TokenIndex`.
        rparen: TokenIndex,
      };
    };

    /// The `std.zig.Ast.full.Call` struct in `std.zig.Ast.full`.
    pub const Call = struct {

      /// Field of `std.zig.Ast.full.Call` with type `Components`.
      ast: Components,

      /// The `std.zig.Ast.full.Call.Components` struct in `std.zig.Ast.full.Call`.
      pub const Components = struct {

        /// Field of `std.zig.Ast.full.Call.Components` with type `TokenIndex`.
        lparen: TokenIndex,

        /// Field of `std.zig.Ast.full.Call.Components` with type `Node.Index`.
        fn_expr: Node.Index,

        /// Field of `std.zig.Ast.full.Call.Components` with type `[]const Node.Index`.
        params: []const Node.Index,
      };
    };
  };

  /// The `std.zig.Ast.Error` struct in `std.zig.Ast`.
  pub const Error = struct {

    /// Field of `std.zig.Ast.Error` with type `Tag`.
    tag: Tag,

    /// Field of `std.zig.Ast.Error` with type `bool`. Defaults to `false`.
    is_note: bool,

    /// True if `token` points to the token before the token causing an issue.
    token_is_prev: bool,

    /// Field of `std.zig.Ast.Error` with type `TokenIndex`.
    token: TokenIndex,

    /// The `std.zig.Ast.Error.Tag` enum in `std.zig.Ast.Error`.
    pub const Tag = enum {

      /// Use `.chained_comparison_operators` when a `std.zig.Ast.Error.Tag` value is expected.
      chained_comparison_operators,

      /// Use `.decl_between_fields` when a `std.zig.Ast.Error.Tag` value is expected.
      decl_between_fields,

      /// Use `.expected_block` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_block,

      /// Use `.expected_block_or_assignment` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_block_or_assignment,

      /// Use `.expected_block_or_expr` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_block_or_expr,

      /// Use `.expected_block_or_field` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_block_or_field,

      /// Use `.expected_container_members` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_container_members,

      /// Use `.expected_expr` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_expr,

      /// Use `.expected_expr_or_assignment` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_expr_or_assignment,

      /// Use `.expected_expr_or_var_decl` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_expr_or_var_decl,

      /// Use `.expected_fn` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_fn,

      /// Use `.expected_inlinable` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_inlinable,

      /// Use `.expected_labelable` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_labelable,

      /// Use `.expected_param_list` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_param_list,

      /// Use `.expected_prefix_expr` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_prefix_expr,

      /// Use `.expected_primary_type_expr` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_primary_type_expr,

      /// Use `.expected_pub_item` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_pub_item,

      /// Use `.expected_return_type` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_return_type,

      /// Use `.expected_semi_or_else` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_semi_or_else,

      /// Use `.expected_semi_or_lbrace` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_semi_or_lbrace,

      /// Use `.expected_statement` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_statement,

      /// Use `.expected_suffix_op` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_suffix_op,

      /// Use `.expected_type_expr` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_type_expr,

      /// Use `.expected_var_decl` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_var_decl,

      /// Use `.expected_var_decl_or_fn` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_var_decl_or_fn,

      /// Use `.expected_loop_payload` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_loop_payload,

      /// Use `.expected_container` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_container,

      /// Use `.extern_fn_body` when a `std.zig.Ast.Error.Tag` value is expected.
      extern_fn_body,

      /// Use `.extra_addrspace_qualifier` when a `std.zig.Ast.Error.Tag` value is expected.
      extra_addrspace_qualifier,

      /// Use `.extra_align_qualifier` when a `std.zig.Ast.Error.Tag` value is expected.
      extra_align_qualifier,

      /// Use `.ptr_mod_on_array_child_type` when a `std.zig.Ast.Error.Tag` value is expected.
      ptr_mod_on_array_child_type,

      /// Use `.invalid_bit_range` when a `std.zig.Ast.Error.Tag` value is expected.
      invalid_bit_range,

      /// Use `.same_line_doc_comment` when a `std.zig.Ast.Error.Tag` value is expected.
      same_line_doc_comment,

      /// Use `.unattached_doc_comment` when a `std.zig.Ast.Error.Tag` value is expected.
      unattached_doc_comment,

      /// Use `.test_doc_comment` when a `std.zig.Ast.Error.Tag` value is expected.
      test_doc_comment,

      /// Use `.comptime_doc_comment` when a `std.zig.Ast.Error.Tag` value is expected.
      comptime_doc_comment,

      /// Use `.varargs_nonfinal` when a `std.zig.Ast.Error.Tag` value is expected.
      varargs_nonfinal,

      /// Use `.expected_semi_after_decl` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_semi_after_decl,

      /// Use `.expected_semi_after_stmt` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_semi_after_stmt,

      /// Use `.expected_comma_after_field` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_comma_after_field,

      /// Use `.expected_comma_after_arg` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_comma_after_arg,

      /// Use `.expected_comma_after_param` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_comma_after_param,

      /// Use `.expected_comma_after_initializer` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_comma_after_initializer,

      /// Use `.expected_comma_after_switch_prong` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_comma_after_switch_prong,

      /// Use `.expected_comma_after_for_operand` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_comma_after_for_operand,

      /// Use `.expected_comma_after_capture` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_comma_after_capture,

      /// Use `.expected_initializer` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_initializer,

      /// Use `.mismatched_binary_op_whitespace` when a `std.zig.Ast.Error.Tag` value is expected.
      mismatched_binary_op_whitespace,

      /// Use `.invalid_ampersand_ampersand` when a `std.zig.Ast.Error.Tag` value is expected.
      invalid_ampersand_ampersand,

      /// Use `.c_style_container` when a `std.zig.Ast.Error.Tag` value is expected.
      c_style_container,

      /// Use `.expected_var_const` when a `std.zig.Ast.Error.Tag` value is expected.
      expected_var_const,

      /// Use `.wrong_equal_var_decl` when a `std.zig.Ast.Error.Tag` value is expected.
      wrong_equal_var_decl,

      /// Use `.var_const_decl` when a `std.zig.Ast.Error.Tag` value is expected.
      var_const_decl,

      /// Use `.zig_style_container` when a `std.zig.Ast.Error.Tag` value is expected.
      zig_style_container,

      /// Use `.previous_field` when a `std.zig.Ast.Error.Tag` value is expected.
      previous_field,

      /// Use `.next_field` when a `std.zig.Ast.Error.Tag` value is expected.
      next_field,

      /// `expected_tag` is populated.
      expected_token,

      /// `offset` is populated
      invalid_byte,
    };
  };

  /// Index into `extra_data`.
  pub const ExtraIndex = enum {
  };

  /// The `std.zig.Ast.Node` struct in `std.zig.Ast`.
  pub const Node = struct {

    /// Field of `std.zig.Ast.Node` with type `Tag`.
    tag: Tag,

    /// Field of `std.zig.Ast.Node` with type `TokenIndex`.
    main_token: TokenIndex,

    /// Field of `std.zig.Ast.Node` with type `Data`.
    data: Data,

    /// Index into `nodes`.
    pub const Index = enum {

      /// Use `.root` when a `std.zig.Ast.Node.Index` value is expected.
      root,

      /// Call `std.zig.Ast.Node.Index.toOptional(i: Index)`. The result type is `OptionalIndex`.
      pub fn toOptional(i: Index) OptionalIndex { unreachable; }

      /// Call `std.zig.Ast.Node.Index.toOffset(base: Index, destination: Index)`. The result type is `Offset`.
      pub fn toOffset(base: Index, destination: Index) Offset { unreachable; }
    };

    /// Index into `nodes`, or null.
    pub const OptionalIndex = enum {

      /// Use `.root` when a `std.zig.Ast.Node.OptionalIndex` value is expected.
      root,

      /// Use `.none` when a `std.zig.Ast.Node.OptionalIndex` value is expected.
      none,

      /// Call `std.zig.Ast.Node.OptionalIndex.unwrap(oi: OptionalIndex)`. The result type is `?Index`.
      pub fn unwrap(oi: OptionalIndex) ?Index { unreachable; }

      /// Call `std.zig.Ast.Node.OptionalIndex.fromOptional(oi: ?Index)`. The result type is `OptionalIndex`.
      pub fn fromOptional(oi: ?Index) OptionalIndex { unreachable; }
    };

    /// A relative node index.
    pub const Offset = enum {

      /// Use `.zero` when a `std.zig.Ast.Node.Offset` value is expected.
      zero,

      /// Call `std.zig.Ast.Node.Offset.toOptional(o: Offset)`. The result type is `OptionalOffset`.
      pub fn toOptional(o: Offset) OptionalOffset { unreachable; }

      /// Call `std.zig.Ast.Node.Offset.toAbsolute(offset: Offset, base: Index)`. The result type is `Index`.
      pub fn toAbsolute(offset: Offset, base: Index) Index { unreachable; }
    };

    /// A relative node index, or null.
    pub const OptionalOffset = enum {

      /// Use `.none` when a `std.zig.Ast.Node.OptionalOffset` value is expected.
      none,

      /// Call `std.zig.Ast.Node.OptionalOffset.unwrap(oo: OptionalOffset)`. The result type is `?Offset`.
      pub fn unwrap(oo: OptionalOffset) ?Offset { unreachable; }
    };

    /// The FooComma/FooSemicolon variants exist to ease the implementation of
    /// `Ast.lastToken()`
    pub const Tag = enum {

      /// The root node which is guaranteed to be at `Node.Index.root`.
      /// The meaning of the `data` field depends on whether it is a `.zig` or
      /// `.zon` file.
      ///
      /// The `main_token` field is the first token for the source file.
      root,

      /// `test {}`,
      /// `test "name" {}`,
      /// `test identifier {}`.
      ///
      /// The `data` field is a `.opt_token_and_node`:
      ///   1. a `OptionalTokenIndex` to the test name token (must be string literal or identifier), if any.
      ///   2. a `Node.Index` to the block.
      ///
      /// The `main_token` field is the `test` token.
      test_decl,

      /// The `data` field is a `.extra_and_opt_node`:
      ///   1. a `ExtraIndex` to `GlobalVarDecl`.
      ///   2. a `Node.OptionalIndex` to the initialization expression.
      ///
      /// The `main_token` field is the `var` or `const` token.
      ///
      /// The initialization expression can't be `.none` unless it is part of
      /// a `assign_destructure` node or a parsing error occured.
      global_var_decl,

      /// `var a: b align(c) = d`.
      /// `const main_token: type_node align(align_node) = init_expr`.
      ///
      /// The `data` field is a `.extra_and_opt_node`:
      ///   1. a `ExtraIndex` to `LocalVarDecl`.
      ///   2. a `Node.OptionalIndex` to the initialization expression-
      ///
      /// The `main_token` field is the `var` or `const` token.
      ///
      /// The initialization expression can't be `.none` unless it is part of
      /// a `assign_destructure` node or a parsing error occured.
      local_var_decl,

      /// `var a: b = c`.
      /// `const name_token: type_expr = init_expr`.
      /// Can be local or global.
      ///
      /// The `data` field is a `.opt_node_and_opt_node`:
      ///   1. a `Node.OptionalIndex` to the type expression, if any.
      ///   2. a `Node.OptionalIndex` to the initialization expression.
      ///
      /// The `main_token` field is the `var` or `const` token.
      ///
      /// The initialization expression can't be `.none` unless it is part of
      /// a `assign_destructure` node or a parsing error occured.
      simple_var_decl,

      /// `var a align(b) = c`.
      /// `const name_token align(align_expr) = init_expr`.
      /// Can be local or global.
      ///
      /// The `data` field is a `.node_and_opt_node`:
      ///   1. a `Node.Index` to the alignment expression.
      ///   2. a `Node.OptionalIndex` to the initialization expression.
      ///
      /// The `main_token` field is the `var` or `const` token.
      ///
      /// The initialization expression can't be `.none` unless it is part of
      /// a `assign_destructure` node or a parsing error occured.
      aligned_var_decl,

      /// `lhs.a`.
      ///
      /// The `data` field is a `.node_and_token`:
      ///   1. a `Node.Index` to the left side of the field access.
      ///   2. a `TokenIndex` to the field name identifier.
      ///
      /// The `main_token` field is the `.` token.
      field_access,

      /// `lhs.?`.
      ///
      /// The `data` field is a `.node_and_token`:
      ///   1. a `Node.Index` to the left side of the optional unwrap.
      ///   2. a `TokenIndex` to the `?` token.
      ///
      /// The `main_token` field is the `.` token.
      unwrap_optional,

      /// `lhs == rhs`. The `main_token` field is the `==` token.
      equal_equal,

      /// `lhs != rhs`. The `main_token` field is the `!=` token.
      bang_equal,

      /// `lhs < rhs`. The `main_token` field is the `<` token.
      less_than,

      /// `lhs > rhs`. The `main_token` field is the `>` token.
      greater_than,

      /// `lhs <= rhs`. The `main_token` field is the `<=` token.
      less_or_equal,

      /// `lhs >= rhs`. The `main_token` field is the `>=` token.
      greater_or_equal,

      /// `lhs *= rhs`. The `main_token` field is the `*=` token.
      assign_mul,

      /// `lhs /= rhs`. The `main_token` field is the `/=` token.
      assign_div,

      /// `lhs %= rhs`. The `main_token` field is the `%=` token.
      assign_mod,

      /// `lhs += rhs`. The `main_token` field is the `+=` token.
      assign_add,

      /// `lhs -= rhs`. The `main_token` field is the `-=` token.
      assign_sub,

      /// `lhs <<= rhs`. The `main_token` field is the `<<=` token.
      assign_shl,

      /// `lhs <<|= rhs`. The `main_token` field is the `<<|=` token.
      assign_shl_sat,

      /// `lhs >>= rhs`. The `main_token` field is the `>>=` token.
      assign_shr,

      /// `lhs &= rhs`. The `main_token` field is the `&=` token.
      assign_bit_and,

      /// `lhs ^= rhs`. The `main_token` field is the `^=` token.
      assign_bit_xor,

      /// `lhs |= rhs`. The `main_token` field is the `|=` token.
      assign_bit_or,

      /// `lhs *%= rhs`. The `main_token` field is the `*%=` token.
      assign_mul_wrap,

      /// `lhs +%= rhs`. The `main_token` field is the `+%=` token.
      assign_add_wrap,

      /// `lhs -%= rhs`. The `main_token` field is the `-%=` token.
      assign_sub_wrap,

      /// `lhs *|= rhs`. The `main_token` field is the `*%=` token.
      assign_mul_sat,

      /// `lhs +|= rhs`. The `main_token` field is the `+|=` token.
      assign_add_sat,

      /// `lhs -|= rhs`. The `main_token` field is the `-|=` token.
      assign_sub_sat,

      /// `lhs = rhs`. The `main_token` field is the `=` token.
      assign,

      /// `a, b, ... = rhs`.
      ///
      /// The `data` field is a `.extra_and_node`:
      ///   1. a `ExtraIndex`. Further explained below.
      ///   2. a `Node.Index` to the initialization expression.
      ///
      /// The `main_token` field is the `=` token.
      ///
      /// The `ExtraIndex` stores the following data:
      /// ```
      /// elem_count: u32,
      /// variables: [elem_count]Node.Index,
      /// ```
      ///
      /// Each node in `variables` has one of the following tags:
      ///   - `global_var_decl`
      ///   - `local_var_decl`
      ///   - `simple_var_decl`
      ///   - `aligned_var_decl`
      ///   - Any expression node
      ///
      /// The first 4 tags correspond to a `var` or `const` lhs node (note
      /// that their initialization expression is always `.none`).
      /// An expression node corresponds to a standard assignment LHS (which
      /// must be evaluated as an lvalue). There may be a preceding
      /// `comptime` token, which does not create a corresponding `comptime`
      /// node so must be manually detected.
      assign_destructure,

      /// `lhs || rhs`. The `main_token` field is the `||` token.
      merge_error_sets,

      /// `lhs * rhs`. The `main_token` field is the `*` token.
      mul,

      /// `lhs / rhs`. The `main_token` field is the `/` token.
      div,

      /// `lhs % rhs`. The `main_token` field is the `%` token.
      mod,

      /// `lhs *% rhs`. The `main_token` field is the `*%` token.
      mul_wrap,

      /// `lhs *| rhs`. The `main_token` field is the `*|` token.
      mul_sat,

      /// `lhs + rhs`. The `main_token` field is the `+` token.
      add,

      /// `lhs - rhs`. The `main_token` field is the `-` token.
      sub,

      /// `lhs ++ rhs`. The `main_token` field is the `++` token.
      array_cat,

      /// `lhs +% rhs`. The `main_token` field is the `+%` token.
      add_wrap,

      /// `lhs -% rhs`. The `main_token` field is the `-%` token.
      sub_wrap,

      /// `lhs +| rhs`. The `main_token` field is the `+|` token.
      add_sat,

      /// `lhs -| rhs`. The `main_token` field is the `-|` token.
      sub_sat,

      /// `lhs << rhs`. The `main_token` field is the `<<` token.
      shl,

      /// `lhs <<| rhs`. The `main_token` field is the `<<|` token.
      shl_sat,

      /// `lhs >> rhs`. The `main_token` field is the `>>` token.
      shr,

      /// `lhs & rhs`. The `main_token` field is the `&` token.
      bit_and,

      /// `lhs ^ rhs`. The `main_token` field is the `^` token.
      bit_xor,

      /// `lhs | rhs`. The `main_token` field is the `|` token.
      bit_or,

      /// `lhs and rhs`. The `main_token` field is the `and` token.
      bool_and,

      /// `lhs or rhs`. The `main_token` field is the `or` token.
      bool_or,

      /// `!expr`. The `main_token` field is the `!` token.
      bool_not,

      /// `-expr`. The `main_token` field is the `-` token.
      negation,

      /// `~expr`. The `main_token` field is the `~` token.
      bit_not,

      /// `-%expr`. The `main_token` field is the `-%` token.
      negation_wrap,

      /// `&expr`. The `main_token` field is the `&` token.
      address_of,

      /// `?expr`. The `main_token` field is the `?` token.
      optional_type,

      /// `[lhs]rhs`. The `main_token` field is the `[` token.
      array_type,

      /// `[lhs:a]b`.
      ///
      /// The `data` field is a `.node_and_extra`:
      ///   1. a `Node.Index` to the length expression.
      ///   2. a `ExtraIndex` to `ArrayTypeSentinel`.
      ///
      /// The `main_token` field is the `[` token.
      array_type_sentinel,

      /// `[*]align(lhs) rhs`,
      /// `*align(lhs) rhs`,
      /// `[]rhs`.
      ///
      /// The `data` field is a `.opt_node_and_node`:
      ///   1. a `Node.OptionalIndex` to the alignment expression, if any.
      ///   2. a `Node.Index` to the element type expression.
      ///
      /// The `main_token` is the asterisk if a single item pointer or the
      /// lbracket if a slice, many-item pointer, or C-pointer.
      ptr_type_aligned,

      /// `[*:lhs]rhs`,
      /// `*rhs`,
      /// `[:lhs]rhs`.
      ///
      /// The `data` field is a `.opt_node_and_node`:
      ///   1. a `Node.OptionalIndex` to the sentinel expression, if any.
      ///   2. a `Node.Index` to the element type expression.
      ///
      /// The `main_token` is the asterisk if a single item pointer or the
      /// lbracket if a slice, many-item pointer, or C-pointer.
      ptr_type_sentinel,

      /// The `data` field is a `.extra_and_node`:
      ///   1. a `ExtraIndex` to `PtrType`.
      ///   2. a `Node.Index` to the element type expression.
      ///
      /// The `main_token` is the asterisk if a single item pointer or the
      /// lbracket if a slice, many-item pointer, or C-pointer.
      ptr_type,

      /// The `data` field is a `.extra_and_node`:
      ///   1. a `ExtraIndex` to `PtrTypeBitRange`.
      ///   2. a `Node.Index` to the element type expression.
      ///
      /// The `main_token` is the asterisk if a single item pointer or the
      /// lbracket if a slice, many-item pointer, or C-pointer.
      ptr_type_bit_range,

      /// `lhs[rhs..]`
      ///
      /// The `main_token` field is the `[` token.
      slice_open,

      /// `sliced[start..end]`.
      ///
      /// The `data` field is a `.node_and_extra`:
      ///   1. a `Node.Index` to the sliced expression.
      ///   2. a `ExtraIndex` to `Slice`.
      ///
      /// The `main_token` field is the `[` token.
      slice,

      /// `sliced[start..end :sentinel]`,
      /// `sliced[start.. :sentinel]`.
      ///
      /// The `data` field is a `.node_and_extra`:
      ///   1. a `Node.Index` to the sliced expression.
      ///   2. a `ExtraIndex` to `SliceSentinel`.
      ///
      /// The `main_token` field is the `[` token.
      slice_sentinel,

      /// `expr.*`.
      ///
      /// The `data` field is a `.node` to expr.
      ///
      /// The `main_token` field is the `*` token.
      deref,

      /// `lhs[rhs]`.
      ///
      /// The `main_token` field is the `[` token.
      array_access,

      /// `lhs{rhs}`.
      ///
      /// The `main_token` field is the `{` token.
      array_init_one,

      /// Same as `array_init_one` except there is known to be a trailing
      /// comma before the final rbrace.
      array_init_one_comma,

      /// `.{a}`,
      /// `.{a, b}`.
      ///
      /// The `data` field is a `.opt_node_and_opt_node`:
      ///   1. a `Node.OptionalIndex` to the first element. Never `.none`
      ///   2. a `Node.OptionalIndex` to the second element, if any.
      ///
      /// The `main_token` field is the `{` token.
      array_init_dot_two,

      /// Same as `array_init_dot_two` except there is known to be a trailing
      /// comma before the final rbrace.
      array_init_dot_two_comma,

      /// `.{a, b, c}`.
      ///
      /// The `data` field is a `.extra_range` that stores a `Node.Index` for
      /// each element.
      ///
      /// The `main_token` field is the `{` token.
      array_init_dot,

      /// Same as `array_init_dot` except there is known to be a trailing
      /// comma before the final rbrace.
      array_init_dot_comma,

      /// `a{b, c}`.
      ///
      /// The `data` field is a `.node_and_extra`:
      ///   1. a `Node.Index` to the type expression.
      ///   2. a `ExtraIndex` to a `SubRange` that stores a `Node.Index` for
      ///      each element.
      ///
      /// The `main_token` field is the `{` token.
      array_init,

      /// Same as `array_init` except there is known to be a trailing comma
      /// before the final rbrace.
      array_init_comma,

      /// `a{.x = b}`, `a{}`.
      ///
      /// The `data` field is a `.node_and_opt_node`:
      ///   1. a `Node.Index` to the type expression.
      ///   2. a `Node.OptionalIndex` to the first field initialization, if any.
      ///
      /// The `main_token` field is the `{` token.
      ///
      /// The field name is determined by looking at the tokens preceding the
      /// field initialization.
      struct_init_one,

      /// Same as `struct_init_one` except there is known to be a trailing comma
      /// before the final rbrace.
      struct_init_one_comma,

      /// `.{.x = a, .y = b}`.
      ///
      /// The `data` field is a `.opt_node_and_opt_node`:
      ///   1. a `Node.OptionalIndex` to the first field initialization. Never `.none`
      ///   2. a `Node.OptionalIndex` to the second field initialization, if any.
      ///
      /// The `main_token` field is the '{' token.
      ///
      /// The field name is determined by looking at the tokens preceding the
      /// field initialization.
      struct_init_dot_two,

      /// Same as `struct_init_dot_two` except there is known to be a trailing
      /// comma before the final rbrace.
      struct_init_dot_two_comma,

      /// `.{.x = a, .y = b, .z = c}`.
      ///
      /// The `data` field is a `.extra_range` that stores a `Node.Index` for
      /// each field initialization.
      ///
      /// The `main_token` field is the `{` token.
      ///
      /// The field name is determined by looking at the tokens preceding the
      /// field initialization.
      struct_init_dot,

      /// Same as `struct_init_dot` except there is known to be a trailing
      /// comma before the final rbrace.
      struct_init_dot_comma,

      /// `a{.x = b, .y = c}`.
      ///
      /// The `data` field is a `.node_and_extra`:
      ///   1. a `Node.Index` to the type expression.
      ///   2. a `ExtraIndex` to a `SubRange` that stores a `Node.Index` for
      ///      each field initialization.
      ///
      /// The `main_token` field is the `{` token.
      ///
      /// The field name is determined by looking at the tokens preceding the
      /// field initialization.
      struct_init,

      /// Same as `struct_init` except there is known to be a trailing comma
      /// before the final rbrace.
      struct_init_comma,

      /// `a(b)`, `a()`.
      ///
      /// The `data` field is a `.node_and_opt_node`:
      ///   1. a `Node.Index` to the function expression.
      ///   2. a `Node.OptionalIndex` to the first argument, if any.
      ///
      /// The `main_token` field is the `(` token.
      call_one,

      /// Same as `call_one` except there is known to be a trailing comma
      /// before the final rparen.
      call_one_comma,

      /// `a(b, c, d)`.
      ///
      /// The `data` field is a `.node_and_extra`:
      ///   1. a `Node.Index` to the function expression.
      ///   2. a `ExtraIndex` to a `SubRange` that stores a `Node.Index` for
      ///      each argument.
      ///
      /// The `main_token` field is the `(` token.
      call,

      /// Same as `call` except there is known to be a trailing comma before
      /// the final rparen.
      call_comma,

      /// Same as `switch` except there is known to be a trailing comma before
      /// the final rbrace.
      switch_comma,

      /// `a => b`,
      /// `else => b`.
      ///
      /// The `data` field is a `.opt_node_and_node`:
      ///   1. a `Node.OptionalIndex` where `.none` means `else`.
      ///   2. a `Node.Index` to the target expression.
      ///
      /// The `main_token` field is the `=>` token.
      switch_case_one,

      /// Same as `switch_case_one` but the case is inline.
      switch_case_inline_one,

      /// `a, b, c => d`.
      ///
      /// The `data` field is a `.extra_and_node`:
      ///   1. a `ExtraIndex` to a `SubRange` that stores a `Node.Index` for
      ///      each switch item.
      ///   2. a `Node.Index` to the target expression.
      ///
      /// The `main_token` field is the `=>` token.
      switch_case,

      /// Same as `switch_case` but the case is inline.
      switch_case_inline,

      /// `lhs...rhs`.
      ///
      /// The `main_token` field is the `...` token.
      switch_range,

      /// `while (a) b`,
      /// `while (a) |x| b`.
      while_simple,

      /// `while (a) : (b) c`,
      /// `while (a) |x| : (b) c`.
      while_cont,

      /// `for (a) b`.
      for_simple,

      /// `lhs..rhs`, `lhs..`.
      for_range,

      /// `if (a) b`.
      /// `if (b) |x| b`.
      if_simple,

      /// `fn (a: type_expr) return_type`.
      ///
      /// The `data` field is a `.opt_node_and_opt_node`:
      ///   1. a `Node.OptionalIndex` to the first parameter type expression, if any.
      ///   2. a `Node.OptionalIndex` to the return type expression. Can't be
      ///      `.none` unless a parsing error occured.
      ///
      /// The `main_token` field is the `fn` token.
      ///
      /// `anytype` and `...` parameters are omitted from the AST tree.
      /// Extern function declarations use this tag.
      fn_proto_simple,

      /// `fn (a: b, c: d) return_type`.
      ///
      /// The `data` field is a `.extra_and_opt_node`:
      ///   1. a `ExtraIndex` to a `SubRange` that stores a `Node.Index` for
      ///      each parameter type expression.
      ///   2. a `Node.OptionalIndex` to the return type expression. Can't be
      ///      `.none` unless a parsing error occured.
      ///
      /// The `main_token` field is the `fn` token.
      ///
      /// `anytype` and `...` parameters are omitted from the AST tree.
      /// Extern function declarations use this tag.
      fn_proto_multi,

      /// `fn (a: b) addrspace(e) linksection(f) callconv(g) return_type`.
      /// zero or one parameters.
      ///
      /// The `data` field is a `.extra_and_opt_node`:
      ///   1. a `Node.ExtraIndex` to `FnProtoOne`.
      ///   2. a `Node.OptionalIndex` to the return type expression. Can't be
      ///      `.none` unless a parsing error occured.
      ///
      /// The `main_token` field is the `fn` token.
      ///
      /// `anytype` and `...` parameters are omitted from the AST tree.
      /// Extern function declarations use this tag.
      fn_proto_one,

      /// `fn (a: b, c: d) addrspace(e) linksection(f) callconv(g) return_type`.
      ///
      /// The `data` field is a `.extra_and_opt_node`:
      ///   1. a `Node.ExtraIndex` to `FnProto`.
      ///   2. a `Node.OptionalIndex` to the return type expression. Can't be
      ///      `.none` unless a parsing error occured.
      ///
      /// The `main_token` field is the `fn` token.
      ///
      /// `anytype` and `...` parameters are omitted from the AST tree.
      /// Extern function declarations use this tag.
      fn_proto,

      /// Extern function declarations use the fn_proto tags rather than this one.
      ///
      /// The `data` field is a `.node_and_node`:
      ///   1. a `Node.Index` to `fn_proto_*`.
      ///   2. a `Node.Index` to function body block.
      ///
      /// The `main_token` field is the `fn` token.
      fn_decl,

      /// `anyframe->return_type`.
      ///
      /// The `data` field is a `.token_and_node`:
      ///   1. a `TokenIndex` to the `->` token.
      ///   2. a `Node.Index` to the function frame return type expression.
      ///
      /// The `main_token` field is the `anyframe` token.
      anyframe_type,

      /// The `data` field is unused.
      anyframe_literal,

      /// The `data` field is unused.
      char_literal,

      /// The `data` field is unused.
      number_literal,

      /// The `data` field is unused.
      unreachable_literal,

      /// The `data` field is unused.
      ///
      /// Most identifiers will not have explicit AST nodes, however for
      /// expressions which could be one of many different kinds of AST nodes,
      /// there will be an identifier AST node for it.
      identifier,

      /// `.foo`.
      ///
      /// The `data` field is unused.
      ///
      /// The `main_token` field is the identifier.
      enum_literal,

      /// The `data` field is unused.
      ///
      /// The `main_token` field is the string literal token.
      string_literal,

      /// The `data` field is a `.token_and_token`:
      ///   1. a `TokenIndex` to the first `.multiline_string_literal_line` token.
      ///   2. a `TokenIndex` to the last `.multiline_string_literal_line` token.
      ///
      /// The `main_token` field is the first token index (redundant with `data`).
      multiline_string_literal,

      /// `(expr)`.
      ///
      /// The `data` field is a `.node_and_token`:
      ///   1. a `Node.Index` to the sub-expression
      ///   2. a `TokenIndex` to the `)` token.
      ///
      /// The `main_token` field is the `(` token.
      grouped_expression,

      /// `@a(b, c)`.
      ///
      /// The `data` field is a `.opt_node_and_opt_node`:
      ///   1. a `Node.OptionalIndex` to the first argument, if any.
      ///   2. a `Node.OptionalIndex` to the second argument, if any.
      ///
      /// The `main_token` field is the builtin token.
      builtin_call_two,

      /// Same as `builtin_call_two` except there is known to be a trailing comma
      /// before the final rparen.
      builtin_call_two_comma,

      /// `@a(b, c, d)`.
      ///
      /// The `data` field is a `.extra_range` that stores a `Node.Index` for
      /// each argument.
      ///
      /// The `main_token` field is the builtin token.
      builtin_call,

      /// Same as `builtin_call` except there is known to be a trailing comma
      /// before the final rparen.
      builtin_call_comma,

      /// `error{a, b}`.
      ///
      /// The `data` field is a `.token_and_token`:
      ///   1. a `TokenIndex` to the `{` token.
      ///   2. a `TokenIndex` to the `}` token.
      ///
      /// The `main_token` field is the `error`.
      error_set_decl,

      /// `struct {}`, `union {}`, `opaque {}`, `enum {}`.
      ///
      /// The `data` field is a `.extra_range` that stores a `Node.Index` for
      /// each container member.
      ///
      /// The `main_token` field is the `struct`, `union`, `opaque` or `enum` token.
      container_decl,

      /// Same as `container_decl` except there is known to be a trailing
      /// comma before the final rbrace.
      container_decl_trailing,

      /// `struct {lhs, rhs}`, `union {lhs, rhs}`, `opaque {lhs, rhs}`, `enum {lhs, rhs}`.
      ///
      /// The `data` field is a `.opt_node_and_opt_node`:
      ///   1. a `Node.OptionalIndex` to the first container member, if any.
      ///   2. a `Node.OptionalIndex` to the second container member, if any.
      ///
      /// The `main_token` field is the `struct`, `union`, `opaque` or `enum` token.
      container_decl_two,

      /// Same as `container_decl_two` except there is known to be a trailing
      /// comma before the final rbrace.
      container_decl_two_trailing,

      /// `struct(arg)`, `union(arg)`, `enum(arg)`.
      ///
      /// The `data` field is a `.node_and_extra`:
      ///   1. a `Node.Index` to arg.
      ///   2. a `ExtraIndex` to a `SubRange` that stores a `Node.Index` for
      ///      each container member.
      ///
      /// The `main_token` field is the `struct`, `union` or `enum` token.
      container_decl_arg,

      /// Same as `container_decl_arg` except there is known to be a trailing
      /// comma before the final rbrace.
      container_decl_arg_trailing,

      /// `union(enum) {}`.
      ///
      /// The `data` field is a `.extra_range` that stores a `Node.Index` for
      /// each container member.
      ///
      /// The `main_token` field is the `union` token.
      ///
      /// A tagged union with explicitly provided enums will instead be
      /// represented by `container_decl_arg`.
      tagged_union,

      /// Same as `tagged_union` except there is known to be a trailing comma
      /// before the final rbrace.
      tagged_union_trailing,

      /// `union(enum) {lhs, rhs}`.
      ///
      /// The `data` field is a `.opt_node_and_opt_node`:
      ///   1. a `Node.OptionalIndex` to the first container member, if any.
      ///   2. a `Node.OptionalIndex` to the second container member, if any.
      ///
      /// The `main_token` field is the `union` token.
      ///
      /// A tagged union with explicitly provided enums will instead be
      /// represented by `container_decl_arg`.
      tagged_union_two,

      /// Same as `tagged_union_two` except there is known to be a trailing
      /// comma before the final rbrace.
      tagged_union_two_trailing,

      /// `union(enum(arg)) {}`.
      ///
      /// The `data` field is a `.node_and_extra`:
      ///   1. a `Node.Index` to arg.
      ///   2. a `ExtraIndex` to a `SubRange` that stores a `Node.Index` for
      ///      each container member.
      ///
      /// The `main_token` field is the `union` token.
      tagged_union_enum_tag,

      /// Same as `tagged_union_enum_tag` except there is known to be a
      /// trailing comma before the final rbrace.
      tagged_union_enum_tag_trailing,

      /// `a: lhs = rhs,`,
      /// `a: lhs,`.
      ///
      /// The `data` field is a `.node_and_opt_node`:
      ///   1. a `Node.Index` to the field type expression.
      ///   2. a `Node.OptionalIndex` to the default value expression, if any.
      ///
      /// The `main_token` field is the field name identifier.
      ///
      /// `lastToken()` does not include the possible trailing comma.
      container_field_init,

      /// `a: lhs align(rhs),`.
      ///
      /// The `data` field is a `.node_and_node`:
      ///   1. a `Node.Index` to the field type expression.
      ///   2. a `Node.Index` to the alignment expression.
      ///
      /// The `main_token` field is the field name identifier.
      ///
      /// `lastToken()` does not include the possible trailing comma.
      container_field_align,

      /// `a: lhs align(c) = d,`.
      ///
      /// The `data` field is a `.node_and_extra`:
      ///   1. a `Node.Index` to the field type expression.
      ///   2. a `ExtraIndex` to `ContainerField`.
      ///
      /// The `main_token` field is the field name identifier.
      ///
      /// `lastToken()` does not include the possible trailing comma.
      container_field,

      /// `{lhs rhs}`.
      ///
      /// The `data` field is a `.opt_node_and_opt_node`:
      ///   1. a `Node.OptionalIndex` to the first statement, if any.
      ///   2. a `Node.OptionalIndex` to the second statement, if any.
      ///
      /// The `main_token` field is the `{` token.
      block_two,

      /// Same as `block_two` except there is known to be a trailing
      /// comma before the final rbrace.
      block_two_semicolon,

      /// `{a b}`.
      ///
      /// The `data` field is a `.extra_range` that stores a `Node.Index` for
      /// each statement.
      ///
      /// The `main_token` field is the `{` token.
      block,

      /// Same as `block` except there is known to be a trailing comma before
      /// the final rbrace.
      block_semicolon,

      /// `asm(a)`.
      ///
      /// The `main_token` field is the `asm` token.
      asm_simple,

      /// `[a] "b" (c)`.
      /// `[a] "b" (-> lhs)`.
      ///
      /// The `data` field is a `.opt_node_and_token`:
      ///   1. a `Node.OptionalIndex` to lhs, if any.
      ///   2. a `TokenIndex` to the `)` token.
      ///
      /// The `main_token` field is `a`.
      asm_output,

      /// `[a] "b" (lhs)`.
      ///
      /// The `data` field is a `.node_and_token`:
      ///   1. a `Node.Index` to lhs.
      ///   2. a `TokenIndex` to the `)` token.
      ///
      /// The `main_token` field is `a`.
      asm_input,

      /// `error.a`.
      ///
      /// The `data` field is unused.
      ///
      /// The `main_token` field is `error` token.
      error_value,

      /// `lhs!rhs`.
      ///
      /// The `main_token` field is the `!` token.
      error_union,

      /// Call `std.zig.Ast.Node.Tag.isContainerField(tag: Tag)`. The result type is `bool`.
      pub fn isContainerField(tag: Tag) bool { unreachable; }
    };

    /// The `std.zig.Ast.Node.Data` union in `std.zig.Ast.Node`.
    pub const Data = union {

      /// Use `.node` when a `std.zig.Ast.Node.Data` value is expected.
      node,

      /// Use `.opt_node` when a `std.zig.Ast.Node.Data` value is expected.
      opt_node,

      /// Use `.token` when a `std.zig.Ast.Node.Data` value is expected.
      token,

      /// Use `.node_and_node` when a `std.zig.Ast.Node.Data` value is expected.
      node_and_node,

      /// Use `.opt_node_and_opt_node` when a `std.zig.Ast.Node.Data` value is expected.
      opt_node_and_opt_node,

      /// Use `.node_and_opt_node` when a `std.zig.Ast.Node.Data` value is expected.
      node_and_opt_node,

      /// Use `.opt_node_and_node` when a `std.zig.Ast.Node.Data` value is expected.
      opt_node_and_node,

      /// Use `.node_and_extra` when a `std.zig.Ast.Node.Data` value is expected.
      node_and_extra,

      /// Use `.extra_and_node` when a `std.zig.Ast.Node.Data` value is expected.
      extra_and_node,

      /// Use `.extra_and_opt_node` when a `std.zig.Ast.Node.Data` value is expected.
      extra_and_opt_node,

      /// Use `.node_and_token` when a `std.zig.Ast.Node.Data` value is expected.
      node_and_token,

      /// Use `.token_and_node` when a `std.zig.Ast.Node.Data` value is expected.
      token_and_node,

      /// Use `.token_and_token` when a `std.zig.Ast.Node.Data` value is expected.
      token_and_token,

      /// Use `.opt_node_and_token` when a `std.zig.Ast.Node.Data` value is expected.
      opt_node_and_token,

      /// Use `.opt_token_and_node` when a `std.zig.Ast.Node.Data` value is expected.
      opt_token_and_node,

      /// Use `.opt_token_and_opt_node` when a `std.zig.Ast.Node.Data` value is expected.
      opt_token_and_opt_node,

      /// Use `.opt_token_and_opt_token` when a `std.zig.Ast.Node.Data` value is expected.
      opt_token_and_opt_token,

      /// Use `.extra_range` when a `std.zig.Ast.Node.Data` value is expected.
      extra_range,
    };

    /// The `std.zig.Ast.Node.LocalVarDecl` struct in `std.zig.Ast.Node`.
    pub const LocalVarDecl = struct {

      /// Field of `std.zig.Ast.Node.LocalVarDecl` with type `Index`.
      type_node: Index,

      /// Field of `std.zig.Ast.Node.LocalVarDecl` with type `Index`.
      align_node: Index,
    };

    /// The `std.zig.Ast.Node.ArrayTypeSentinel` struct in `std.zig.Ast.Node`.
    pub const ArrayTypeSentinel = struct {

      /// Field of `std.zig.Ast.Node.ArrayTypeSentinel` with type `Index`.
      sentinel: Index,

      /// Field of `std.zig.Ast.Node.ArrayTypeSentinel` with type `Index`.
      elem_type: Index,
    };

    /// The `std.zig.Ast.Node.PtrType` struct in `std.zig.Ast.Node`.
    pub const PtrType = struct {

      /// Field of `std.zig.Ast.Node.PtrType` with type `OptionalIndex`.
      sentinel: OptionalIndex,

      /// Field of `std.zig.Ast.Node.PtrType` with type `OptionalIndex`.
      align_node: OptionalIndex,

      /// Field of `std.zig.Ast.Node.PtrType` with type `OptionalIndex`.
      addrspace_node: OptionalIndex,
    };

    /// The `std.zig.Ast.Node.PtrTypeBitRange` struct in `std.zig.Ast.Node`.
    pub const PtrTypeBitRange = struct {

      /// Field of `std.zig.Ast.Node.PtrTypeBitRange` with type `OptionalIndex`.
      sentinel: OptionalIndex,

      /// Field of `std.zig.Ast.Node.PtrTypeBitRange` with type `Index`.
      align_node: Index,

      /// Field of `std.zig.Ast.Node.PtrTypeBitRange` with type `OptionalIndex`.
      addrspace_node: OptionalIndex,

      /// Field of `std.zig.Ast.Node.PtrTypeBitRange` with type `Index`.
      bit_range_start: Index,

      /// Field of `std.zig.Ast.Node.PtrTypeBitRange` with type `Index`.
      bit_range_end: Index,
    };

    /// The `std.zig.Ast.Node.SubRange` struct in `std.zig.Ast.Node`.
    pub const SubRange = struct {

      /// Index into extra_data.
      start: ExtraIndex,

      /// Index into extra_data.
      end: ExtraIndex,
    };

    /// The `std.zig.Ast.Node.If` struct in `std.zig.Ast.Node`.
    pub const If = struct {

      /// Field of `std.zig.Ast.Node.If` with type `Index`.
      then_expr: Index,

      /// Field of `std.zig.Ast.Node.If` with type `Index`.
      else_expr: Index,
    };

    /// The `std.zig.Ast.Node.ContainerField` struct in `std.zig.Ast.Node`.
    pub const ContainerField = struct {

      /// Field of `std.zig.Ast.Node.ContainerField` with type `Index`.
      align_expr: Index,

      /// Field of `std.zig.Ast.Node.ContainerField` with type `Index`.
      value_expr: Index,
    };

    /// The `std.zig.Ast.Node.GlobalVarDecl` struct in `std.zig.Ast.Node`.
    pub const GlobalVarDecl = struct {

      /// Populated if there is an explicit type ascription.
      type_node: OptionalIndex,

      /// Populated if align(A) is present.
      align_node: OptionalIndex,

      /// Populated if addrspace(A) is present.
      addrspace_node: OptionalIndex,

      /// Populated if linksection(A) is present.
      section_node: OptionalIndex,
    };

    /// The `std.zig.Ast.Node.Slice` struct in `std.zig.Ast.Node`.
    pub const Slice = struct {

      /// Field of `std.zig.Ast.Node.Slice` with type `Index`.
      start: Index,

      /// Field of `std.zig.Ast.Node.Slice` with type `Index`.
      end: Index,
    };

    /// The `std.zig.Ast.Node.SliceSentinel` struct in `std.zig.Ast.Node`.
    pub const SliceSentinel = struct {

      /// Field of `std.zig.Ast.Node.SliceSentinel` with type `Index`.
      start: Index,

      /// May be .none if the slice is "open"
      end: OptionalIndex,

      /// Field of `std.zig.Ast.Node.SliceSentinel` with type `Index`.
      sentinel: Index,
    };

    /// The `std.zig.Ast.Node.While` struct in `std.zig.Ast.Node`.
    pub const While = struct {

      /// Field of `std.zig.Ast.Node.While` with type `OptionalIndex`.
      cont_expr: OptionalIndex,

      /// Field of `std.zig.Ast.Node.While` with type `Index`.
      then_expr: Index,

      /// Field of `std.zig.Ast.Node.While` with type `Index`.
      else_expr: Index,
    };

    /// The `std.zig.Ast.Node.WhileCont` struct in `std.zig.Ast.Node`.
    pub const WhileCont = struct {

      /// Field of `std.zig.Ast.Node.WhileCont` with type `Index`.
      cont_expr: Index,

      /// Field of `std.zig.Ast.Node.WhileCont` with type `Index`.
      then_expr: Index,
    };

    /// The `std.zig.Ast.Node.For` struct in `std.zig.Ast.Node`.
    pub const For = struct {

      /// Field of `std.zig.Ast.Node.For` with type `u31`.
      inputs: u31,

      /// Field of `std.zig.Ast.Node.For` with type `bool`.
      has_else: bool,
    };

    /// The `std.zig.Ast.Node.FnProtoOne` struct in `std.zig.Ast.Node`.
    pub const FnProtoOne = struct {

      /// Populated if there is exactly 1 parameter. Otherwise there are 0 parameters.
      param: OptionalIndex,

      /// Populated if align(A) is present.
      align_expr: OptionalIndex,

      /// Populated if addrspace(A) is present.
      addrspace_expr: OptionalIndex,

      /// Populated if linksection(A) is present.
      section_expr: OptionalIndex,

      /// Populated if callconv(A) is present.
      callconv_expr: OptionalIndex,
    };

    /// The `std.zig.Ast.Node.FnProto` struct in `std.zig.Ast.Node`.
    pub const FnProto = struct {

      /// Field of `std.zig.Ast.Node.FnProto` with type `ExtraIndex`.
      params_start: ExtraIndex,

      /// Field of `std.zig.Ast.Node.FnProto` with type `ExtraIndex`.
      params_end: ExtraIndex,

      /// Populated if align(A) is present.
      align_expr: OptionalIndex,

      /// Populated if addrspace(A) is present.
      addrspace_expr: OptionalIndex,

      /// Populated if linksection(A) is present.
      section_expr: OptionalIndex,

      /// Populated if callconv(A) is present.
      callconv_expr: OptionalIndex,
    };

    /// The `std.zig.Ast.Node.Asm` struct in `std.zig.Ast.Node`.
    pub const Asm = struct {

      /// Field of `std.zig.Ast.Node.Asm` with type `ExtraIndex`.
      items_start: ExtraIndex,

      /// Field of `std.zig.Ast.Node.Asm` with type `ExtraIndex`.
      items_end: ExtraIndex,

      /// Field of `std.zig.Ast.Node.Asm` with type `OptionalIndex`.
      clobbers: OptionalIndex,

      /// Needed to make lastToken() work.
      rparen: TokenIndex,
    };
  };

  /// Call `std.zig.Ast.nodeToSpan(tree: *const Ast, node: Ast.Node.Index)`. The result type is `Span`.
  pub fn nodeToSpan(tree: *const Ast, node: Ast.Node.Index) Span { unreachable; }

  /// Call `std.zig.Ast.tokenToSpan(tree: *const Ast, token: Ast.TokenIndex)`. The result type is `Span`.
  pub fn tokenToSpan(tree: *const Ast, token: Ast.TokenIndex) Span { unreachable; }

  /// Call `std.zig.Ast.tokensToSpan(tree: *const Ast, start: Ast.TokenIndex, end: Ast.TokenIndex, main: Ast.TokenIndex)`. The result type is `Span`.
  pub fn tokensToSpan(tree: *const Ast, start: Ast.TokenIndex, end: Ast.TokenIndex, main: Ast.TokenIndex) Span { unreachable; }
};
