/// See the Using COM Automation objects topic.
function CreateOleObject(const ClassName: String): IDispatch;

/// See the Using COM Automation objects topic.
function GetActiveOleObject(const ClassName: String): IDispatch;

/// Use IDispatchInvoke to access a COM Automation property or method whose name is a reserved word.
function IDispatchInvoke(Self: IDispatch; PropertySet: Boolean; const Name: String; Par: array of Variant): Variant;

/// See the Using COM Automation objects topic.
function CreateComObject(const ClassID: TGUID): IUnknown;

/// StringToGUID converts the string representation of a GUID into a 'real' GUID. An exception will be raised upon failure.
function StringToGUID(const S: String): TGUID;

/// Use OleCheck to wrap any IUnknown based COM methods you call, so that if that method fails, an exception will be raised. OleCheck is called automatically when the method declaration specifies the safecall calling convention.
procedure OleCheck(Result: HResult);

/// See the Using COM Automation objects topic.
procedure CoFreeUnusedLibraries();
