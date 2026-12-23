using REPL.TerminalMenus

"""
Configure behavior for selection menus via keyword arguments:
"""
Config(; scroll_wrap=false, ctrl_c_interrupt=true, charset=:ascii, cursor::Char, up_arrow::Char, down_arrow::Char)::Any

"""
Configure behavior for a multiple-selection menu via keyword arguments:
"""
MultiSelectConfig(; charset=:ascii, checked::String, unchecked::String, kwargs...)::Any

"""
Keyword-only function to configure global menu parameters
"""
config( <see arguments> )::Any

"""
Display the menu and enter interactive mode. cursor indicates the item number used for the initial cursor position. cursor can be either an Int or a RefValue{Int}. The latter is useful for observation and control of the cursor position from the outside.
"""
request(m::AbstractMenu; cursor=1)::Any

"""
Defines what happens when a user presses the Enter key while the menu is open. If true is returned, request() will exit. cursor indexes the position of the selection.
"""
pick(m::AbstractMenu, cursor::Int)::Any

"""
Define what happens when a user cancels ('q' or ctrl-c) a menu. request() will always exit after calling this function.
"""
cancel(m::AbstractMenu)::Any

"""
Write the option at index idx to buf. iscursor, if true, indicates that this item is at the current cursor position (the one that will be selected by hitting "Enter").
"""
writeline(buf::IO, m::AbstractMenu, idx::Int, iscursor::Bool)::Any

"""
Return a list of strings to be displayed as options in the current page.
"""
options(m::AbstractMenu)::Any

"""
Return the number of options in menu m. Defaults to length(options(m)).
"""
numoptions(m::AbstractMenu)::Int

"""
Return information about the user-selected option. By default it returns m.selected.
"""
selected(m::AbstractMenu)::Any

"""
Return a header string to be printed above the menu. Defaults to "".
"""
header(m::AbstractMenu)::String

"""
Handle any non-standard keypress event. If true is returned, TerminalMenus.request will exit. Defaults to false.
"""
keypress(m::AbstractMenu, i::UInt32)::Bool
