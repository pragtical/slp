-- Track mutually exclusive assignments without evaluating conditions.
-- Branch frames are shared by the live buffer's tags, never by the database.
local Flow = {}

function Flow.step(s, t)
  local spec = s.rules.branches
  local action = t.role ~= "literal" and spec[t.text]
  local arm = s.branch
  if spec.indent then
    while
      arm
      and (
        t.col < arm.group.col
        or t.col == arm.group.col and action ~= "next" and action ~= "else"
      )
    do
      arm.group.stop = t.line
      arm = arm.group.parent
    end
  end
  if action == "open" then
    arm = { group = { parent = arm, col = t.col, count = 1 } }
  elseif arm and (action == "next" or action == "else") then
    local group = arm.group
    arm.stop = t.line
    group.count, group.complete = group.count + 1, action == "else"
    arm = { group = group }
  elseif arm and action == "close" then
    arm.group.stop = t.line
    arm = arm.group.parent
  end
  s.branch = arm
end

local function newer(a, b)
  if a.line ~= b.line then return a.line > b.line end
  return (a.col or 1) > (b.col or 1)
end

-- Walk writes backwards. Within an arm only its last write can reach the
-- caret. A complete group replaces earlier values only if every arm wrote.
function Flow.reaching(tags, line, col)
  local ordered, result = {}, {}
  for _, tag in ipairs(tags) do
    if tag.line < line or tag.line == line and (tag.col or 1) <= col then
      ordered[#ordered + 1] = tag
    end
  end
  table.sort(ordered, newer)
  local covered = {}
  for _, tag in ipairs(ordered) do
    local arm = tag.branch
    local visible = true
    while arm do
      local group = arm.group
      if
        covered[arm]
        or arm.stop
          and line >= arm.stop
          and (not group.stop or line < group.stop)
      then
        visible = false
        break
      end
      arm = group.parent
    end
    if visible then
      result[#result + 1] = tag
      arm = tag.branch
      while arm do
        local group = arm.group
        covered[arm] = true
        if group.stop and line >= group.stop then
          covered[group] = (covered[group] or 0) + 1
          if not group.complete or covered[group] < group.count then break end
        end
        arm = group.parent
      end
      if not arm then break end
    end
  end
  return result
end

return Flow
