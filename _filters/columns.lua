--[[
columns.lua : shorthand for two (or more) column slides

Instead of nesting ::: columns / ::: {.column width=...} by hand, write:

  ## Slide title {.cols}            <- whole slide in columns (50/50)
  left side ...

  |||

  right side ...

  ## Slide title {.cols widths="60,40"}   <- custom widths (any number of columns)

Or put columns on PART of a slide with a single div:

  ::: {.cols widths="55,45"}
  left side ...

  |||

  right side ...
  :::

Each `|||` (alone on its own line, blank lines around it) starts the next
column. The filter builds the usual Quarto  ::: columns / ::: {.column}
structure, so slides, HTML and Word render exactly as the hand-coded version.
]]

local SPLIT = "|||"

local function is_split(block)
  return block.t == "Para" and pandoc.utils.stringify(block) == SPLIT
end

local function parse_widths(attr, n)
  local widths = {}
  local spec = attr and attr.attributes["widths"]
  if spec then
    for w in spec:gmatch("[%d%.]+") do
      widths[#widths + 1] = w .. "%"
    end
  end
  -- fill missing widths with an equal share
  for i = #widths + 1, n do
    widths[i] = string.format("%g%%", math.floor(100 / n))
  end
  return widths
end

-- blocks -> columns div, splitting at |||
local function build_columns(blocks, attr)
  local groups = { pandoc.List() }
  for _, b in ipairs(blocks) do
    if is_split(b) then
      groups[#groups + 1] = pandoc.List()
    else
      groups[#groups]:insert(b)
    end
  end
  if #groups < 2 then return nil end  -- no ||| : leave content alone

  local widths = parse_widths(attr, #groups)
  local cols = pandoc.List()
  for i, g in ipairs(groups) do
    cols:insert(pandoc.Div(g, pandoc.Attr("", { "column" }, { width = widths[i] })))
  end
  return pandoc.Div(cols, pandoc.Attr("", { "columns" }))
end

local function remove_class(attr)
  attr.classes = attr.classes:filter(function(c) return c ~= "cols" end)
  attr.attributes["widths"] = nil
end

-- ::: {.cols} ... ::: form
local function Div(div)
  if not div.classes:includes("cols") then return nil end
  local out = build_columns(div.content, div.attr)
  if not out then return nil end
  -- keep any other classes/attributes the author put on the div
  remove_class(div.attr)
  if #div.attr.classes > 0 or div.attr.identifier ~= "" then
    return pandoc.Div({ out }, div.attr)
  end
  return out
end

-- ## Title {.cols} form: everything up to the next heading of the same
-- or higher level (or a --- slide break) becomes the columns.
local function Blocks(blocks)
  local result = pandoc.List()
  local i = 1
  while i <= #blocks do
    local b = blocks[i]
    if b.t == "Header" and b.classes:includes("cols") then
      local attr = b.attr:clone()
      remove_class(b.attr)
      result:insert(b)
      local body = pandoc.List()
      local j = i + 1
      while j <= #blocks do
        local nb = blocks[j]
        if (nb.t == "Header" and nb.level <= b.level) or nb.t == "HorizontalRule" then
          break
        end
        body:insert(nb)
        j = j + 1
      end
      local out = build_columns(body, attr)
      if out then result:insert(out) else result:extend(body) end
      i = j
    else
      result:insert(b)
      i = i + 1
    end
  end
  return result
end

return {
  { Div = Div },
  { Blocks = Blocks },
}
