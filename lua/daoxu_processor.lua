-- 倒序输入法 Lua 脚本
daoxu_processor = {}

-- 声母表
local shengmu_set = {
  zh = true, ch = true, sh = true, b = true, p = true, m = true, f = true,
  d = true, t = true, n = true, l = true, g = true, k = true, h = true,
  j = true, q = true, x = true, r = true, z = true, c = true, s = true,
  y = true, w = true
}

-- 韵母表
local yunmu_set = {
  a = true, o = true, e = true, i = true, u = true, v = true,
  ai = true, ei = true, ui = true, ao = true, ou = true, iu = true,
  ie = true, ve = true, er = true, an = true, en = true, ["in"] = true,
  un = true, vn = true, ang = true, eng = true, ing = true, ong = true,
  ia = true, iao = true, ian = true, iang = true, iong = true,
  uo = true, uai = true, uan = true, uang = true, ueng = true
}

local function parse_components(input_str, component_set)
  local components = {}
  local i = 1
  while i <= #input_str do
    local found = false
    for len = 4, 1, -1 do
      if i + len - 1 <= #input_str then
        local sub = input_str:sub(i, i + len - 1)
        if component_set[sub] then
          table.insert(components, sub)
          i = i + len
          found = true
          break
        end
      end
    end
    if not found then return nil end
  end
  return components
end

local function reverse_table(t)
  local reversed = {}
  for i = #t, 1, -1 do
    table.insert(reversed, t[i])
  end
  return reversed
end

-- 主处理函数
function daoxu_processor.func(key_event, env)
  local context = env.engine.context
  local keycode = key_event.keycode

  -- 空格键触发处理
  if key_event.keycode ~= 32 or context.input == "" then
    return 2 -- kNoop
  end

  local text = context.input
  if not text:find("'") then
    return 2 -- kNoop
  end

  local parts = {}
  for part in text:gmatch("([^']+)") do
    table.insert(parts, part)
  end

  if #parts ~= 2 then
    return 2 -- kNoop
  end

  local shengmu_list = parse_components(parts[1], shengmu_set)
  local yunmu_rev_list = parse_components(parts[2], yunmu_set)

  if not shengmu_list or not yunmu_rev_list
      or #shengmu_list ~= #yunmu_rev_list
      or #shengmu_list == 0 then
    return 2 -- kNoop
  end

  local yunmu_list = reverse_table(yunmu_rev_list)
  local pinyin_syllables = {}
  for i = 1, #shengmu_list do
    table.insert(pinyin_syllables, shengmu_list[i] .. yunmu_list[i])
  end

  local new_input = table.concat(pinyin_syllables, " ")

  context:clear()
  context:push_input(new_input)

  return 1 -- kAccepted
end
