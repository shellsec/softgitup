--[[
headinfo-begin
ScriptName=FormatCpp
Desc=格式化 C/C++ 代码缩进（K&R / Allman，2/4 空格或 Tab）
Author=ndd
Version=1.0
Comment=按大括号层级重排每行行首缩进；Allman 模式会把行尾独占的左大括号拆到下一行。不会改动字符串和注释里的内容。
comboxPara1=4空格(K&R),Tab(K&R),4空格(Allman),Tab(Allman)
comboxPara1Desc=【4 空格 + K&R】\n缩进：每级 4 个空格\n大括号：跟随语句行尾，独占一行的 { 会合并上来\n\nint main() {\n    if (x) {\n        foo();\n    } else {\n        bar();\n    }\n}\n\n适合：Windows / MFC / 多数 C++ 项目|【Tab + K&R】\n缩进：每级 1 个制表符 Tab（显示宽度由编辑器决定）\n大括号：跟随语句行尾，独占一行的 { 会合并上来\n\nint main() {\n<TAB>if (x) {\n<TAB><TAB>foo();\n<TAB>} else {\n<TAB><TAB>bar();\n<TAB>}\n}\n\n适合：Linux 内核 / 老式 Qt 源码|【4 空格 + Allman】\n缩进：每级 4 个空格\n大括号：独占一行\n\nint main()\n{\n    if (x)\n    {\n        foo();\n    }\n    else\n    {\n        bar();\n    }\n}\n\n适合：Microsoft 风格 / 强调代码块边界|【Tab + Allman】\n缩进：每级 1 个制表符 Tab\n大括号：独占一行\n\nint main()\n{\n<TAB>if (x)\n<TAB>{\n<TAB><TAB>foo();\n<TAB>}\n}\n\n适合：Allman 风格 + Tab 缩进
headinfo-end
]]

-- ============================================================
-- 选项（arg[1] = 下拉框 currentIndex，0 基）
--   0: 4 空格 + K&R（左括号跟随行尾）
--   1: Tab    + K&R
--   2: 4 空格 + Allman（左括号独占一行）
--   3: Tab    + Allman
-- ============================================================
local idx = tonumber(arg[1]) or 0

-- 0: 4空格+K&R   1: Tab+K&R   2: 4空格+Allman   3: Tab+Allman
local allman = (idx >= 2)
local useTab = (idx == 1 or idx == 3)
local width  = 4
local unit   = useTab and "\t" or string.rep(" ", width)

local ed = ndd.editor()
if ed == nil then
    print("没有打开的编辑器")
    return
end

local src = ed:get_text()
if src == nil or src == "" then
    print("文档为空")
    return
end

-- 保持原有换行符
local eol = "\n"
if string.find(src, "\r\n", 1, true) then
    eol = "\r\n"
end

-- ---------- 按行拆分（兼容 \r\n / \n） ----------
local lines = {}
local pos, len = 1, #src
while pos <= len do
    local s, e = string.find(src, "\n", pos, true)

    if not s then
        local tail = src:sub(pos)
        if tail:sub(-1) == "\r" then tail = tail:sub(1, -2) end
        lines[#lines + 1] = tail
        break
    end

    local line = src:sub(pos, s - 1)
    if line:sub(-1) == "\r" then line = line:sub(1, -2) end
    lines[#lines + 1] = line
    pos = e + 1
end

if #lines == 0 then
    lines[1] = ""
end

-- ---------- 词法扫描：返回"去掉字符串/注释"的干净行，用于统计 {} ----------
-- 状态跨行保留：块注释 /* */、原始字符串 R"delim(...)delim"
local st = { block = false, raw = false, rawEnd = nil }

local function scanLine(line)
    local out = {}
    local i, n = 1, #line

    while i <= n do
        if st.block then
            local e = string.find(line, "*/", i, true)
            if e then
                st.block = false
                i = e + 2
            else
                i = n + 1
            end
        elseif st.raw then
            local e = string.find(line, st.rawEnd, i, true)
            if e then
                st.raw = false
                i = e + #st.rawEnd
            else
                i = n + 1
            end
        else
            local c = line:sub(i, i)

            if c == "/" and line:sub(i + 1, i + 1) == "/" then
                -- 行注释，后面全部忽略
                break
            elseif c == "/" and line:sub(i + 1, i + 1) == "*" then
                st.block = true
                i = i + 2
            elseif c == '"' or c == "'" then
                -- 普通字符串/字符字面量
                local q = c
                i = i + 1
                while i <= n do
                    local ch = line:sub(i, i)
                    if ch == "\\" then
                        i = i + 2
                    elseif ch == q then
                        i = i + 1
                        break
                    else
                        i = i + 1
                    end
                end
            elseif c == "R" and line:sub(i + 1, i + 1) == '"'
                   and not line:sub(i - 1, i - 1):match("[%w_]") then
                -- C++11 原始字符串 R"delim( ... )delim"
                local s2 = string.find(line, "(", i + 2, true)
                if s2 then
                    st.rawEnd = ")" .. line:sub(i + 2, s2 - 1) .. '"'
                    st.raw = true
                    i = s2 + 1
                else
                    i = i + 1
                end
            else
                out[#out + 1] = c
                i = i + 1
            end
        end
    end

    return table.concat(out)
end

-- ---------- 逐行计算缩进 ----------
-- result[i] = { text = 去掉行首尾空白后的内容, level = 缩进层级 }
local result = {}
local level = 0
local inDefine = false   -- #define 反斜杠续行

for _, line in ipairs(lines) do
    local clean = scanLine(line)                                  -- 用于统计 {}，不能污染原文
    local body  = line:gsub("^%s+", ""):gsub("%s+$", "")          -- 输出去掉行首尾空白

    local isPre = (body:sub(1, 1) == "#") or inDefine
    inDefine = (body:match("\\$") ~= nil)

    if body == "" then
        result[#result + 1] = { text = "", level = 0 }
    elseif isPre then
        -- 预处理指令顶格
        result[#result + 1] = { text = body, level = 0 }
    else
        local first = body:sub(1, 1)

        -- 以 } 开头的行，本行缩进先退一级
        if first == "}" then
            level = level - 1
        end
        if level < 0 then level = 0 end

        -- case / default 标签：比 switch 的正常层级少一级
        local isCase = (body:match("^case[%s]") ~= nil) or (body:match("^default%s*:") ~= nil)
        local lv = level
        if isCase then
            lv = level - 1
            if lv < 0 then lv = 0 end
        end

        result[#result + 1] = { text = body, level = lv }

        -- 统计本行 {} 净增量（只统计 clean，避开字符串/注释）
        local opens, closes = 0, 0
        for k = 1, #clean do
            local ch = clean:sub(k, k)
            if ch == "{" then
                opens = opens + 1
            elseif ch == "}" then
                closes = closes + 1
            end
        end

        -- 开头的 } 已在上面退过一级，这里不重复计算
        if first == "}" then
            closes = closes - 1
        end

        level = level + opens - closes
        if level < 0 then level = 0 end
    end
end

-- ---------- Allman：把行尾独占的 { 拆到下一行 ----------
-- 只拆"语句块"的大括号：
--   拆：if (x) {  /  else {  /  do {  /  struct S {  /  namespace X {
--   不拆：= {  /  ({  /  , {  /  return {   （表达式里的初始化列表）
-- 另外 } else { 这类同行复合结构保持原样，避免破坏语义。
if allman then
    local out = {}

    for i = 1, #result do
        local r = result[i]
        local t = r.text

        local isBraceTail = (t ~= "" and t ~= "{" and t:sub(-1) == "{" and t:sub(1, 1) ~= "#")

        if isBraceTail then
            local head = t:sub(1, -2):gsub("%s+$", "")

            -- 优先级 1：} else { / } else if (...) { / } catch (...) { 拆成三行
            local compTail = head:match("^}%s*(else if%s*%b())$")
                          or head:match("^}%s*(else)$")
                          or head:match("^}%s*(catch%s*%b())$")

            if compTail then
                out[#out + 1] = { text = "}", level = r.level }
                out[#out + 1] = { text = compTail, level = r.level }
                out[#out + 1] = { text = "{", level = r.level }
            else
                local lastCh = head:sub(-1)

                -- { 前面必须是 ) 或标识符，才认为是语句块大括号
                local looksLikeBlock = (lastCh == ")") or (lastCh:match("[%w_>]") ~= nil)
                -- 排除 return { / ( { / , { / = { 这类表达式
                local isExprBrace = (head:match("return%s*$") ~= nil
                                     or head:match("[=,%(]%s*$") ~= nil)
                -- 其余 } 开头的复合结构保持原样
                local isCompound = (t:sub(1, 1) == "}")

                if head ~= "" and looksLikeBlock and not isExprBrace and not isCompound then
                    out[#out + 1] = { text = head, level = r.level }
                    out[#out + 1] = { text = "{", level = r.level }
                else
                    out[#out + 1] = r
                end
            end
        else
            out[#out + 1] = r
        end
    end

    result = out
else
    -- ---------- K&R：把独占一行的 { 合并回上一行行尾 ----------
    --   例：void f()          例：} else          例：if (x)
    --          {         ->         {        ->        {
    --   结果：void f() {           } else {           if (x) {
    --
    -- 不合并：上一行为空、上一行是注释、上一行本身是 { 或 }
    local out = {}

    for i = 1, #result do
        local r = result[i]

        if r.text == "{" and #out > 0 then
            local prev = out[#out]

            local canMerge = (prev.text ~= ""
                              and prev.text ~= "{"
                              and prev.text ~= "}"
                              and prev.text:match("//%s*$") == nil
                              and prev.text:match("^%s*//") == nil)

            if canMerge then
                out[#out] = { text = prev.text .. " {", level = prev.level }
            else
                out[#out + 1] = r
            end
        else
            out[#out + 1] = r
        end
    end

    result = out

    -- 第二遍：把 } 和下一行的 else / else if (...) / catch (...) / while (...) ; 合并
    --   }              }
    --   else     ->    } else {
    --   {
    local out2 = {}
    local i = 1

    while i <= #result do
        local r = result[i]
        local nxt = (i + 1 <= #result) and result[i + 1] or nil
        local consumed = false

        if r.text == "}" and nxt ~= nil then
            local nt = nxt.text

            if nt:match("^else%s*{$") ~= nil
               or nt:match("^else if%s*%b()%s*{$") ~= nil
               or nt:match("^catch%s*%b()%s*{$") ~= nil
               or nt:match("^while%s*%b()%s*;$") ~= nil then
                out2[#out2 + 1] = { text = r.text .. " " .. nt, level = r.level }
                i = i + 2
                consumed = true
            end
        end

        if not consumed then
            out2[#out2 + 1] = r
            i = i + 1
        end
    end

    result = out2
end

-- ---------- 生成文本 ----------
local outLines = {}
for i = 1, #result do
    local r = result[i]
    if r.text == "" then
        outLines[#outLines + 1] = ""
    else
        outLines[#outLines + 1] = string.rep(unit, r.level) .. r.text
    end
end

local newText = table.concat(outLines, eol)

if newText == src then
    print("格式无变化")
    return
end

-- ---------- 写回（保留大致光标行） ----------
local curLine = 0
local okCur, vCur = pcall(function() return ed:get_current_line() end)
if okCur and type(vCur) == "number" then
    curLine = vCur
end

-- 用 delete_range + insert_at_pos 组一次撤销，
-- 避免 set_text（内部 SCI_SETTEXT）清空撤销栈导致无法 Ctrl+Z 回退
ed:begin_undo()
ed:delete_range(0, #src)
ed:insert_at_pos(0, newText)
ed:end_undo()

-- 光标落回原来的行（行数变化时夹紧到末尾）
local total = ed:get_line_count()
if total <= 0 then total = 1 end
if curLine < 0 then curLine = 0 end
if curLine >= total then curLine = total - 1 end

local ok, err = pcall(function()
    ed:set_empty_sel(ed:pos_from_line(curLine))
end)
if not ok then
    -- 光标恢复失败不影响格式化结果
end

print(string.format("格式化完成：%d 行 -> %d 行，风格=%s，缩进=%s",
    #lines, #outLines,
    allman and "Allman" or "K&R",
    useTab and "Tab" or (width .. "空格")))
