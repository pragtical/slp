return {
  ["operators"] = { "." },
  ["include"] = { "Lua" },
  ["version"] = 1,
  ["language"] = "Fennel",
  ["files"] = { "%.fnl$" },
  ["words"] = {
    ["keyword"] = "# % * + - -> ->> -?> -?>> . .. / // : < <= = > >= ?. ^ _G ~= λ",
    ["literal"] = "false nil true",
    ["type"] = "accumulate and arg assert band bit32 bit32.arshift bit32.band bit32.bnot bit32.bor bit32.btest bit32.bxor bit32.extract bit32.lrotate bit32.lshift bit32.replace bit32.rrotate bit32.rshift bnot bor bxor collect collectgarbage comment coroutine coroutine.create coroutine.resume coroutine.running coroutine.status coroutine.wrap coroutine.yield debug debug.debug debug.gethook debug.getinfo debug.getlocal debug.getmetatable debug.getregistry debug.getupvalue debug.getuservalue debug.sethook debug.setlocal debug.setmetatable debug.setupvalue debug.setuservalue debug.traceback debug.upvalueid debug.upvaluejoin do dofile doto each error eval-compiler fcollect fn for getmetatable global hashfn icollect if import-macros include io io.close io.flush io.input io.lines io.open io.output io.popen io.read io.tmpfile io.type io.write ipairs lambda length let load loadfile loadstring local lshift lua macro macrodebug macros match match-try math math.abs math.acos math.asin math.atan math.atan2 math.ceil math.cos math.cosh math.deg math.exp math.floor math.fmod math.frexp math.ldexp math.log math.log10 math.max math.min math.modf math.pow math.rad math.random math.randomseed math.sin math.sinh math.sqrt math.tan math.tanh module next not not= or os os.clock os.date os.difftime os.execute os.exit os.getenv os.remove os.rename os.setlocale os.time os.tmpname package package.loadlib package.searchpath package.seeall pairs partial pcall pick-args pick-values print quote rawequal rawget rawlen rawset require require-macros rshift select set set-forcibly! setmetatable string string.byte string.char string.dump string.find string.format string.gmatch string.gsub string.len string.lower string.match string.rep string.reverse string.sub string.upper table table.concat table.insert table.maxn table.pack table.remove table.sort table.unpack tonumber tostring tset type unpack values var when while with-open xpcall",
  },
}
