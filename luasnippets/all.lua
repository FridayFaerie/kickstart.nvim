-- https://github.com/jskherman/dotfiles/blob/f9baad3312f1ad3f0f294420a47dadbce73693f0/nvim/LuaSnip/typst.lua

local ls = require 'luasnip'
local s = ls.snippet
local sn = ls.snippet_node
local isn = ls.indent_snippet_node
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node
local c = ls.choice_node
local d = ls.dynamic_node
local r = ls.restore_node
local events = require 'luasnip.util.events'
local ai = require 'luasnip.nodes.absolute_indexer'
local extras = require 'luasnip.extras'
local l = extras.lambda
local rep = extras.rep
local p = extras.partial
local m = extras.match
local n = extras.nonempty
local dl = extras.dynamic_lambda
local fmt = require('luasnip.extras.fmt').fmt
local fmta = require('luasnip.extras.fmt').fmta
local conds = require 'luasnip.extras.expand_conditions'
local line_begin = require('luasnip.extras.expand_conditions').line_begin
local postfix = require('luasnip.extras.postfix').postfix
local types = require 'luasnip.util.types'
local parse = require('luasnip.util.parser').parse_snippet
local ms = ls.multi_snippet
local k = require('luasnip.nodes.key_indexer').new_key
local extdec = ls.extend_decorator

-- Summary: When `LS_SELECT_RAW` is populated with a visual selection, this function
-- returns an insert node whose initial text is set to the visual selection.
-- When `LS_SELECT_RAW` is empty, the function simply returns an empty insert node.
local get_visual = function(args, parent)
  if #parent.snippet.env.LS_SELECT_RAW > 0 then
    return sn(nil, i(1, parent.snippet.env.LS_SELECT_RAW))
  else -- If LS_SELECT_RAW is empty, return a blank insert node
    return sn(nil, i(1))
  end
end

-- ----------------------------------------------------------------------------

-- Typst detection functions
local function in_markup()
  return vim.api.nvim_eval 'typst#in_markup()' == 1
end

local function in_math()
  return vim.api.nvim_eval 'typst#in_math()' == 1
end

local function in_code()
  return vim.api.nvim_eval 'typst#in_code()' == 1
end

local function in_comment()
  return vim.api.nvim_eval 'typst#in_comment()' == 1
end

-- Function that returns either a space or an empty string based on the input.
local function space_conditional(args)
  -- args[1] will be the text from the first node
  local next_char = args[1]
  if next_char and not string.match(next_char, '[,%.%?%- ]') then
    return ' '
  else
    return ''
  end
end

-- ----------------------------------------------------------------------------

-- Use LuaSnip's extend decorator to set opts = { condition = in_math, show_condition = in_math }
extdec.register(s, { arg_indx = 3 })
extdec.register(postfix, { arg_indx = 3 })
local sm = extdec.apply(s, { condition = in_math, show_condition = in_math })
local sb = extdec.apply(s, { condition = line_begin })

local postfixm = extdec.apply(postfix, { condition = in_math, show_condition = in_math })

-- ----------------------------------------------------------------------------

return {
  -- quick test

  s({ trig = 'quicktest', snippetType = 'snippet', desc = 'A hellow world snippet', wordTrig = true }, { t "Just a hint of what's to come!" }),
}
