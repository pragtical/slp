/// Returns a variant with a value of Null .
function Null(): Variant;

/// Returns a variant with no value assigned.
function Unassigned(): Variant;

/// Returns True if the specified variant is unassigned.
function VarIsEmpty(const V: Variant): Boolean;

/// Returns True if the specified variant's value is undefined.
function VarIsClear(const V: Variant): Boolean;

/// Returns True if the specified variant has a value of Null assigned.
function VarIsNull(const V: Variant): Boolean;

/// Returns the type code of the specified variant. The lower twelve bits of a variant type code (the bits defined by the varTypeMask bit mask) define the type of the variant. The varArray bit is set if the variant is an array of the given type. The varByRef bit is set if the variant is a reference to a value of the given type as opposed to an actual value. The following variant type code constants are defined: const varEmpty = $0000 ; varNull = $0001 ; varSmallInt = $0002 ; varInteger = $0003 ; varSingle = $0004 ; varDouble = $0005 ; varCurrency = $0006 ; varDate = $0007 ; varOleStr = $0008 ; varDispatch = $0009 ; varError = $000A ; varBoolean = $000B ; varVariant = $000C ; varUnknown = $000D ; varByte = $0011 ; varWord = $0012 ; varLongWord = $0013 ; varInt64 = $0014 ; varStrArg = $0048 ; varString = $0100 ; varAny = $0101 ; varUString = $0102 ; varTypeMask = $0FFF ; varArray = $2000 ; varByRef = $4000 ;
function VarType(const V: Variant): TVarType;

/// Returns the specified element of the specified variant array.
function VarArrayGet(var S: Variant; I: Integer): Variant;

/// Sets the specified element of the specified variant array.
procedure VarArraySet(C: Variant; I: Integer; var S: Variant);
